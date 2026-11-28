-- Q1: Display all programming books
SELECT * FROM books
WHERE category = 'Programming';

-- Q2: Books published after 2020
SELECT * FROM books
WHERE published_year > 2020;

-- Q3: Display currently borrowed books
SELECT * FROM loans
WHERE status = 'Borrowed';

-- Q4: Sort books alphabetically
SELECT * FROM books
ORDER BY title ASC;

-- Q5: Display the latest 5 loans
SELECT * FROM loans
ORDER BY loan_date DESC
LIMIT 5;

-- Q6: Books whose titles start with S
SELECT * FROM books
WHERE title LIKE 'S%';

-- Q7: Members whose names contain Ali
SELECT * FROM members
WHERE name LIKE '%Ali%';

-- Q8: Display the latest 10 borrowed records
SELECT * FROM loans
WHERE status = 'Borrowed'
ORDER BY loan_date DESC
LIMIT 10;