create database school_management;
use school_management;

CREATE TABLE Enrollment (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
('SV01', 'MH01', '2025-01-10'),
('SV01', 'MH02', '2025-01-10'),
('SV02', 'MH01', '2025-01-11'),
('SV02', 'MH03', '2025-01-11');

SELECT * FROM Enrollment;
SELECT student_id, subject_id, enroll_date
FROM Enrollment
WHERE student_id = 'SV01';
