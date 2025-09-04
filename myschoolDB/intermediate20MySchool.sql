use schooldb;




show tables;
select * from departments;
select * from students;
select * from teachers;

-- 1. Add a new column `Phone VARCHAR(15)` to the `Students` table.
ALTER TABLE students
add Phone varchar(50);

-- 2. Rename the column `Phone` to `MobileNo`.
ALTER TABLE students
change Phone MobileNo varchar(50);

-- 3. Modify the column `Age` to `SMALLINT`.

ALTER TABLE students
modify Age smallint(12);

-- 4. Drop the `MobileNo` column.
alter table students
drop MobileNo;

-- 5. Rename the `Students` table to `Pupils`.
RENAME TABLE students TO Pupils;

-- 6. Find the total number of students.
SELECT count(*) as totalStudents FROM students;
-- 7. Find the average age of students.
select avg(age) from students;
-- 8. Find the maximum and minimum age of students.
select max(age) maxage,min(age) minage from students;
-- 9. Count how many students are in each `Grade`.
SELECT count(grade), grade
 FROM students
 group by grade;
-- 10. Retrieve grades having more than 3 students (`HAVING`).
select grade, count(grade)
From students
group by grade
having  count(grade)>3;


-- 11. Retrieve students sorted by `Age` in descending order.
SELECT age FROM students order by Age DESC;
-- 12. Show the top 3 oldest students (`LIMIT`).
SELECT * FROM students order by name  limit 3;
-- 13. Create a table `Teachers` with `TeacherID`, `TeacherName`, `DeptID` (FK).
 create TABLE Teachers(TeacherID INT PRIMARY KEY, TeacherName VARCHAR(50),DeptID INT, FOREIGN  key(DeptID) REFERENCES departments(DeptID));

-- 14. Write a query using **INNER JOIN** to fetch all students with their department names.
select a.* ,b.DeptName
FROM students as a
INNER JOIN departments as b
using(deptID);
-- 15. Write a query using **LEFT JOIN** to show all students and their department names (even if not assigned).
select a.* ,b.DeptName
FROM students as a
LEFT JOIN departments as b
using(deptID);


-- 16. Write a query using **RIGHT JOIN** to show all departments and the students in them.
select a.* ,b.DeptName
FROM students as a
RIGHT JOIN departments as b
using(deptID);
-- 17. Write a query using **FULL OUTER JOIN** (simulate using UNION of LEFT + RIGHT).
select a.* ,b.DeptName
FROM students as a
LEFT JOIN departments as b
using(deptID)
UNION
select a.* ,b.DeptName
FROM students as a
RIGHT JOIN departments as b
using(deptID);
-- 18. Find students who do not belong to any department (LEFT EXCLUSIVE JOIN).
select a.* ,b.DeptName
FROM students as a
LEFT JOIN departments as b
using(deptID)
WHERE b.deptID IS NULL;
-- 19. Find departments with no students (RIGHT EXCLUSIVE JOIN).
select a.* ,b.DeptName
FROM students as a
RIGHT JOIN departments as b
using(deptID)
WHERE b.deptID IS NULL;

-- 20. Write a query to combine `Students` and `Teachers` names using **UNION**.
SELECT name as studentsname from students
UNION
select TeacherName as teachersName from teachers;

-- 21. Write a query using **UNION ALL** to list all names (including duplicates).
SELECT name as studentsname from students
UNION ALL
select TeacherName as teachersName from teachers;

-- 22. Create a subquery to find students older than the average age.
select name, age from students where age>(select avg(age) from students);
-- 23. Write a subquery to find students in the same department as 'John'.
select * from students;

DESCRIBE students;
SHOW CREATE TABLE students;


insert into students (StudentId,  name) values(11,'John');

update students
set deptID=5
where studentId=11;

SELECT DeptName, deptID FROM departments where DeptID = (SELECT DeptID FROM students where name = 'John' limit 1);

SELECT DeptName 
FROM departments 
WHERE DeptID = (
    SELECT DeptID 
    FROM students 
    WHERE Name = 'John'
    LIMIT 1
);


-- 24. Write a subquery in the `FROM` clause to calculate average age per grade.
select sub.avg_age from (select grade,avg(age) AS avg_age from students GROUP BY grade) as sub;

SELECT sub.Grade, sub.avg_age
FROM (
    SELECT Grade, AVG(Age) AS avg_age
    FROM students
    GROUP BY Grade
) AS sub;

-- 25. Write a query to find students whose `DeptID` exists in the `Departments` table (use `IN`).
select name, DeptID from students where DeptID IN (select  DeptID from departments);

-- Note: In operator take a single coumns and wile comparing we need to take the same/similiar type of coulmn like deptID on both side.


-- 26. Write a query to find students who are not in any department (`NOT IN`).
select name, DeptID from students where DeptID NOT IN (select  DeptID from departments  WHERE DeptID IS NOT NULL);
-- 27. Write a query to find students who have the highest age using `ALL`.
select Name, Age from students where Age >= ALL (select Age from students group by Name );


-- 28. Write a query to check if any student is younger than 6 (`ANY`).
select name, age from students where age <= ANY (select age from students);
-- 29. Create a **VIEW** that shows student names and their department names.

CREATE VIEW studDept as 
select a.name, b.DeptName
from students as a
JOIN departments as b
using(DeptID);

select DeptID, DeptName from departments;


-- 30. Select all records from that view.
SELECT * FROM studDept;

DROP VIEW viewNames;



