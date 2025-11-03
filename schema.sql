-- Database Schema for Student Information System (SQLite compatible)

PRAGMA foreign_keys = ON;

-- Students table
CREATE TABLE Students (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    date_of_birth TEXT,
    enrollment_date TEXT NOT NULL
);

-- Courses table
CREATE TABLE Courses (
    id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    course_code TEXT UNIQUE NOT NULL,
    credits INTEGER NOT NULL,
    department TEXT
);

-- Enrollments table (junction table for many-to-many relationship)
CREATE TABLE Enrollments (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrollment_date TEXT NOT NULL,
    grade TEXT,
    FOREIGN KEY (student_id) REFERENCES Students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(id) ON DELETE CASCADE,
    UNIQUE(student_id, course_id) -- Prevent duplicate enrollments
);

-- Sample data
INSERT INTO Students (first_name, last_name, email, date_of_birth, enrollment_date)
VALUES ('John', 'Doe', 'john.doe@example.com', '2000-01-15', '2023-09-01');

INSERT INTO Students (first_name, last_name, email, date_of_birth, enrollment_date)
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '1999-05-20', '2023-09-01');

INSERT INTO Courses (course_name, course_code, credits, department)
VALUES ('Introduction to Computer Science', 'CS101', 3, 'Computer Science');

INSERT INTO Courses (course_name, course_code, credits, department)
VALUES ('Database Systems', 'CS201', 4, 'Computer Science');

INSERT INTO Courses (course_name, course_code, credits, department)
VALUES ('Calculus I', 'MATH101', 4, 'Mathematics');

INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade)
VALUES (1, 1, '2023-09-01', 'A');

INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade)
VALUES (1, 2, '2023-09-01', 'B+');

INSERT INTO Enrollments (student_id, course_id, enrollment_date)
VALUES (2, 1, '2023-09-01');

INSERT INTO Enrollments (student_id, course_id, enrollment_date)
VALUES (2, 3, '2023-09-01');

-- Queries

-- Insert a new student record
INSERT INTO Students (first_name, last_name, email, date_of_birth, enrollment_date)
VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', '2001-03-10', '2023-09-01');

-- Fetch all courses enrolled by a student (student_id = 1)
SELECT c.course_name, c.course_code, c.credits, e.enrollment_date, e.grade
FROM Courses c
JOIN Enrollments e ON c.id = e.course_id
WHERE e.student_id = 1;

-- Count number of students in each course
SELECT c.course_name, c.course_code, COUNT(e.student_id) AS student_count
FROM Courses c
LEFT JOIN Enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.course_code
ORDER BY student_count DESC;
