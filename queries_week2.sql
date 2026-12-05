```sql
-- ShelfWise Week 2
-- Relationships, JOINs and Grouping

-- QUERY 1: Loan details with member names and book titles
SELECT loans.loan_id, members.name, books.title,
       loans.loan_date, loans.status
FROM loans
INNER JOIN members
ON loans.member_id = members.member_id
INNER JOIN books
ON loans.book_id = books.book_id;


-- QUERY 2: Books with author names
SELECT books.title, authors.author_name
FROM books
INNER JOIN authors
ON books.author_id = authors.author_id;


-- QUERY 3: Members and their loans
SELECT members.name, loans.loan_id, loans.status
FROM members
INNER JOIN loans
ON members.member_id = loans.member_id;


-- QUERY 4: Members, books and categories
SELECT members.name, books.title, books.category, loans.loan_date
FROM loans
INNER JOIN members
ON loans.member_id = members.member_id
INNER JOIN books
ON loans.book_id = books.book_id;


-- QUERY 5: Find books that were never borrowed
SELECT books.title
FROM books
LEFT JOIN loans
ON books.book_id = loans.book_id
WHERE loans.loan_id IS NULL;


-- QUERY 6: Count loans for each member
SELECT members.name, COUNT(loans.loan_id) AS total_loans
FROM members
LEFT JOIN loans
ON members.member_id = loans.member_id
GROUP BY members.member_id, members.name;


-- QUERY 7: Count books by category
SELECT category, COUNT(*) AS total_books
FROM books
GROUP BY category;


-- QUERY 8: Count loans by status
SELECT status, COUNT(*) AS total_loans
FROM loans
GROUP BY status;


-- QUERY 9: Find members with more than 3 loans
SELECT members.name, COUNT(loans.loan_id) AS total_loans
FROM members
INNER JOIN loans
ON members.member_id = loans.member_id
GROUP BY members.member_id, members.name
HAVING COUNT(loans.loan_id) > 3;
```