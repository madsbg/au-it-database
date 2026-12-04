-- Session 7, exercises
USE session7

SELECT * FROM Address;

SELECT * FROM Users
WHERE first_name = 'Asta';


-- 1. Show which courses each student is enrolled in. Return the student name and the course name.
SELECT
  CONCAT_WS(" ", first_name, lastname) AS 'Student name',
  coursename AS 'Course name'
FROM Users AS u
JOIN enrollments AS e
  ON u.id = e.user_id
JOIN Course AS c
  ON c.id = e.course_id
ORDER BY u.id;


-- 2. Show who teaches each course and where the course takes place. Return the course name, teacher name, room name, and building.
SELECT
  c.coursename,
  CONCAT_WS(" ", t.firstname, t.lastname) AS 'Teacher name',
  r.room_name AS 'Room name',
  r.building AS 'Building'
FROM Course AS c
JOIN Teacher AS t
  ON c.teacher_id = t.id
JOIN Rooms AS r
  ON c.room_id = r.id
ORDER BY c.coursename;

-- 3. Show a full overview of each enrollment. Return the student name, course name, teacher name, room name, and grade.
SELECT
  u.id,
  CONCAT_WS(" ", u.first_name, u.lastname) AS 'Student name',
  coursename AS 'Course name',
  CONCAT_WS(" ", t.firstname, t.lastname) AS 'Teacher name',
  r.room_name AS 'Room name',
  e.grade AS 'Grade'
FROM Users AS u
JOIN enrollments AS e
  ON u.id = e.user_id
JOIN Course AS c
  ON c.id = e.course_id
JOIN Teacher AS t
  ON c.teacher_id = t.id
JOIN Rooms AS r
  ON c.room_id = r.id
ORDER BY u.id;
