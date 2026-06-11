# Library Management Database

A relational MySQL database project for managing a small library system. The database tracks books, library members, borrowing records, staff members, book availability, and borrowing activity reports.

This project focuses on SQL database design, table relationships, sample data, analytical queries, and reusable reporting views.

## Project Overview

The Library Management Database was designed to help organize common library operations, including:

* Managing a collection of books
* Tracking registered library members
* Recording which members borrowed which books
* Identifying books that are currently borrowed
* Monitoring book availability
* Generating reports on borrowing activity, genre trends, and member history

This is a database-focused project, so it does not include a frontend user interface. The project is run through MySQL using SQL scripts.

## Technologies Used

* MySQL
* SQL
* phpMyAdmin
* XAMPP
* Relational database design

## Database Structure

The database contains four main tables:

* `Books` — stores book information such as title, author, genre, published year, and available copies
* `Members` — stores library member contact and membership information
* `BorrowingRecords` — tracks which members borrowed which books and whether they were returned
* `Staff` — stores staff member information and roles

## Entity Relationship Diagram

```mermaid
erDiagram
    MEMBERS ||--o{ BORROWINGRECORDS : borrows
    BOOKS ||--o{ BORROWINGRECORDS : is_borrowed_in

    MEMBERS {
        int member_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar phone_number
        date membership_date
    }

    BOOKS {
        int book_id PK
        varchar title
        varchar author
        varchar genre
        smallint published_year
        int available_copies
    }

    BORROWINGRECORDS {
        int borrow_id PK
        int member_id FK
        int book_id FK
        date borrow_date
        date return_date
    }

    STAFF {
        int staff_id PK
        varchar first_name
        varchar last_name
        varchar position
    }
```

## Project Structure

```text
library-management-database/
├── README.md
├── sql/
│   ├── schema.sql
│   ├── seed_data.sql
│   ├── views.sql
│   └── queries.sql
└── screenshots/
    ├── database-tables.png
    ├── database-seeded-tables.png
    ├── database-views.png
    ├── query-01-books-after-1950.png
    ├── query-02-members-before-march-2023.png
    ├── query-03-currently-borrowed-books.png
    ├── query-04-average-copies-by-genre.png
    ├── query-05-members-multiple-borrows.png
    ├── query-06-fantasy-borrowers.png
    ├── query-07-most-borrowed-book.png
    ├── query-08-low-availability-books.png
    ├── query-09-currently-borrowed-count.png
    └── query-10-borrowed-books-by-genre.png
```

## SQL Files

### `schema.sql`

Creates the database and tables:

* `Books`
* `Members`
* `BorrowingRecords`
* `Staff`

The schema includes:

* Primary keys
* Foreign keys
* Cascading relationships
* Check constraints
* Indexes
* Proper data types for library records

### `seed_data.sql`

Inserts sample data into the database, including:

* 10 books
* 5 members
* 10 borrowing records
* 3 staff members

It also updates available book copies based on currently active borrowing records.

### `views.sql`

Creates reusable reporting views:

* `ActiveBorrowedBooks` — shows all books that are currently borrowed
* `MemberBorrowingSummary` — summarizes borrowing activity by member
* `GenreBorrowingSummary` — summarizes borrowing activity by genre
* `BookAvailabilityStatus` — shows each book’s availability status

### `queries.sql`

Contains 10 analysis queries that demonstrate:

* Filtering
* Joins
* Aggregation
* Grouping
* `HAVING`
* Subqueries
* Sorting
* Borrowing reports

## How to Run the Project

### Prerequisites

Install or run:

* MySQL
* phpMyAdmin
* XAMPP, if using a local setup

### Run Order

Run the SQL files in this order:

```text
1. sql/schema.sql
2. sql/seed_data.sql
3. sql/views.sql
4. sql/queries.sql
```

### Using phpMyAdmin

1. Start Apache and MySQL in XAMPP.
2. Open phpMyAdmin.
3. Go to the SQL tab.
4. Run `schema.sql`.
5. Run `seed_data.sql`.
6. Run `views.sql`.
7. Run `queries.sql`.

After running the scripts, the database should contain:

```text
Books: 10 rows
Members: 5 rows
BorrowingRecords: 10 rows
Staff: 3 rows
```

The database name is:

```sql
library_management_db
```

## Example Queries

### Currently Borrowed Books

```sql
SELECT
    b.title,
    b.author,
    br.borrow_date
FROM BorrowingRecords br
JOIN Books b
    ON br.book_id = b.book_id
WHERE br.return_date IS NULL
ORDER BY br.borrow_date;
```

This query shows books that have not yet been returned.

### Members Who Borrowed More Than One Book

```sql
SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    COUNT(br.book_id) AS books_borrowed
FROM Members m
JOIN BorrowingRecords br
    ON m.member_id = br.member_id
GROUP BY
    m.member_id,
    m.first_name,
    m.last_name
HAVING COUNT(br.book_id) > 1
ORDER BY books_borrowed DESC;
```

This query identifies members with multiple borrowing records.

### Borrowed Books by Genre

```sql
SELECT
    b.genre,
    COUNT(br.book_id) AS total_borrowed
FROM BorrowingRecords br
JOIN Books b
    ON br.book_id = b.book_id
GROUP BY b.genre
ORDER BY total_borrowed DESC, b.genre;
```

This query summarizes borrowing activity by genre.

## Screenshots

### Database Tables Created

![Database tables](screenshots/database-tables.png)

### Seed Data Loaded

![Seeded database tables](screenshots/database-seeded-tables.png)

### Reporting Views Created

![Database views](screenshots/database-views.png)

### Currently Borrowed Books

![Currently borrowed books](screenshots/query-03-currently-borrowed-books.png)

### Members With Multiple Borrows

![Members with multiple borrows](screenshots/query-05-members-multiple-borrows.png)

### Most Borrowed Book

![Most borrowed book](screenshots/query-07-most-borrowed-book.png)

### Borrowed Books by Genre

![Borrowed books by genre](screenshots/query-10-borrowed-books-by-genre.png)

## Skills Demonstrated

* Relational database design
* SQL schema creation
* Data modeling
* Primary and foreign key relationships
* Referential integrity
* Check constraints
* Indexing
* Data seeding
* SQL joins
* Aggregation and grouping
* Reporting queries
* Reusable SQL views
* Database testing in phpMyAdmin

## Notes

This project was originally created as a database course project and later cleaned and organized as a portfolio-ready SQL project. The focus is on database structure, relationships, queries, and reporting rather than a frontend user interface.
