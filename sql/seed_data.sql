-- Library Management Database Seed Data
-- Inserts sample books, members, borrowing records, and staff.

USE library_management_db;

-- Temporarily disable foreign key checks so tables can be cleared safely
SET FOREIGN_KEY_CHECKS = 0;

-- Clear existing data
DELETE FROM BorrowingRecords;
DELETE FROM Members;
DELETE FROM Books;
DELETE FROM Staff;

-- Reset auto-increment values
ALTER TABLE BorrowingRecords AUTO_INCREMENT = 1;
ALTER TABLE Members AUTO_INCREMENT = 1;
ALTER TABLE Books AUTO_INCREMENT = 1;
ALTER TABLE Staff AUTO_INCREMENT = 1;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Insert books into the library collection
INSERT INTO Books (title, author, genre, published_year, available_copies) VALUES
('1984', 'George Orwell', 'Dystopian', 1949, 5),
('To Kill a Mockingbird', 'Harper Lee', 'Classic', 1960, 3),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 1925, 4),
('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Fantasy', 1997, 10),
('The Catcher in the Rye', 'J.D. Salinger', 'Classic', 1951, 2),
('Pride and Prejudice', 'Jane Austen', 'Romance', 1813, 6),
('The Lord of the Rings', 'J.R.R. Tolkien', 'Fantasy', 1954, 7),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937, 5),
('Moby Dick', 'Herman Melville', 'Adventure', 1851, 3),
('War and Peace', 'Leo Tolstoy', 'Historical', 1869, 4);

-- Insert library members
INSERT INTO Members (first_name, last_name, email, phone_number, membership_date) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', '2023-01-01'),
('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', '2023-02-15'),
('Alice', 'Brown', 'alice.brown@example.com', '555-666-7777', '2023-03-10'),
('Bob', 'Johnson', 'bob.johnson@example.com', '222-333-4444', '2023-03-20'),
('Emily', 'Davis', 'emily.davis@example.com', '888-999-0000', '2023-04-05');

-- Insert borrowing records
-- A NULL return_date means the book is still currently borrowed.
INSERT INTO BorrowingRecords (member_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2023-03-01', '2023-03-10'),
(2, 2, '2023-03-05', NULL),
(1, 3, '2023-03-08', NULL),
(3, 1, '2023-03-12', NULL),
(4, 5, '2023-04-01', '2023-04-15'),
(5, 4, '2023-04-10', NULL),
(2, 6, '2023-04-12', NULL),
(3, 7, '2023-04-15', NULL),
(4, 8, '2023-04-18', NULL),
(5, 9, '2023-04-20', NULL);

-- Insert staff members
INSERT INTO Staff (first_name, last_name, position) VALUES
('Emily', 'Taylor', 'Librarian'),
('Michael', 'Johnson', 'Assistant Librarian'),
('David', 'Wilson', 'Library Clerk');

-- Update available copies based on books that are currently borrowed
UPDATE Books b
JOIN (
    SELECT book_id, COUNT(*) AS active_borrows
    FROM BorrowingRecords
    WHERE return_date IS NULL
    GROUP BY book_id
) br ON b.book_id = br.book_id
SET b.available_copies = b.available_copies - br.active_borrows;