```sql
CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE College(
    college_id INT AUTO_INCREMENT PRIMARY KEY,
    college_name VARCHAR(100),
    address VARCHAR(100)
);

CREATE TABLE Degree(
    degree_id INT AUTO_INCREMENT PRIMARY KEY,
    degree_name VARCHAR(100),
    duration INT
);

CREATE TABLE Student(
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    exam_seat_no VARCHAR(20) UNIQUE,
    student_name VARCHAR(100),
    college_id INT,
    degree_id INT,
    exam_fee DECIMAL(10,2),
    FOREIGN KEY(college_id) REFERENCES College(college_id),
    FOREIGN KEY(degree_id) REFERENCES Degree(degree_id)
);

CREATE TABLE Subject(
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(100),
    section VARCHAR(10)
);

CREATE TABLE Student_Subject(
    student_id INT,
    subject_id INT,
    PRIMARY KEY(student_id, subject_id),
    FOREIGN KEY(student_id) REFERENCES Student(student_id),
    FOREIGN KEY(subject_id) REFERENCES Subject(subject_id)
);

CREATE TABLE Exam_Centre(
    centre_id INT AUTO_INCREMENT PRIMARY KEY,
    centre_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Exam(
    exam_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_id INT,
    centre_id INT,
    exam_date DATE,
    exam_time TIME,
    FOREIGN KEY(subject_id) REFERENCES Subject(subject_id),
    FOREIGN KEY(centre_id) REFERENCES Exam_Centre(centre_id)
);

CREATE TABLE Result(
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    marks INT,
    grade VARCHAR(5),
    FOREIGN KEY(student_id) REFERENCES Student(student_id),
    FOREIGN KEY(subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO College(college_name,address)
VALUES
('Vidyalankar Institute','Mumbai'),
('VJTI','Mumbai'),
('Thadomal Shahani College','Mumbai');

INSERT INTO Degree(degree_name,duration)
VALUES
('B.E EXTC',4),
('B.E Computer',4),
('B.E IT',4);

INSERT INTO Subject(subject_name,section)
VALUES
('Database Management System','A'),
('Operating System','A'),
('Computer Network','B'),
('Java Programming','A');

INSERT INTO Exam_Centre(centre_name,location)
VALUES
('Mumbai Centre 1','Dadar'),
('Mumbai Centre 2','Andheri');

INSERT INTO Student
(exam_seat_no,student_name,college_id,degree_id,exam_fee)
VALUES
('EXTC001','Kunal Pawar',1,1,1500),
('EXTC002','Rahul Sharma',1,1,1500),
('COMP001','Amit Patil',2,2,1500),
('IT001','Sneha Joshi',3,3,1500);

INSERT INTO Student_Subject
VALUES
(1,1),
(1,2),
(2,1),
(3,3),
(4,4);

INSERT INTO Exam(subject_id,centre_id,exam_date,exam_time)
VALUES
(1,1,'2026-07-01','10:00:00'),
(2,1,'2026-07-02','10:00:00'),
(3,2,'2026-07-03','10:00:00'),
(4,2,'2026-07-04','10:00:00');

INSERT INTO Result(student_id,subject_id,marks,grade)
VALUES
(1,1,88,'A'),
(1,2,92,'A'),
(2,1,75,'B'),
(3,3,80,'A'),
(4,4,90,'A');

SELECT * FROM Student;

SELECT * FROM Result;

SELECT s.student_name, c.college_name
FROM Student s
JOIN College c
ON s.college_id = c.college_id;

SELECT s.student_name, sub.subject_name, r.marks
FROM Result r
JOIN Student s
ON r.student_id = s.student_id
JOIN Subject sub
ON r.subject_id = sub.subject_id;

SELECT MAX(marks) AS HighestMarks
FROM Result;

SELECT AVG(marks) AS AverageMarks
FROM Result;
```
