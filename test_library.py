import sqlite3

# Connect to an in-memory SQLite database
conn = sqlite3.connect(':memory:')
cursor = conn.cursor()

# Read and execute the library schema
with open('library_schema.sql', 'r') as f:
    schema = f.read()

try:
    cursor.executescript(schema)
    print("Library schema executed successfully.")

    # Insert sample data
    cursor.execute("""
    INSERT INTO Books (title, author, isbn, total_copies, available_copies)
    VALUES ('The Great Gatsby', 'F. Scott Fitzgerald', '978-0-7432-7356-5', 5, 5)
    """)

    cursor.execute("""
    INSERT INTO Books (title, author, isbn, total_copies, available_copies)
    VALUES ('To Kill a Mockingbird', 'Harper Lee', '978-0-06-112008-4', 3, 3)
    """)

    cursor.execute("""
    INSERT INTO Books (title, author, isbn, total_copies, available_copies)
    VALUES ('1984', 'George Orwell', '978-0-452-28423-4', 4, 4)
    """)

    cursor.execute("""
    INSERT INTO Members (name, email, phone, join_date)
    VALUES ('John Doe', 'john.doe@example.com', '123-456-7890', '2020-01-15')
    """)

    cursor.execute("""
    INSERT INTO Members (name, email, phone, join_date)
    VALUES ('Jane Smith', 'jane.smith@example.com', '987-654-3210', '2021-03-20')
    """)

    cursor.execute("""
    INSERT INTO Loans (book_id, member_id, loan_date, due_date)
    VALUES (1, 1, '2023-11-01', '2023-11-15')
    """)

    cursor.execute("""
    INSERT INTO Loans (book_id, member_id, loan_date, due_date)
    VALUES (2, 1, '2023-10-01', '2023-10-15')
    """)

    cursor.execute("""
    INSERT INTO Loans (book_id, member_id, loan_date, due_date, return_date)
    VALUES (3, 2, '2023-09-01', '2023-09-15', '2023-09-10')
    """)

    print("Sample data inserted successfully.")

    # Execute the library queries and display results

    # Query 1: Retrieve all books currently issued
    print("\nBooks Currently Issued:")
    cursor.execute("""
        SELECT
            b.book_id,
            b.title,
            b.author,
            b.isbn,
            m.name AS member_name,
            l.loan_date,
            l.due_date
        FROM
            Books b
        JOIN
            Loans l ON b.book_id = l.book_id
        JOIN
            Members m ON l.member_id = m.member_id
        WHERE
            l.return_date IS NULL
        ORDER BY
            l.due_date;
    """)
    results = cursor.fetchall()
    for row in results:
        print(row)

    # Query 2: Find overdue books
    print("\nOverdue Books:")
    cursor.execute("""
        SELECT
            b.book_id,
            b.title,
            b.author,
            b.isbn,
            m.name AS member_name,
            l.loan_date,
            l.due_date,
            (julianday('now') - julianday(l.due_date)) AS days_overdue
        FROM
            Books b
        JOIN
            Loans l ON b.book_id = l.book_id
        JOIN
            Members m ON l.member_id = m.member_id
        WHERE
            l.return_date IS NULL
            AND l.due_date < date('now')
        ORDER BY
            days_overdue DESC;
    """)
    results = cursor.fetchall()
    for row in results:
        print(row)

    # Query 3: Count number of books loaned by each member
    print("\nNumber of Books Loaned by Each Member:")
    cursor.execute("""
        SELECT
            m.member_id,
            m.name AS member_name,
            COUNT(l.loan_id) AS books_loaned
        FROM
            Members m
        LEFT JOIN
            Loans l ON m.member_id = l.member_id
        GROUP BY
            m.member_id, m.name
        ORDER BY
            books_loaned DESC;
    """)
    results = cursor.fetchall()
    for row in results:
        print(row)

except sqlite3.Error as e:
    print(f"An error occurred: {e}")

finally:
    conn.close()
