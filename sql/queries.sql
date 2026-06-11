-- Library Management Database Queries
-- These queries demonstrate filtering, joins, aggregation, grouping, and subqueries.

USE library_management_db;

-- Query 1: Show all books published after 1950, ordered by title
SELECT
    book_id,
    title,
    author,
    genre,
    published_year,
    available_copies
FROM Books
WHERE published_year > 1950
ORDER BY title;


-- Query 2: Count members who joined before March 1, 2023
SELECT
    COUNT(*) AS total_members_before_march_2023
FROM Members
WHERE membership_date < '2023-03-01';


-- Query 3: Show books that are currently borrowed
-- A book is currently borrowed when return_date is NULL.
SELECT
    b.title,
    b.author,
    br.borrow_date
FROM BorrowingRecords br
JOIN Books b
    ON br.book_id = b.book_id
WHERE br.return_date IS NULL
ORDER BY br.borrow_date;


-- Query 4: Find the average number of available copies by genre
SELECT
    genre,
    ROUND(AVG(available_copies), 2) AS average_available_copies
FROM Books
GROUP BY genre
ORDER BY genre;


-- Query 5: List members who borrowed more than one book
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


-- Query 6: List members who borrowed Fantasy books
SELECT DISTINCT
    m.member_id,
    m.first_name,
    m.last_name
FROM Members m
JOIN BorrowingRecords br
    ON m.member_id = br.member_id
JOIN Books b
    ON br.book_id = b.book_id
WHERE b.genre = 'Fantasy'
ORDER BY m.last_name, m.first_name;


-- Query 7: Find the most borrowed book or books
-- This returns all books tied for the highest borrow count.
SELECT
    b.title,
    COUNT(br.book_id) AS times_borrowed
FROM BorrowingRecords br
JOIN Books b
    ON br.book_id = b.book_id
GROUP BY
    b.book_id,
    b.title
HAVING COUNT(br.book_id) = (
    SELECT MAX(borrow_count)
    FROM (
        SELECT COUNT(*) AS borrow_count
        FROM BorrowingRecords
        GROUP BY book_id
    ) AS borrow_totals
)
ORDER BY b.title;


-- Query 8: Show books with fewer than 3 available copies
SELECT
    title,
    author,
    available_copies
FROM Books
WHERE available_copies < 3
ORDER BY available_copies ASC, title;


-- Query 9: Count the total number of books currently borrowed
SELECT
    COUNT(*) AS total_currently_borrowed_books
FROM BorrowingRecords
WHERE return_date IS NULL;


-- Query 10: Count borrowed books by genre
SELECT
    b.genre,
    COUNT(br.book_id) AS total_borrowed
FROM BorrowingRecords br
JOIN Books b
    ON br.book_id = b.book_id
GROUP BY b.genre
ORDER BY total_borrowed DESC, b.genre;