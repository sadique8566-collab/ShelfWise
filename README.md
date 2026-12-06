# ShelfWise – Library Management Database

## Project Description
ShelfWise is a Library Management Database project developed using SQLite. It helps manage books, library members, and book borrowing records.

## Database Tables
1. Books – Stores book details.
2. Members – Stores member information.
3. Loans – Stores book borrowing and return details.
4. Authors – Stores author information.

## Sample Data
- 20 Books
- 10 Members
- 200 Loan Records
- 20 Authors

## SQL Concepts Used
- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- ORDER BY
- GROUP BY
- LIKE
- LIMIT
- Foreign Keys
- NOT NULL
- UNIQUE
- CHECK
- INNER JOIN
- LEFT JOIN
- HAVING
- COUNT()
- Subqueries
- Common Table Expressions (CTEs)
- Views
- Indexes
- EXPLAIN QUERY PLAN

## Tools Used
- DB Browser for SQLite
- SQLite
- Notepad

## Project Files
- shelfwise.db
- schema.sql
- seed.sql
- queries_week1.sql
- README.md
- queries_week2.sql
- queries_week3.sql

## Author
S. Sadique

## Week 2 – Relationships, JOINs and Grouping

### What I learned
- Created a separate authors table.
- Connected books and authors using author_id.
- Used Foreign Keys to connect tables.
- Applied NOT NULL, UNIQUE and CHECK constraints.
- Practised INNER JOIN and LEFT JOIN.
- Used GROUP BY, COUNT() and HAVING.

### Normalisation – Before and After

**Before:** Author names were stored directly in the books table.

**After:** Created a separate authors table and connected it to books using author_id.

This reduces repeated data and improves database organisation.

### Week 2 Project Files
- schema.sql
- seed.sql
- queries_week2.sql
- README.md
## Week 3 – Subqueries, Views and Indexes

### Data Update
- Total books: 20
- Total members: 10
- Total loans: 200

### Subqueries
Created three subqueries:
1. Members with more loans than average.
2. Members who never borrowed books.
3. Books borrowed more than average.

### Common Table Expression (CTE)
Rewrote the average-loans query using `WITH` and CTEs.

CTEs make complex SQL queries easier to read by dividing them into smaller steps.

### Views
Created two views:
- `overdue_loans` – Displays loans that are more than 14 days overdue and not returned.
- `member_activity` – Displays each member's total, active and returned loans.

### Indexing and Query Performance

Before creating an index:
- Query plan: SCAN loans.

After creating an index:
- Query plan: SEARCH loans USING INDEX idx_loans_member_id.

The index helps SQLite search for loans by member ID more efficiently.

### When an Index Is Not Useful
Indexes may not be useful for very small tables or columns that are rarely searched. They also require extra storage and can slow down INSERT, UPDATE and DELETE operations.

### What I learned in Week 3
- Used subqueries to solve advanced SQL problems.
- Rewrote a subquery using a Common Table Expression (CTE).
- Created and queried two views.
- Increased the database to 200 loan records.
- Created an index on the member_id column.
- Used EXPLAIN QUERY PLAN to understand query performance.
- Compared SCAN and SEARCH operations.

### Performance Comparison
Before indexing, SQLite used SCAN loans.

After indexing, SQLite used SEARCH loans USING INDEX idx_loans_member_id.

This showed how an index can improve data retrieval.

### Week 3 Project Files
- queries_week3.sql
- Updated README.md