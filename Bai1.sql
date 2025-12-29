create database school_management;
use school_management;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
('SV1', 'Nguyễn Văn A', '2006-06-06', 'a@gmail.com'),
('SV2', 'Nguyễn Văn B', '2006-06-07', 'b@gmail.com'),
('SV3', 'Nguyễn Văn ', '2006-06-08', 'c@gmail.com');

SELECT * FROM Student;

SELECT student_id, full_name FROM Student;
