create database school_management;
use school_management;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    enrollment_date DATE NOT NULL,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

CREATE TABLE Score (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    score DECIMAL(4,2),
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id, subject_id) REFERENCES Enrollment(student_id, subject_id),
    CHECK (score >= 0 AND score <= 10)
);

INSERT INTO Student (student_id, full_name)
VALUES ('SV1', 'Nguyễn Văn A');

UPDATE Score SET score = 9.0 WHERE student_id = 'SV1' AND subject_id = 'MH01';

DELETE FROM Score WHERE student_id = 'SV1' AND subject_id = 'MH01';

SELECT s.student_id, s.full_name, sub.subject_name FROM Student s 
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Subject sub ON e.subject_id = sub.subject_id;
