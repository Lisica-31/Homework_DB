EXPLAIN (ANALYZE, BUFFERS)
WITH book_lendings AS (
    SELECT c.book_id, COUNT(l.lending_id) AS cnt
    FROM copy c
    JOIN lending l ON l.copy_id = c.copy_id
    WHERE l.lending_date >= CURRENT_DATE - INTERVAL '1 year'
    GROUP BY c.book_id
),
book_reservations AS (
    SELECT book_id, COUNT(reservation_id) AS cnt
    FROM reservation_queue
    WHERE status = 'waiting'
      AND reservation_date >= CURRENT_DATE - INTERVAL '1 year'
    GROUP BY book_id
),
book_authors_expanded AS (
    SELECT
        UNNEST(b.author_ids) AS author_id,
        b.book_id,
        COALESCE(bl.cnt, 0) AS lendings_cnt,
        COALESCE(br.cnt, 0) AS res_cnt
    FROM books b
    LEFT JOIN book_lendings bl ON bl.book_id = b.book_id
    LEFT JOIN book_reservations br ON br.book_id = b.book_id
)
SELECT
    a.first_name || ' ' || a.last_name AS author_name,
    COUNT(bae.book_id) AS catalog_books,
    SUM(bae.lendings_cnt) AS lendings_last_year,
    SUM(bae.res_cnt) AS active_reservations,
    (SUM(bae.lendings_cnt) + SUM(bae.res_cnt) * 2) AS demand_score
FROM book_authors_expanded bae
JOIN author a ON a.author_id = bae.author_id
GROUP BY a.author_id, a.first_name, a.last_name
HAVING SUM(bae.lendings_cnt) > 0 OR SUM(bae.res_cnt) > 0
ORDER BY demand_score DESC, lendings_last_year DESC
LIMIT 5;

