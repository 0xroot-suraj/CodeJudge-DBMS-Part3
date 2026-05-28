
-- =========================================
-- PRIMARY KEY DUPLICATE CHECKS
-- =========================================

SELECT student_id, COUNT(*)
FROM students
GROUP BY student_id
HAVING COUNT(*) > 1;

SELECT course_id, COUNT(*)
FROM courses
GROUP BY course_id
HAVING COUNT(*) > 1;

-- =========================================
-- DUPLICATE EMAIL CHECKS
-- =========================================

SELECT email, COUNT(*)
FROM students
GROUP BY email
HAVING COUNT(*) > 1;

-- =========================================
-- DUPLICATE ENROLLMENTS
-- =========================================

SELECT student_id, course_id, COUNT(*)
FROM enrollments
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;

-- =========================================
-- DUPLICATE CONTEST PROBLEMS
-- =========================================

SELECT contest_id, problem_id, COUNT(*)
FROM contest_problems
GROUP BY contest_id, problem_id
HAVING COUNT(*) > 1;

-- =========================================
-- DUPLICATE TEST RESULTS
-- =========================================

SELECT submission_id, test_case_id, COUNT(*)
FROM test_results
GROUP BY submission_id, test_case_id
HAVING COUNT(*) > 1;

-- =========================================
-- DUPLICATE ATTENDANCE
-- =========================================

SELECT session_id, student_id, COUNT(*)
FROM attendance
GROUP BY session_id, student_id
HAVING COUNT(*) > 1;

-- =========================================
-- FOREIGN KEY RELATIONSHIP CHECKS
-- =========================================

SELECT student_id
FROM students
WHERE batch_id NOT IN
(
    SELECT batch_id
    FROM batches
);

SELECT enrollment_id
FROM enrollments
WHERE student_id NOT IN
(
    SELECT student_id
    FROM students
);

SELECT enrollment_id
FROM enrollments
WHERE course_id NOT IN
(
    SELECT course_id
    FROM courses
);

SELECT problem_id
FROM problems
WHERE course_id NOT IN
(
    SELECT course_id
    FROM courses
);

SELECT submission_id
FROM submissions
WHERE student_id NOT IN
(
    SELECT student_id
    FROM students
);

SELECT submission_id
FROM submissions
WHERE problem_id NOT IN
(
    SELECT problem_id
    FROM problems
);

SELECT result_id
FROM test_results
WHERE submission_id NOT IN
(
    SELECT submission_id
    FROM submissions
);

SELECT attendance_id
FROM attendance
WHERE student_id NOT IN
(
    SELECT student_id
    FROM students
);

SELECT request_id
FROM regrade_requests
WHERE submission_id NOT IN
(
    SELECT submission_id
    FROM submissions
);

SELECT flag_id
FROM plagiarism_flags
WHERE submission_id NOT IN
(
    SELECT submission_id
    FROM submissions
);
