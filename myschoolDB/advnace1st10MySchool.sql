use schooldb;

show tables;
select *from students;
select *from departments;
select *from teachers;

-- 1. Write a query to find the **2nd highest age** of students.
select name, age from students where age =(select distinct  age from students limit 1 offset 1);

-- 2. Retrieve the **Nth highest salary** using subquery.
select  name, Salary from students where Salary =(select distinct Salary from students order by  Salary DESC limit 1 offset 1);

-- SELECT name, Salary 
-- FROM students 
-- WHERE Salary = (
--     SELECT DISTINCT Salary 
--     FROM students 
--     ORDER BY Salary DESC
--     LIMIT 1 OFFSET N-1
-- );

-- 3. Find students who share the same age (duplicates).
select name, age from students where age in (select age from students group by age having count(*)>1);

SELECT age
FROM students
GROUP BY age
HAVING COUNT(*) > 1;

-- 4. Delete duplicate records from `Students`.
delete FROM students
where StudentID not in  ( select * from (select min(StudentID) from students group by name, age, DeptID, gender having count(*)>1) as keep );

-- the query says delete all except keep : not IN
-- NOTE: very important for duplicate we genrally check with having count(*)> (this means at leas having the count morethan 1) and we used min(studentId)
--  (here it means at least keeping 1) : search/check how to use duplicate and delete deuplicate.

-- 5. Find students who do not have an email assigned.
select name, email from students where email is null;


-- 6. Find students whose email is not null.
select name, email from students where email is not null;

-- 7. Write a query using **CASE** to assign remarks:
-- - Age < 10 → 'Child'
-- - Age between 10 and 18 → 'Teen'
-- - Age > 18 → 'Adult'.

select 
case
when Age < 10 then 'Child'
when Age between 10 and 18 then 'Teen'
when Age > 18 then 'Adult'
end
from students;

SELECT 
  CASE
    WHEN Age < 10 THEN 'Child'
    WHEN Age BETWEEN 10 AND 18 THEN 'Teen'
    WHEN Age > 18 THEN 'Adult'
    ELSE 'Unknown' -- Optional fallback
  END AS Age_Remark
FROM students;

-- 1. Find the department with the **maximum number of students**.
SELECT 
  b.DeptID,
  b.DeptName,
  COUNT(a.StudentID) AS student_count
FROM students AS a
LEFT JOIN departments AS b
USING(DeptID)
GROUP BY b.DeptID, b.DeptName
ORDER BY student_count DESC
LIMIT 1;

-- 2. Find the department with the **minimum number of students**.
SELECT 
  b.DeptID,
  b.DeptName,
  COUNT(a.StudentID) AS student_count
FROM students AS a
LEFT JOIN departments AS b
USING(DeptID)
GROUP BY b.DeptID, b.DeptName
ORDER BY student_count asc
LIMIT 1;

-- 3. Retrieve students using a **self join** to show managers and employees (simulate with `ManagerID`).
SELECT 
  b.StudentID AS EmployeeID, 
  b.Name AS EmployeeName, 
  a.StudentID AS ManagerID, 
  a.Name AS ManagerName
FROM students AS a
JOIN students AS b
  ON a.StudentID = b.ManagerID;

-- 4. Write a query to display students and their managers’ names using a **self join**.
 -- same as above qns
SELECT 
  b.StudentID AS StudentID, 
  b.Name AS StudentName, 
  a.StudentID AS ManagerID, 
  a.Name AS ManagerName
FROM students AS a
JOIN students AS b
  ON a.StudentID = b.ManagerID;

-- 5. Write a query to calculate the total number of students per grade and display only grades with more than 2 students.
SELECT Grade, COUNT(*) AS student_count
FROM students
GROUP BY Grade
HAVING student_count > 2;

-- 6. Write a query to rank students by age using `RANK()` (Window Function in MySQL 8.0).
select name, age,
rank() over(order by age) as rnk_age
 from students;

-- 7. Write a query to assign row numbers (`ROW_NUMBER()`) to students ordered by Age.
select name, age,
ROW_NUMBER()  over(order by age) row_no
from students;

-- 8. Partition students by grade and find the oldest student in each grade.
select grade,age,
ROW_NUMBER() over(partition by grade order by age desc) as rnk
from students; -- query does give the full list of students, but we wnt only This does not filter any rows.It just adds a ranking column that shows:
-- 1 for the oldest in each grade
-- 2, 3, etc., for the rest

-- or

with RankedStudents  as(
select name,grade,age,
ROW_NUMBER() over(partition by grade order by age desc) as age_rank
from students)
select name, grade, age,age_rank from RankedStudents
where age_rank=1;

-- 9. Retrieve students grouped by Grade and show the average salary (if salary column exists).

SELECT 
  Grade, 
  AVG(Salary) AS avg_sal
FROM students
GROUP BY Grade;


-- 10. Write a query using **EXISTS** to check if any student belongs to `DeptID = 2`.

select *from students s where EXISTS (select 1 from departments d where d.DeptID = 2 and d.DeptID=s.DeptID);

-- 🧠 Why do we write SELECT 1 in an EXISTS subquery?
-- The purpose of an EXISTS subquery is not to return data — it’s just to check if at least one row exists that satisfies the condition.

-- 💡 Why 1 and not a column?
-- It doesn’t matter what you select in the subquery — you can write SELECT 1, SELECT *, or SELECT BonusAmount.
-- Only the presence of rows is checked — not the actual value.


-- 11. Write a query using **NOT EXISTS** to find departments without students.
SELECT * 
FROM departments d
WHERE NOT EXISTS (
  SELECT 1 
  FROM students s 
  WHERE s.DeptID = d.DeptID
);

-- 12. Write a query using **correlated subquery** to find students with the highest age in their department.
select * from students s where age=(select max(age) from students d where d.DeptID=s.DeptID);

-- 13. Write a query to pivot student grades (use CASE with GROUP BY).

SELECT
  name,
  COUNT(CASE WHEN Grade = 'A' THEN 1 ELSE NULL END) AS A,
  COUNT(CASE WHEN Grade = 'B' THEN 1 ELSE NULL END) AS B,
  COUNT(CASE WHEN Grade = 'C' THEN 1 ELSE NULL END) AS C
FROM students
GROUP BY name;


-- 14. Create a stored procedure to insert a new student.
describe table students;
describe students;
select*from students;

DELIMITER $$

CREATE PROCEDURE insert1(
  IN in_studentId INT,
  IN in_name VARCHAR(100),
  IN in_grade VARCHAR(10),
  IN in_salary DECIMAL(10,2)
)
BEGIN
  INSERT INTO students (StudentID, Name, Grade, Salary)
  VALUES (in_studentId, in_name, in_grade, in_salary);
END $$

DELIMITER ;

CALL insert1(12, 'John Doe', 'A', 50000);


-- 15. Create a stored procedure to delete students by department.
delimiter  $$
create PROCEDURE del1( in In_deptID INT)
begin
delete from students where DeptID=In_deptID;
END $$
delimiter  $$

call del1(2);


