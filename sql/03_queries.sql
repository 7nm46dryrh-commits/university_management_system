SELECT s.last_name, s.first_name, g.group_name
FROM students s
JOIN groups g ON s.group_id = g.group_id
WHERE g.year_of_study BETWEEN 2 AND 4
  AND s.last_name LIKE 'А%'
ORDER BY s.last_name;

SELECT f.faculty_name,
       ROUND(AVG(gr.grade_value), 2) AS avg_gpa
FROM faculties f
JOIN departments d ON f.faculty_id = d.faculty_id
JOIN programs p ON d.department_id = p.department_id
JOIN groups g ON p.program_id = g.program_id
JOIN students s ON g.group_id = s.group_id
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades gr ON e.enrollment_id = gr.enrollment_id
GROUP BY f.faculty_name
HAVING AVG(gr.grade_value) > 60
ORDER BY avg_gpa DESC;

SELECT s.last_name, s.first_name,
       ROUND(AVG(gr.grade_value), 1) AS avg_grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades gr ON e.enrollment_id = gr.enrollment_id
GROUP BY s.student_id, s.last_name, s.first_name
HAVING AVG(gr.grade_value) < 60;

SELECT s.last_name, s.first_name,
       tf.amount - COALESCE(SUM(p.amount_paid), 0) AS debt
FROM students s
JOIN groups g ON s.group_id = g.group_id
JOIN tuition_fees tf ON g.program_id = tf.program_id AND tf.semester_id = 1
LEFT JOIN payments p ON s.student_id = p.student_id AND p.fee_id = tf.fee_id
GROUP BY s.student_id, s.last_name, s.first_name, tf.amount
HAVING tf.amount - COALESCE(SUM(p.amount_paid), 0) > 0;

SELECT s.last_name, s.first_name,
       ROUND(AVG(gr.grade_value), 1) AS avg_grade,
       CASE
           WHEN AVG(gr.grade_value) >= 90 THEN 'Үздік'
           WHEN AVG(gr.grade_value) >= 75 THEN 'Жақсы'
           WHEN AVG(gr.grade_value) >= 50 THEN 'Қанағаттанарлық'
           ELSE 'Қарыз'
       END AS academic_status
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades gr ON e.enrollment_id = gr.enrollment_id
GROUP BY s.student_id, s.last_name, s.first_name
ORDER BY avg_grade DESC;
