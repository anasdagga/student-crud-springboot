-- ============================================
-- Student Management Database Setup Script
-- ============================================

-- 1) Create the database (if it doesn't exist)
CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

-- 2) Create the student table
-- NOTE: If you let Hibernate create it automatically (spring.jpa.hibernate.ddl-auto=update),
-- you can SKIP this CREATE TABLE step — Spring Boot will create it for you on first run.
-- This script is provided in case you want to create it manually or inspect the structure.

CREATE TABLE IF NOT EXISTS student (
    id     BIGINT AUTO_INCREMENT PRIMARY KEY,
    name   VARCHAR(255) NOT NULL,
    major  VARCHAR(255) NOT NULL,
    grade  DOUBLE
);

-- 3) (Optional) Insert sample data for testing
INSERT INTO student (name, major, grade) VALUES
('Anas Abu Daqa', 'Computer Science', 95.5),
('Sara Ahmed', 'Information Technology', 88.0),
('Mohammed Khalil', 'Software Engineering', 91.25),
('Lina Nasser', 'Computer Engineering', 76.75);

-- 4) Verify
SELECT * FROM student;
