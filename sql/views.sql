-- Library Management Database Views
-- Creates reusable reporting views for common library questions.

USE library_management_db;

-- Shows all books that are currently borrowed
CREATE OR REPLACE VIEW ActiveBorrowedBooks AS
SELECT
    br.borrow_id,
    b.title,
    b.author,
    b.genre,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    br.borrow_date
FROM BorrowingRecords br
JOIN Books b
    ON br.book_id = b.book_id
JOIN Members m
    ON br.member_id = m.member_id
WHERE br.return_date IS NULL;


-- Shows how many books each member has borrowed
CREATE OR REPLACE VIEW MemberBorrowingSummary AS
SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    COUNT(br.borrow_id) AS total_books_borrowed,
    SUM(CASE WHEN br.return_date IS NULL THEN 1 ELSE 0 END) AS currently_borrowed
FROM Members m
LEFT JOIN BorrowingRecords br
    ON m.member_id = br.member_id
GROUP BY
    m.member_id,
    m.first_name,
    m.last_name;


-- Shows borrowing activity grouped by book genre
CREATE OR REPLACE VIEW GenreBorrowingSummary AS
SELECT
    b.genre,
    COUNT(br.borrow_id) AS total_borrowed,
    SUM(CASE WHEN br.return_date IS NULL THEN 1 ELSE 0 END) AS currently_borrowed
FROM Books b
LEFT JOIN BorrowingRecords br
    ON b.book_id = br.book_id
GROUP BY b.genre;


-- Shows each book's current availability status
CREATE OR REPLACE VIEW BookAvailabilityStatus AS
SELECT
    b.book_id,
    b.title,
    b.author,
    b.genre,
    b.available_copies,
    COUNT(br.borrow_id) AS active_borrows,
    CASE
        WHEN b.available_copies = 0 THEN 'Unavailable'
        WHEN b.available_copies BETWEEN 1 AND 2 THEN 'Low Availability'
        ELSE 'Available'
    END AS availability_status
FROM Books b
LEFT JOIN BorrowingRecords br
    ON b.book_id = br.book_id
    AND br.return_date IS NULL
GROUP BY
    b.book_id,
    b.title,
    b.author,
    b.genre,
    b.available_copies;