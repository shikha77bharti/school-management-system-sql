USE school_management_db;

SELECT 
    s.full_name AS student_name,
    s.class_grade,
    c.course_name,
    t.full_name AS teacher_name,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id
ORDER BY s.full_name;

SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT 
    s.full_name AS student_name,
    c.course_name,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS present_days,
    COUNT(a.attendance_id) AS total_classes_recorded
FROM students s
JOIN attendance a ON s.student_id = a.student_id
JOIN courses c ON a.course_id = c.course_id
GROUP BY s.student_id, s.full_name, c.course_id, c.course_name;

UPDATE enrollments
SET grade = 'A+'
WHERE student_id = 3 AND course_id = 2;