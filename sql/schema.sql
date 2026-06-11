-- Library Management Database Schema
-- Creates tables for books, members, borrowing records, and staff.

CREATE DATABASE IF NOT EXISTS library_management_db;
USE library_management_db;

-- Drop tables in dependency order
DROP TABLE IF EXISTS BorrowingRecords;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Staff;

-- Stores books available in the library collection
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    genre VARCHAR(50),
    published_year SMALLINT,
    available_copies INT DEFAULT 0,

    CONSTRAINT chk_available_copies
        CHECK (available_copies >= 0),

    CONSTRAINT chk_published_year
        CHECK (published_year IS NULL OR published_year > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Stores registered library members
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    membership_date DATE DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tracks which members borrowed which books
CREATE TABLE BorrowingRecords (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE DEFAULT (CURRENT_DATE),
    return_date DATE,

    CONSTRAINT fk_borrowing_member
        FOREIGN KEY (member_id)
        REFERENCES Members(member_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_borrowing_book
        FOREIGN KEY (book_id)
        REFERENCES Books(book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT chk_return_date
        CHECK (return_date IS NULL OR return_date >= borrow_date),

    INDEX idx_borrowing_member_id (member_id),
    INDEX idx_borrowing_book_id (book_id),
    INDEX idx_borrowing_borrow_date (borrow_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Stores library staff members
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;