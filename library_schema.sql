-- Library Management System Schema (SQLite compatible)
-- Normalized to 3NF: Tables are in third normal form with no transitive dependencies.

-- Books table
CREATE TABLE Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT NOT NULL,
    isbn TEXT UNIQUE,
    total_copies INTEGER NOT NULL DEFAULT 1,
    available_copies INTEGER NOT NULL DEFAULT 1
);

-- Members table
CREATE TABLE Members (
    member_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    phone TEXT,
    join_date TEXT NOT NULL
);

-- Loans table
CREATE TABLE Loans (
    loan_id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    loan_date TEXT NOT NULL,
    due_date TEXT NOT NULL,
    return_date TEXT,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE
);

-- Indexing strategy for faster queries:
-- Index on foreign keys for joins
CREATE INDEX idx_loans_book_id ON Loans(book_id);
CREATE INDEX idx_loans_member_id ON Loans(member_id);

-- Index on dates for filtering overdue and issued books
CREATE INDEX idx_loans_loan_date ON Loans(loan_date);
CREATE INDEX idx_loans_due_date ON Loans(due_date);
CREATE INDEX idx_loans_return_date ON Loans(return_date);  -- For NULL checks in queries
