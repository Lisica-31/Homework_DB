SELECT
    m.member_id,
    m.last_name || ' ' || m.first_name AS member,
    b.title,
    l.lending_date,
    ROW_NUMBER() OVER (
        PARTITION BY m.member_id
        ORDER BY l.lending_date ASC
    ) AS lending_seq_num,
    l.lending_date - LAG(l.lending_date) OVER (
        PARTITION BY m.member_id
        ORDER BY l.lending_date ASC
    ) AS days_since_prev_lending,
    COUNT(l.lending_id) OVER (
        PARTITION BY m.member_id
        ORDER BY l.lending_date ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_lendings
FROM lending l
JOIN lib_member m ON m.member_id = l.member_id
JOIN copy c       ON c.copy_id = l.copy_id
JOIN books b      ON b.book_id = c.book_id
ORDER BY m.member_id, l.lending_date ASC;

