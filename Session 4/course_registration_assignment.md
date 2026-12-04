# Assignment case — Course registration at an evening academy

An evening academy keeps a separate registration list for each course. When someone signs up for several courses, the coordinator copies their personal details onto each list. If those details change, the coordinator has to find and update every copy. The academy wants one database where the coordinator can maintain each person’s details once and manage each course registration independently.

The coordinator must be able to register a student before they choose a course and publish a course before anyone signs up. For each student, the academy records a first name, a last name, a date of birth if supplied, and whether the student is active. For each course, it records a title and the number of ECTS credits.

A student can take several courses, and a course can have several students. Each enrollment connects one student to one course. The coordinator records when the enrollment was made and its current status. A new enrollment starts as active. The same student can enroll only once in a given course.

When a student completes a course, the coordinator updates the status of that enrollment. If a registration was entered by mistake, the coordinator must be able to remove it while preserving the student, the course, and every other enrollment.

## Assignment

1. **Draw the ER diagram in draw.io.** Use Crow’s Foot notation, mark the primary keys, and show the minimum and maximum at both ends of each relationship. Ask a partner to trace how your model represents both a student who has yet to choose a course and a course with no enrollments.
2. **Map the diagram to tables.** List the columns and mark the primary and foreign keys. Decide whether an enrollment needs its own identifier or can use the student and course identifiers together. Explain how your choice prevents duplicate enrollments, including any additional constraint you need.
3. **Build the database in MariaDB.** Choose suitable data types, mark required fields, and set defaults where appropriate. Add the constraints that enforce the registration rules. Inspect the resulting tables and keys in DBeaver.
4. **Test the registration process.** Create your own fictional records for five students, five courses, and ten enrollments. Update the status of one enrollment and delete another. Before each change, preview the affected row with a `SELECT` using the same `WHERE` condition. Afterward, use `SELECT` and `COUNT(*)` to verify which enrollment changed and which records remain.
