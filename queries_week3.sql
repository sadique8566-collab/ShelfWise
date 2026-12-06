-- WEEK 3: SUBQUERIES, VIEWS AND INDEXES

-- 1. Members with more loans than average
SELECT
    members.name,
    COUNT(loans.loan_id) AS total_loans
FROM members
INNER JOIN loans
    ON members.member_id = loans.member_id
GROUP BY members.member_id, members.name
HAVING COUNT(loans.loan_id) > (
    SELECT AVG(total_loans)
    FROM (
        SELECT COUNT(*) AS total_loans
        FROM loans
        GROUP BY member_id
    )
);

-- 2. Members who never borrowed books
SELECT name
FROM members
WHERE member_id NOT IN (
    SELECT DISTINCT member_id FROM loans
);

-- 3. Books borrowed more than average
SELECT
    b.title,
    COUNT(l.loan_id) AS times_borrowed
FROM books b
JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(l.loan_id) > (
    SELECT AVG(book_total)
    FROM (
        SELECT COUNT(*) AS book_total
        FROM loans
        GROUP BY book_id
    )
);

-- 4. CTE: Members with more loans than average
WITH member_totals AS (
    SELECT m.member_id, m.name,
           COUNT(l.loan_id) AS total_loans
    FROM members m
    JOIN loans l ON m.member_id = l.member_id
    GROUP BY m.member_id, m.name
),
average_loans AS (
    SELECT AVG(total_loans) AS avg_loans
    FROM member_totals
)
SELECT member_totals.name, member_totals.total_loans
FROM member_totals, average_loans
WHERE member_totals.total_loans > average_loans.avg_loans;

-- 5. Create overdue loans view
DROP VIEW IF EXISTS overdue_loans;

CREATE VIEW overdue_loans AS
SELECT l.loan_id, m.name AS member_name,
       b.title AS book_title, l.loan_date,
       date(l.loan_date, '+14 days') AS due_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.status = 'Borrowed'
AND l.return_date IS NULL
AND date(l.loan_date, '+14 days') < date('now');

-- 6. Create member activity view
DROP VIEW IF EXISTS member_activity;

CREATE VIEW member_activity AS
SELECT m.member_id, m.name,
       COUNT(l.loan_id) AS total_loans,
       SUM(CASE WHEN l.status = 'Borrowed' THEN 1 ELSE 0 END) AS active_loans,
       SUM(CASE WHEN l.status = 'Returned' THEN 1 ELSE 0 END) AS returned_loans
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.name;

-- 7. Query the views
SELECT * FROM overdue_loans;
SELECT * FROM member_activity;

-- 8. Query plan before index
EXPLAIN QUERY PLAN
SELECT * FROM loans WHERE member_id = 3;

-- 9. Create index
CREATE INDEX IF NOT EXISTS idx_loans_member_id
ON loans(member_id);

-- 10. Query plan after index
EXPLAIN QUERY PLAN
SELECT * FROM loans WHERE member_id = 3;