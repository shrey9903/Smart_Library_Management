Smart Library Management System
This project is a comprehensive SQL-based Library Management System designed to streamline library operations such as managing book inventory, tracking member registrations, and processing borrowing transactions.

Project Overview
The system provides a robust backend structure to handle:

Inventory Management: Adding, updating, and deleting books and authors.

Member Tracking: Managing library memberships and contact details.

Transaction Processing: Recording book loans, returns, and calculating fines.

Advanced Analytics: Using subqueries, joins, and window functions to gain insights into library usage.

Database Schema
The database, Smart_Library, consists of four primary tables linked through relational keys:

1. Authors Table
Stores information about the writers of the books.

author_id: Primary Key (Auto-increment).

name: Name of the author.

email: Contact email for the author.

2. Books Table
Contains details for every book available in the library.

book_id: Primary Key (Auto-increment).

title: Title of the book.

author_id: Foreign Key referencing the Authors table.

category: Genre or category (e.g., Fantasy, Science Fiction).

isbn: Unique International Standard Book Number.

published_date: Date the book was published.

price: Cost of the book.

availabe_copies: Current count of books in stock.

3. Members Table
Stores data for individuals registered with the library.

member_id: Primary Key (Auto-increment).

name: Full name of the member.

email: Email address.

phone_number: Contact number.

membership_date: The date the member joined.

4. Transactions Table
Logs every instance of a book being borrowed or returned.

transaction_id: Primary Key (Auto-increment).

member_id: Foreign Key referencing the Members table.

book_id: Foreign Key referencing the Books table.

borrow_date: Date the book was checked out.

return_date: Date the book was returned (NULL if still out).

fine_amount: Any penalties incurred for late returns.

Key Features & SQL Implementation
The system utilizes several advanced SQL techniques to ensure data integrity and useful reporting:

CRUD Operations: Full capability to Create, Read, Update, and Delete records across all tables.

Relational Joins: Uses INNER JOIN, LEFT JOIN, and RIGHT JOIN to connect books with authors and identify members with active or non-existent transactions.

Data Aggregation: Employs COUNT, SUM, and AVG to track total fines, average book prices, and the most popular categories.

Window Functions: Includes advanced ranking for popular books and cumulative borrowing counts per member.

Case Expressions: Dynamically categorizes books as "New Arrival" or "Classic" and flags member status as "Active" or "Inactive" based on recent activity.

Date & String Manipulation: Formats dates for readability and cleanses author data using TRIM and UPPER functions.

How to Use
Ensure you have MySQL or a compatible SQL environment installed.

Run the library_management.sql script to create the database and tables.

The script will automatically populate the tables with sample data and execute various analytical queries to demonstrate the system's capabilities.

Developed by: Shrey Patel

Project Date: March 2026
