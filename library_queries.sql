-- Library Management System Queries

-- 1. Retrieve all books currently issued (loaned but not returned)
SELECT
    b.book_id,
    b.title,
    b.author,
    b.isbn,
    m.name AS member_name,
    l.loan_date,
    l.due_date
FROM
    Books b
JOIN
    Loans l ON b.book_id = l.book_id
JOIN
    Members m ON l.member_id = m.member_id
WHERE
    l.return_date IS NULL
ORDER BY
    l.due_date;

-- 2. Find overdue books (loan date > 30 days and not returned)
-- Assuming current date is today, but in SQLite, use date('now') for current date
SELECT
    b.book_id,
    b.title,
    b.author,
    b.isbn,
    m.name AS member_name,
    l.loan_date,
    l.due_date,
    (julianday('now') - julianday(l.due_date)) AS days_overdue
FROM
    Books b
JOIN
    Loans l ON b.book_id = l.book_id
JOIN
    Members m ON l.member_id = m.member_id
WHERE
    l.return_date IS NULL
    AND l.due_date < date('now')
ORDER BY
    days_overdue DESC;

-- 3. Count number of books loaned by each member
SELECT
    m.member_id,
    m.name AS member_name,
    COUNT(l.loan_id) AS books_loaned
FROM
    Members m
LEFT JOIN
    Loans l ON m.member_id = l.member_id
GROUP BY
    m.member_id, m.name
ORDER BY
    books_loaned DESC;
