
-- =========================================
-- NEGATIVE SCORE CHECKS
-- =========================================

SELECT *
FROM submissions
WHERE score < 0;

-- =========================================
-- SCORE GREATER THAN MAX SCORE
-- =========================================

SELECT s.submission_id, s.score, p.max_score
FROM submissions s
JOIN problems p
ON s.problem_id = p.problem_id
WHERE s.score > p.max_score;

-- =========================================
-- INVALID DIFFICULTY VALUES
-- =========================================

SELECT *
FROM problems
WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');

-- =========================================
-- INVALID SUBMISSION STATUS
-- =========================================

SELECT *
FROM submissions
WHERE status NOT IN
(
    'Accepted',
    'Wrong Answer',
    'Runtime Error',
    'Compilation Error',
    'Time Limit Exceeded',
    'Success'
);

-- =========================================
-- INVALID LANGUAGE VALUES
-- =========================================

SELECT *
FROM submissions
WHERE language NOT IN
(
    'Python',
    'Java',
    'C++',
    'JavaScript'
);

-- =========================================
-- INVALID ATTENDANCE STATUS
-- =========================================

SELECT *
FROM attendance
WHERE attendance_status NOT IN
(
    'Present',
    'Absent',
    'Late'
);

-- =========================================
-- INVALID CONTEST STATUS
-- =========================================

SELECT *
FROM contests
WHERE contest_status NOT IN
(
    'Upcoming',
    'Active',
    'Completed'
);

-- =========================================
-- END TIME BEFORE START TIME
-- =========================================

SELECT *
FROM contests
WHERE end_time < start_time;

-- =========================================
-- RESOLVED TIME BEFORE REQUESTED TIME
-- =========================================

SELECT *
FROM regrade_requests
WHERE resolved_at < requested_at;

-- =========================================
-- EXECUTED TIME BEFORE REQUESTED TIME
-- =========================================

SELECT *
FROM operation_requests
WHERE executed_at < requested_at;

-- =========================================
-- SUBMISSION BEFORE ADMISSION DATE
-- =========================================

SELECT s.submission_id
FROM submissions s
JOIN students st
ON s.student_id = st.student_id
WHERE s.submitted_at < st.admission_date;

-- =========================================
-- NULL MANDATORY FIELD CHECKS
-- =========================================

SELECT *
FROM students
WHERE full_name IS NULL
   OR TRIM(full_name) = '';