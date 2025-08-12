CREATE DATABASE school_db;
USE school_db;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    email VARCHAR(100)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(50),
    duration_months INT
);

ALTER TABLE students
ADD course_id INT,
ADD CONSTRAINT fk_course
FOREIGN KEY (course_id) REFERENCES courses(course_id);

INSERT INTO courses (course_name, duration_months) VALUES
('Mathematics', 6),
('Science', 8),
('Computer Science', 12);


INSERT INTO students (student_name, age, email, course_id) VALUES
('Amitabh Kumar', 21, 'amitabh@gmail.com', 1),
('Priyanka Singh', 19, 'priyanka@yahoo.com', 2),
('Rahul Sharma', 22, 'rahul@gmail.com', 3),
('Neha Verma', 20, 'neha@hotmail.com', 1),
('Vikram Patel', 23, 'vikram@gmail.com', 2);

ALTER TABLE students ADD phone_number VARCHAR(15);
desc students;
ALTER TABLE courses CHANGE duration_months course_duration INT;
desc courses;
ALTER TABLE students DROP COLUMN email;
desc students;

SELECT students.student_name, courses.course_name
FROM students
INNER JOIN courses ON students.course_id = courses.course_id;

SELECT students.student_name, courses.course_name
FROM students
INNER JOIN courses ON students.course_id = courses.course_id;

SELECT * FROM students WHERE age > 20;

SELECT courses.course_name, COUNT(students.student_id) AS total_students
FROM students
INNER JOIN courses ON students.course_id = courses.course_id
GROUP BY courses.course_name;

UPDATE students SET course_id = 3 WHERE student_id = 2;
SELECT * FROM students;


DELETE FROM students WHERE student_id = 4;
SELECT * FROM students;

