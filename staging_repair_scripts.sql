
-- =========================================
-- CREATE STAGING TABLES
-- =========================================

CREATE TABLE students_staging AS
SELECT * FROM students;

CREATE TABLE submissions_staging AS
SELECT * FROM submissions;

CREATE TABLE enrollments_staging AS
SELECT * FROM enrollments;

-- =========================================
-- REPAIR 1: FIX NEGATIVE SCORES
-- =========================================

-- BEFORE
SELECT submission_id, score
FROM submissions_staging
WHERE score < 0;

-- REPAIR
UPDATE submissions_staging
SET score = 0
WHERE score < 0;

-- AFTER
SELECT submission_id, score
FROM submissions_staging
WHERE score < 0;

-- =========================================
-- REPAIR 2: REMOVE DUPLICATE ENROLLMENTS
-- =========================================

-- BEFORE
SELECT student_id, course_id, COUNT(*)
FROM enrollments_staging
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;

-- REPAIR
DELETE FROM enrollments_staging
WHERE rowid NOT IN
(
    SELECT MIN(rowid)
    FROM enrollments_staging
    GROUP BY student_id, course_id
);

-- AFTER
SELECT student_id, course_id, COUNT(*)
FROM enrollments_staging
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;

-- =========================================
-- REPAIR 3: FIX INVALID EMAILS
-- =========================================

-- BEFORE
SELECT student_id, email
FROM students_staging
WHERE email IS NULL
   OR email NOT LIKE '%@%.%';

-- REPAIR
UPDATE students_staging
SET email = 'manual_review_required@example.com'
WHERE email IS NULL
   OR email NOT LIKE '%@%.%';

-- AFTER
SELECT student_id, email
FROM students_staging
WHERE email IS NULL
   OR email NOT LIKE '%@%.%';

-- =========================================
-- REPAIR 4: FIX INVALID SIMILARITY SCORES
-- =========================================

-- BEFORE
SELECT *
FROM plagiarism_flags
WHERE similarity_score < 0
   OR similarity_score > 100;

-- REPAIR
UPDATE plagiarism_flags
SET similarity_score =
CASE
    WHEN similarity_score < 0 THEN 0
    WHEN similarity_score > 100 THEN 100
    ELSE similarity_score
END;

-- AFTER
SELECT *
FROM plagiarism_flags
WHERE similarity_score < 0
   OR similarity_score > 100;

-- =========================================
-- REPAIR 5: FIX BLANK COURSE TITLES
-- =========================================

-- BEFORE
SELECT *
FROM courses
WHERE course_title IS NULL
   OR TRIM(course_title) = '';

-- REPAIR
UPDATE courses
SET course_title = 'Untitled Course'
WHERE course_title IS NULL
   OR TRIM(course_title) = '';

-- AFTER
SELECT *
FROM courses
WHERE course_title IS NULL
   OR TRIM(course_title) = '';