CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 3. Bảng Course
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    UNIQUE(student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    
    UNIQUE(student_id, course_id),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2002-01-01', 'a@gmail.com'),
('Tran Thi B', '2002-02-02', 'b@gmail.com'),
('Le Van C', '2002-03-03', 'c@gmail.com'),
('Pham Thi D', '2002-04-04', 'd@gmail.com'),
('Hoang Van E', '2002-05-05', 'e@gmail.com');

INSERT INTO Instructor (full_name, email) VALUES
('Thay Minh', 'minh@gmail.com'),
('Co Lan', 'lan@gmail.com'),
('Thay Hung', 'hung@gmail.com'),
('Co Hoa', 'hoa@gmail.com'),
('Thay Nam', 'nam@gmail.com');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('SQL Co Ban', 'Hoc SQL tu dau', 20, 1),
('Java Core', 'Lap trinh Java', 25, 2),
('Web Design', 'HTML CSS JS', 30, 3),
('Python', 'Lap trinh Python', 22, 4),
('Data Analysis', 'Phan tich du lieu', 28, 5);

INSERT INTO Enrollment (student_id, course_id) VALUES
(1,1),
(1,2),
(2,1),
(3,3),
(4,4),
(5,5);

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1,1,7.5,8.0),
(1,2,6.5,7.0),
(2,1,8.0,9.0),
(3,3,5.5,6.5),
(4,4,7.0,7.5),
(5,5,8.5,9.5);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'Khóa học SQL nâng cao'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 5;

DELETE FROM Result
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Result;