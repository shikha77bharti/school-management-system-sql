USE school_management_db;

INSERT INTO teachers (full_name, email, department, hire_date) VALUES
('Rajesh Verma', 'rajesh.verma@school.edu', 'Mathematics', '2021-06-15'),
('Ananya Sen', 'ananya.sen@school.edu', 'Computer Science', '2022-01-10'),
('Vikram Nair', 'vikram.nair@school.edu', 'Science', '2020-08-01');

INSERT INTO students (full_name, email, gender, date_of_birth, class_grade) VALUES
('Aarav Sharma', 'aarav.sharma@student.edu', 'Male', '2009-05-14', '10-A'),
('Priya Das', 'priya.das@student.edu', 'Female', '2009-08-22', '10-A'),
('Rohan Gupta', 'rohan.gupta@student.edu', 'Male', '2008-11-03', '10-B'),
('Sneha Roy', 'sneha.roy@student.edu', 'Female', '2009-02-19', '10-B');

INSERT INTO courses (course_name, course_code, teacher_id) VALUES
('Algebra & Geometry', 'MATH101', 1),
('Database Fundamentals', 'CS102', 2),
('General Physics', 'SCI103', 3);

INSERT INTO enrollments (student_id, course_id, grade) VALUES
(1, 1, 'A'),
(1, 2, 'A+'),
(2, 1, 'A+'),
(2, 2, 'A'),
(3, 2, 'B+'),
(3, 3, 'B'),
(4, 1, 'A'),
(4, 3, 'A+');

INSERT INTO attendance (student_id, course_id, attendance_date, status) VALUES
(1, 2, '2026-12-10', 'Present'),
(2, 2, '2026-12-10', 'Present'),
(3, 2, '2026-12-10', 'Absent'),
(4, 3, '2026-12-10', 'Present');