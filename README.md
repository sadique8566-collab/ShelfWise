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
- 25 Loan Records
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