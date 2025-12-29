create database school_management;
use school_management;

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL,
    CHECK (credit > 0)
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
('MH1', 'Lập trình 1', 3),
('MH2', 'Lập trình 2', 4),
('MH3', 'Lập trình 3', 5);

UPDATE Subject
SET subject_name = 'Lập trình 4'
WHERE subject_id = 'MH3';

SELECT * FROM Subject;
SELECT subject_id, subject_name FROM Subject;
SELECT subject_id, subject_name, credit
FROM Subject
WHERE credit >= 4;

