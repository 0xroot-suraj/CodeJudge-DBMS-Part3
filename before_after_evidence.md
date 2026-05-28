# Before and After Repair Evidence

## Repair 1 — Negative Submission Scores

Before Repair:
Records with scores below zero were detected.

Repair Action:
Negative scores were updated to 0 in the staging table.

After Repair:
No negative scores remained.

---

## Repair 2 — Duplicate Enrollment Records

Before Repair:
Duplicate student-course enrollment combinations were found.

Repair Action:
Duplicate rows were removed while preserving one valid enrollment record.

After Repair:
Each student-course combination became unique.

---

## Repair 3 — Invalid Student Emails

Before Repair:
Some student email fields were NULL or incorrectly formatted.

Repair Action:
Placeholder values were inserted for manual review.

After Repair:
No blank or invalid email values remained in staging data.

---

## Repair 4 — Invalid Similarity Scores

Before Repair:
Some plagiarism similarity scores were outside the valid range of 0–100.

Repair Action:
Values were normalized to remain within the valid range.

After Repair:
All similarity scores became valid.

---

## Repair 5 — Blank Course Titles

Before Repair:
Some course titles were NULL or blank.

Repair Action:
Placeholder titles were assigned.

After Repair:
No empty course titles remained.
