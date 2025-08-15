-- Use database attendance_tracker
USE attendance_tracker;

-- 1. Show all students
SELECT * FROM students;

-- 2. Show attendance of all students
SELECT * FROM attendance;

-- 3. Show attendance for a specific date
SELECT s.name, a.date, a.status
FROM attendance a
JOIN students s ON a.student_id=s.id
WHERE a.status='present' AND a.date='2023-10-02';

-- 4. Count total presents and absents per student
SELECT s.name,
       COUNT(CASE WHEN a.status = 'present' THEN 1 END) AS total_present,
       COUNT(CASE WHEN a.status = 'absent' THEN 1 END) AS total_absent
FROM students s
LEFT JOIN attendance a ON s.id = a.student_id
GROUP BY s.name;

-- 5. Students absent more than or equal to 1 times
SELECT s.name,
       COUNT(*) AS total_absent
FROM students s
JOIN attendance a ON s.id = a.student_id
WHERE a.status = 'absent'
GROUP BY s.name
HAVING COUNT(*) >=1;

-- 6. All students with total attendance percentage
SELECT s.name,
       ROUND(
           (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
           2
       ) AS attendance_percentage
FROM students s
JOIN attendance a ON s.id = a.student_id
GROUP BY s.name;

-- 7. Students with perfect attendance
SELECT s.name
FROM students s
JOIN attendance a ON s.id = a.student_id
GROUP BY s.name
HAVING SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) = 0;

