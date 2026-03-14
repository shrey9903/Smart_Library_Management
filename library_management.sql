-- PROJECT TITLE: SMART LIBRARY MANAGMENT SYSTEM
-- NAME: SHREY PATEL

-- CREATE AND USING THE DATABASE
create database Smart_Library;
USE Smart_Library;

-- AUTHORS TABLE CREATED
CREATE TABLE AUTHORS(
	author_id int primary key auto_increment,
    name varchar(40) not null,
    email varchar(50)
);

-- BOOKS TABLE CREATED
Create table BOOKS(
	book_id int primary key auto_increment,
    title varchar(100),
    author_id int,
    category varchar(100),
    isbn varchar(20) unique,
    published_date date,
    price decimal(10,2),
    availabe_copies int default 0,
    foreign key(author_id) references AUTHORS(author_id)
);

-- MEMBERS TABLE CREATED
create table MEMBERS(
	member_id int primary key auto_increment,
    name varchar(50) not null,
    email varchar(50),
    phone_number varchar(20),
    membership_date date
);

-- TRANSACTIONS TABLE CREATED
create table TRANSACTIONS(
	transaction_id int primary key auto_increment,
    member_id int,
    book_id int,
    borrow_date date,
    return_date date,
    fine_amount decimal(10,2) default 0.00,
    foreign key(member_id) references MEMBERS(member_id),
    foreign key(book_id) references BOOKS(book_id)
);


-- IMPLEMENTING CRUD OPERATIONS  
-- DATA INSERTED IN ALL THE ALL THE TABLES
INSERT INTO Authors (name, email) VALUES
('J.K. Rowling', 'jk@example.com'),
(' George Orwell ', 'george@example.com'), 
('Isaac Asimov', NULL), 
('Jane Austen', 'jane@example.com');

INSERT INTO Books (title, author_id, category, isbn, published_date, price, availabe_copies) VALUES
('Harry Potter and the Sorcerer''s Stone', 1, 'Fantasy', '978-0747532699', '1997-06-26', 15.99, 10),
('1984', 2, 'Science Fiction', '978-0451524935', '1949-06-08', 9.99, 5),
('Foundation', 3, 'Science Fiction', '978-0553293357', '1951-05-01', 12.50, 0),
('Pride and Prejudice', 4, 'Romance', '978-0141439518', '1813-01-28', 8.50, 3),
('The Ickabog', 1, 'Children', '978-1338732870', '2020-11-10', 25.00, 7),
('Dune', NULL, 'Science Fiction', '978-0441172719', '1965-08-01', 14.99, 2);

INSERT INTO Members (name, email, phone_number, membership_date) VALUES
('Alice Smith', 'alice@example.com', '1234567890', '2021-05-15'),
('Bob Jones', 'bob@example.com', '0987654321', '2023-01-10'),
('Charlie Brown', 'charlie@example.com', '1122334455', '2019-11-20'),
('David Lee', NULL, '5544332211', '2022-08-05');

INSERT INTO Transactions (member_id, book_id, borrow_date, return_date, fine_amount) VALUES
(1, 1, '2023-10-01', '2023-10-15', 0),
(1, 2, '2024-01-10', NULL, 0),
(2, 4, '2023-12-05', '2023-12-25', 5.50),
(3, 1, '2024-02-01', '2024-02-10', 0),
(1, 1, '2024-03-01', NULL, 0);

-- Update book availability after a book is borrowed or returned.
-- borrow Book 1
UPDATE Books SET availabe_copies = availabe_copies - 1 WHERE book_id = 1;

-- return Book 4
UPDATE Books SET availabe_copies = availabe_copies + 1 WHERE book_id = 4;

-- Delete members who haven't borrowed any books in the last year. 
DELETE FROM Transactions
WHERE member_id NOT IN (
    SELECT member_id
    FROM (
        SELECT DISTINCT member_id
        FROM Transactions
        WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
    ) AS recent_members
);

