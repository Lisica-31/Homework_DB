SELECT
    m.member_id,
    m.last_name || ' ' || m.first_name AS member,
    b.title,
    l.lending_date,
    l.due_date,
    l.return_date,
    l.status AS lending_status,
    f.amount AS fine_amount,
    f.paid   AS fine_paid
FROM lib_member m
INNER JOIN lending l ON l.member_id = m.member_id
INNER JOIN copy c    ON c.copy_id = l.copy_id
INNER JOIN books b   ON b.book_id = c.book_id
LEFT JOIN fine f     ON f.lending_id = l.lending_id
WHERE m.status = 'active'
ORDER BY m.member_id, l.lending_date DESC;

