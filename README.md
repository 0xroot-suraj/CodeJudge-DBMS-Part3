# CodeJudge Database System — Part 3

## Overview

This repository contains the solution for Part 3 of the CodeJudge SQL & DBMS assignment.

The objective of this part was to audit the imported database for integrity issues, validate relationships and domain rules, and design safe repair strategies using staging tables.

---

# Repository Files

| File                         | Purpose                                                |
| ---------------------------- | ------------------------------------------------------ |
| `import_validation.sql`      | Row-count and import validation queries                |
| `integrity_audit.sql`        | Primary key, uniqueness, and foreign key audit queries |
| `domain_rule_checks.sql`     | Domain and rule validation queries                     |
| `repair_plan.md`             | Repair strategy documentation                          |
| `staging_repair_scripts.sql` | Safe repair operations on staging tables               |
| `before_after_evidence.md`   | Summary of repair evidence                             |
| `README.md`                  | Project overview                                       |

---

# Audit Areas Covered

The audit process included:

* row-count validation
* duplicate detection
* foreign key relationship validation
* domain constraint checking
* timestamp validation
* NULL and blank value validation
* staging-based repair operations

---

# Repair Strategy

Repairs were intentionally performed on staging tables rather than directly modifying imported tables.

This approach improves:

* safety
* traceability
* auditability
* rollback capability

---

# Tools Used

* SQLite
* VS Code
* SQL Extensions
* GitHub

---

# Notes

The dataset intentionally contains realistic inconsistencies and integrity issues for educational SQL auditing exercises.
