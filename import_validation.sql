
-- =========================================
-- ROW COUNT VALIDATION
-- =========================================

SELECT 'batches' AS table_name, COUNT(*) AS row_count FROM batches;
SELECT 'courses', COUNT(*) FROM courses;
SELECT 'students', COUNT(*) FROM students;
SELECT 'enrollments', COUNT(*) FROM enrollments;
SELECT 'problems', COUNT(*) FROM problems;
SELECT 'test_cases', COUNT(*) FROM test_cases;
SELECT 'contests', COUNT(*) FROM contests;
SELECT 'contest_problems', COUNT(*) FROM contest_problems;
SELECT 'submissions', COUNT(*) FROM submissions;
SELECT 'test_results', COUNT(*) FROM test_results;
SELECT 'sessions', COUNT(*) FROM sessions;
SELECT 'attendance', COUNT(*) FROM attendance;
SELECT 'regrade_requests', COUNT(*) FROM regrade_requests;
SELECT 'plagiarism_flags', COUNT(*) FROM plagiarism_flags;
SELECT 'raw_student_import', COUNT(*) FROM raw_student_import;
SELECT 'operation_requests', COUNT(*) FROM operation_requests;

-- =========================================
-- DISTINCT PRIMARY KEY VALIDATION
-- =========================================

SELECT COUNT(DISTINCT student_id) FROM students;
SELECT COUNT(DISTINCT course_id) FROM courses;
SELECT COUNT(DISTINCT submission_id) FROM submissions;
SELECT COUNT(DISTINCT problem_id) FROM problems;

-- =========================================
-- NULL / BLANK VALUE CHECKS
-- =========================================

SELECT COUNT(*) AS missing_emails
FROM students
WHERE email IS NULL
   OR TRIM(email) = '';

SELECT COUNT(*) AS missing_roll_numbers
FROM students
WHERE roll_number IS NULL
   OR TRIM(roll_number) = '';

SELECT COUNT(*) AS missing_problem_titles
FROM problems
WHERE title IS NULL
   OR TRIM(title) = '';

-- =========================================
-- EMPTY TABLE CHECKS
-- =========================================

SELECT 'students' AS table_name
WHERE NOT EXISTS (SELECT 1 FROM students);

SELECT 'submissions'
WHERE NOT EXISTS (SELECT 1 FROM submissions);

SELECT 'test_results'
WHERE NOT EXISTS (SELECT 1 FROM test_results);

-- =========================================
-- EXPECTED CSV ROW COUNT VALIDATION
-- =========================================

-- Expected counts based on dataset dictionary:
-- students = 320
-- submissions = 2501
-- test_results = 9673
-- contests = 12
-- etc.