DELETE FROM Members
WHERE member_id NOT IN (
    SELECT DISTINCT member_id
    FROM Transactions
    WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- Retrieve all books with available copies.
SELECT * FROM Books WHERE availabe_copies > 0;

-- 2. USE SQL CLAUSES (WHERE, HAVING, LIMIT)
-- Get books published after the year 2015.
SELECT * FROM Books WHERE YEAR(published_date) > 2015;

-- Retrieve the top 5 most expensive books.
select * from books order by price desc limit 5;

-- Find members who joined before 2022.
select name from members where year(membership_date)<2022;

-- 3. APPLY SQL OPERATORS (AND, OR, NOT)
-- GET BOOKS WHERE CATEGORY='SCIENCE' AND PRICE<500
SELECT * FROM Books WHERE category = 'Science Fiction' AND price < 500;

-- Find all books that are NOT available for borrowing.
SELECT * FROM Books WHERE availabe_copies = 0;

-- List all members who joined after 2020 OR have borrowed more than 3 books.
SELECT m.member_id, m.name FROM Members m LEFT JOIN Transactions t ON m.member_id = t.member_id GROUP BY m.member_id, m.name, m.membership_date HAVING YEAR(m.membership_date) > 2020 OR COUNT(t.transaction_id) > 3;

-- 4. SORTING & GROUPING DATA (ORDER BY, GROUP BY)

-- List all books sorted by title in alphabetical order.
select * from books order by title asc;

-- Display the number of books borrowed by each member.
SELECT m.name, COUNT(t.transaction_id) FROM Members m LEFT JOIN Transactions t ON m.member_id = t.member_id GROUP BY m.name;
-- Group books by category and show the total count.
SELECT category, COUNT(*) AS total_books FROM Books GROUP BY category;

-- 5. USE AGGREGATE FUNCTIONS (SUM, AVG, MAX, MIN, COUNT)

-- Find the total number of books in each category 
SELECT category, SUM(availabe_copies) AS total_copies  FROM Books GROUP BY category;

-- Calculate the average price of books in the library.
SELECT AVG(price) AS average_price FROM Books;

-- Identify the most borrowed book.
SELECT book_id, COUNT(*) AS borrow_count FROM Transactions GROUP BY book_id ORDER BY borrow_count DESC LIMIT 1;

-- Calculate the total fines collected.
SELECT SUM(fine_amount) AS total_fines FROM Transactions;

-- 7. IMPLEMENT JOINS

-- Retrieve a list of books along with their respective author names using INNER JOIN.
SELECT b.title, a.name AS author_name FROM Books b INNER JOIN Authors a ON b.author_id = a.author_id;

-- Get details of members who have borrowed books using LEFT JOIN.
SELECT DISTINCT m.name, m.email FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
WHERE t.transaction_id IS NOT NULL;

-- Find books that haven't been borrowed using RIGHT JOIN.
SELECT b.title FROM Transactions t
RIGHT JOIN Books b ON t.book_id = b.book_id
WHERE t.transaction_id IS NULL;

-- Show members who have never borrowed a book using FULL OUTER JOIN.
SELECT m.name FROM Members m LEFT JOIN Transactions t ON m.member_id = t.member_id WHERE t.transaction_id IS NULL 
UNION
SELECT m.name FROM Members m RIGHT JOIN Transactions t ON m.member_id = t.member_id WHERE m.member_id IS NULL;

-- 8. USE SUBQUERIES

-- Find books that were borrowed by members who registered after 2022.
SELECT DISTINCT title FROM Books 
WHERE book_id IN (
    SELECT t.book_id FROM Transactions t
    JOIN Members m ON t.member_id = m.member_id
    WHERE YEAR(m.membership_date) > 2022
);

-- Identify the most borrowed book using a subquery.
SELECT title FROM Books WHERE book_id = ( SELECT book_id FROM Transactions GROUP BY book_id ORDER BY COUNT(*) DESC LIMIT 1);

-- Get members who have never borrowed a book 
SELECT name FROM Members WHERE member_id NOT IN ( SELECT DISTINCT member_id FROM Transactions WHERE member_id IS NOT NULL);


-- 9. IMPLEMENT DATE & TIME FUNCTIONS

-- Extract the year from published_date to count books by publication year.
SELECT YEAR(published_date) AS publish_year, COUNT(*) AS book_count FROM Books GROUP BY publish_year;

-- Find the difference in days between borrow_date and return_date to calculate late return fines.
SELECT transaction_id, DATEDIFF(return_date, borrow_date) AS days_borrowed FROM Transactions WHERE return_date IS NOT NULL;

-- Format borrow_date as DD-MM-YYYY.
SELECT DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_borrow_date FROM Transactions;


-- 10. USE STRING MANIPULATION FUNCTIONS

-- Convert all book titles to uppercase.
SELECT UPPER(title) AS uppercase_title FROM Books;

-- Trim whitespace from author names.
SELECT TRIM(name) AS trimmed_author_name FROM Authors;

-- Replace missing email values with 'Not Provided'.
SELECT name, COALESCE(email, 'Not Provided') AS email_status FROM Authors;

-- 11. IMPLEMENT WINDOW FUNCTIONS

-- Rank books based on the number of times they have been borrowed.
SELECT b.title, COUNT(t.transaction_id) AS borrow_count FROM Books b LEFT JOIN Transactions t ON b.book_id = t.book_id GROUP BY b.book_id, b.title;

-- Show the cumulative number of books borrowed per member.
SELECT m.name, t.borrow_date, COUNT(t.transaction_id) OVER (PARTITION BY m.member_id ORDER BY t.borrow_date) AS cumulative_borrows FROM Members m JOIN Transactions t ON m.member_id = t.member_id;

-- Display the moving average of books borrowed in the last 3 months.
WITH MonthlyBorrows AS (
    SELECT DATE_FORMAT(borrow_date, '%Y-%m-01') AS borrow_month,
           COUNT(*) AS monthly_count
    FROM Transactions
    GROUP BY borrow_month
)
SELECT borrow_month,
       monthly_count,
       AVG(monthly_count) OVER (ORDER BY borrow_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg
FROM MonthlyBorrows;


-- 12. APPLY SQL CASE EXPRESSIONS

-- Assign a Membership_Status column
SELECT m.name,
       CASE
           WHEN MAX(t.borrow_date) >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) THEN 'Active'
           ELSE 'Inactive'
       END AS Membership_Status
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;

-- Categorize books
SELECT title, published_date,
       CASE
           WHEN YEAR(published_date) > 2020 THEN 'New Arrival'
           WHEN YEAR(published_date) < 2000 THEN 'Classic'
           ELSE 'Regular'
       END AS Book_Category
FROM Books;