create database school_management;
use school_management;

CREATE TABLE Student(
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE,
    email VARCHAR(100)
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
('SV1', 'Nguyễn Văn A', '2006-06-06', 'a@gmail.com'),
('SV2', 'Nguyễn Văn B', '2006-06-07', 'b@gmail.com'),
('SV3', 'Nguyễn Văn ', '2006-06-08', 'c@gmail.com');

UPDATE Student SET email = 'sv3@school.edu' WHERE student_id = 'SV1';
UPDATE Student SET date_of_birth = '2004-06-06' WHERE student_id = 'SV2';
DELETE FROM Student WHERE student_id = 'SV3';

