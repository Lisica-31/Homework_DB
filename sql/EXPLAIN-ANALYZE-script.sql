EXPLAIN (ANALYZE, BUFFERS)
WITH author_books_stats AS (
    SELECT
        a.author_id,
        a.first_name || ' ' || a.last_name AS author_name,
        COUNT(DISTINCT b.book_id) AS catalog_books,
        COUNT(DISTINCT l.lending_id) AS lendings_last_year,
        COUNT(DISTINCT rq.reservation_id) FILTER (WHERE rq.status = 'waiting') AS active_reservations
    FROM author a
    JOIN books b ON a.author_id = ANY(b.author_ids)
    LEFT JOIN copy c ON c.book_id = b.book_id
    LEFT JOIN lending l 
        ON l.copy_id = c.copy_id 
       AND l.lending_date >= CURRENT_DATE - INTERVAL '1 year'
    LEFT JOIN reservation_queue rq 
        ON rq.book_id = b.book_id 
       AND rq.reservation_date >= CURRENT_DATE - INTERVAL '1 year'
    GROUP BY a.author_id, a.first_name, a.last_name
)
SELECT
    author_name,
    catalog_books,
    lendings_last_year,
    active_reservations,
    (lendings_last_year + active_reservations * 2) AS demand_score
FROM author_books_stats
WHERE lendings_last_year > 0 OR active_reservations > 0
ORDER BY demand_score DESC, lendings_last_year DESC
LIMIT 5;

