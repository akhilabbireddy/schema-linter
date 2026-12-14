-- Planted test schema for Schema Linter.
-- This schema has design problems ON PURPOSE. Do not fix them.
-- Re-running the file rebuilds all tables from scratch.

USE linter_test;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS fees_paid;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS clubs;
DROP TABLE IF EXISTS audit_notes;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name  VARCHAR(100),
    email      VARCHAR(100),
    dept_id    INT,                       -- planted: no foreign key, no index (R02, R03)
    INDEX idx_email (email),
    INDEX idx_email_dup (email)           -- planted: duplicate index (R06)
);

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(80)
);

CREATE TABLE courses (                    -- planted: no primary key (R01)
    course_id INT NOT NULL,
    title     VARCHAR(120),
    credits   INT,
    fee       FLOAT,                      -- planted: money as FLOAT (R04)
    UNIQUE KEY uq_course_id (course_id)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id    INT,
    course_id     INT,                    -- planted: no foreign key, no index (R02, R03)
    grade         CHAR(2),
    FOREIGN KEY (student_id) REFERENCES students (student_id)
);

CREATE TABLE fees_paid (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount     DOUBLE,                    -- planted: money as DOUBLE (R04)
    paid_on    DATE,
    FOREIGN KEY (student_id) REFERENCES students (student_id)
);

CREATE TABLE clubs (
    club_id    INT PRIMARY KEY,
    club_name  VARCHAR(80),
    member_ids VARCHAR(500)               -- planted: list in one column (R05)
);

CREATE TABLE audit_notes (
    note_id   INT PRIMARY KEY,
    note_text TEXT
);
