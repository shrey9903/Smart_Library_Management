# Smart Library Management System

A comprehensive SQL-based Library Management System designed to streamline library operations such as managing book inventory, tracking member registrations, and processing borrowing transactions.

---

## Project Overview

The system provides a robust backend structure to handle:

- **Inventory Management** -- Adding, updating, and deleting books and authors.
- **Member Tracking** -- Managing library memberships and contact details.
- **Transaction Processing** -- Recording book loans, returns, and calculating fines.
- **Advanced Analytics** -- Using subqueries, joins, and window functions to gain insights into library usage.

---

## Database Schema

The database `Smart_Library` consists of four primary tables linked through relational keys.

### 1. Authors

Stores information about the writers of the books.

| Column      | Type         | Description                        |
| ----------- | ------------ | ---------------------------------- |
| `author_id` | INT (PK, AI) | Unique identifier for each author  |
| `name`      | VARCHAR      | Name of the author                 |
| `email`     | VARCHAR      | Contact email for the author       |

### 2. Books

Contains details for every book available in the library.

| Column             | Type         | Description                                    |
| ------------------ | ------------ | ---------------------------------------------- |
| `book_id`          | INT (PK, AI) | Unique identifier for each book                |
| `title`            | VARCHAR      | Title of the book                              |
| `author_id`        | INT (FK)     | References the Authors table                   |
| `category`         | VARCHAR      | Genre or category (e.g., Fantasy, Sci-Fi)      |
| `isbn`             | VARCHAR (UQ) | International Standard Book Number             |
| `published_date`   | DATE         | Date the book was published                    |
| `price`            | DECIMAL      | Cost of the book                               |
| `availabe_copies`  | INT          | Current count of books in stock                |

### 3. Members

Stores data for individuals registered with the library.

| Column            | Type         | Description                     |
| ----------------- | ------------ | ------------------------------- |
| `member_id`       | INT (PK, AI) | Unique identifier for each member |
| `name`            | VARCHAR      | Full name of the member         |
| `email`           | VARCHAR      | Email address                   |
| `phone_number`    | VARCHAR      | Contact number                  |
| `membership_date` | DATE         | Date the member joined          |

### 4. Transactions

Logs every instance of a book being borrowed or returned.

| Column           | Type         | Description                                       |
| ---------------- | ------------ | ------------------------------------------------- |
| `transaction_id` | INT (PK, AI) | Unique identifier for each transaction            |
| `member_id`      | INT (FK)     | References the Members table                      |
| `book_id`        | INT (FK)     | References the Books table                        |
| `borrow_date`    | DATE         | Date the book was checked out                     |
| `return_date`    | DATE         | Date the book was returned (NULL if still out)    |
| `fine_amount`    | DECIMAL      | Penalties incurred for late returns               |

### Entity Relationship Diagram

```
Authors (1) ----< (M) Books (1) ----< (M) Transactions (M) >---- (1) Members
```

---

## Key Features and SQL Implementation

### CRUD Operations

Full capability to **Create**, **Read**, **Update**, and **Delete** records across all tables.

### Relational Joins

- `INNER JOIN` -- Connect books with their authors
- `LEFT JOIN` -- Identify members with or without transactions
- `RIGHT JOIN` -- Find books that have never been borrowed

### Data Aggregation

- `COUNT` -- Track total transactions per member
- `SUM` -- Calculate total fines collected
- `AVG` -- Compute average book prices by category

### Window Functions

- Rank the most popular books by borrow count
- Cumulative borrowing counts per member over time

### CASE Expressions

- Categorize books as **New Arrival** or **Classic** based on published date
- Flag member status as **Active** or **Inactive** based on recent activity

### Date and String Manipulation

- Format dates for readability
- Cleanse author data using `TRIM` and `UPPER` functions

---

## How to Use

1. Ensure you have **MySQL** or a compatible SQL environment installed.
2. Run the `library_management.sql` script to create the database and tables.
3. The script will automatically populate the tables with sample data and execute various analytical queries to demonstrate the system's capabilities.

---

## Tech Stack

- **Database:** MySQL
- **Language:** SQL

---

## Developed By

**Shrey Patel** -- March 2026
