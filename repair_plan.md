# Repair Plan

## Introduction

The imported CodeJudge dataset was audited for integrity, relationship, and domain-related issues. Since the raw data may intentionally contain inconsistencies, repair actions must be performed carefully using staging tables instead of directly modifying production-style tables.

---

# Repair Strategy Overview

The following repair approaches were considered:

| Issue Type                     | Repair Strategy                        |
| ------------------------------ | -------------------------------------- |
| Invalid values                 | Correct value if reliable              |
| Missing foreign key references | Manual verification                    |
| Duplicate records              | Remove duplicates after validation     |
| Invalid timestamps             | Correct if logical correction possible |
| Broken relationships           | Move to staging/rejected records       |
| NULL mandatory fields          | Attempt recovery or flag for review    |

---

# Example Repair Decisions

## Example 1 — Invalid Email

Issue:
Student record with invalid or blank email.

Example ID:
`student_id = ST102`

Repair Action:
Manual verification required before correction.

Reason:
Email cannot be safely guessed automatically.

---

## Example 2 — Duplicate Enrollment

Issue:
Duplicate enrollment for same student and course.

Example:

```text id="d4q43p"
(student_id = ST045, course_id = CS201)
```

Repair Action:
Delete duplicate row after preserving one valid record.

Reason:
A student should not enroll in the same course multiple times.

---

## Example 3 — Submission Score Greater Than Maximum Score

Issue:
Submission score exceeds problem maximum marks.

Example:

```text id="8t2a4v"
submission_id = SUB301
```

Repair Action:
Update score to maximum allowed score.

Reason:
Scores exceeding maximum marks violate grading rules.

---

## Example 4 — Invalid Difficulty Value

Issue:
Problem difficulty contains unexpected value.

Example:

```text id="53uwrj"
problem_id = PR021
```

Repair Action:
Move record for manual verification.

Reason:
Difficulty category cannot always be inferred reliably.

---

## Example 5 — Attendance Linked to Missing Student

Issue:
Attendance record references missing student.

Example:

```text id="jlwm3t"
attendance_id = ATT201
```

Repair Action:
Move record to rejected staging table.

Reason:
Relationship integrity is broken.

---

## Example 6 — Contest End Time Before Start Time

Issue:
Contest timing inconsistency.

Example:

```text id="mwn2jo"
contest_id = CT003
```

Repair Action:
Manual verification required.

Reason:
Incorrect timing cannot be assumed automatically.

---

## Example 7 — Invalid Submission Language

Issue:
Unexpected programming language value.

Example:

```text id="r3ydl9"
submission_id = SUB455
```

Repair Action:
Normalize language naming if obvious; otherwise verify manually.

---

## Example 8 — Invalid Similarity Score

Issue:
Similarity score outside valid range.

Example:

```text id="o6h7t1"
flag_id = FL009
```

Repair Action:
Correct only if source data available; otherwise flag for review.

---

# Staging Table Strategy

To avoid direct modification of imported data:

* staging copies of affected tables were created
* repair operations were tested on staging tables
* before/after validation queries were used

This approach reduces the risk of accidental data corruption.

---

# Conclusion

The repair strategy focused on:

* preserving original imported data
* maintaining auditability
* ensuring relational integrity
* minimizing unsafe automatic corrections

Manual verification was preferred wherever data could not be corrected reliably.
