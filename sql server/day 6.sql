---day 6--

--sub query---

 -- find employees earning more than the average salary--

   SELECT*
   FROM Employees
   WHERE Salary>(
         SELECT AVG(Salary)
         FROM Employees
);

-- type of sub query--

---1. single subquery--
  --- find the employee earning the highest salary--

      SELECT* 
      FROM Employees
      WHERE Salary =(
          SELECT MAX(Salary)
          FROM Employees
     );

--MULTIPLE SUBQUERY

   --- FIND EMPLOYees working in it or hr department---
      
        SELECT*
        FROM Employees
        WHERE DepartmentID IN(
            SELECT DepartmentID
            FROM Departments
            WHERE DepartmentName IN('IT','HR')
    );


    --- CORRELATED SUBQUERY--
 -- find employees earning more than their department average salary--

SELECT
    E.EmployeeName,
    E.DepartmentID,
    E.Salary
FROM Employees E
WHERE E.Salary > (
    SELECT AVG(E2.Salary)
    FROM Employees E2
    WHERE E2.DepartmentID = E.DepartmentID
);

-- exists operators--

  -- find departments that have employees

      SELECT *
      FROM Departments D
      WHERE EXISTS(
        SELECT 1
        FROM Employees E
        WHERE E.DepartmentID = D.DepartmentID
   );

   -- FIND the department without employees
      
SELECT *
FROM Departments D
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DepartmentID = D.DepartmentID
);


--any---

SELECT *
FROM Employees
WHERE Salary > ANY (
    SELECT E.Salary
    FROM Employees E
    INNER JOIN Departments D
        ON E.DepartmentID = D.DepartmentID
    WHERE D.DepartmentName = 'HR'
);
  


  --- find the second -highest salary--

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

--- find employees earning more than rahul--

SELECT *
FROM Employees
WHERE Salary > (
    SELECT Salary
    FROM Employees
    WHERE EmployeeName = 'Rahul'
);

-- find employees working in department havind more than one employee

  SELECT *
  FROM Employees
  WHERE DepartmentID IN(
     SELECT DepartmentID
     FROM Employees
     WHERE DepartmentID IS NOT NULL
     GROUP BY DepartmentID
     HAVING COUNT(*)>1
 );

 --FIND employees earning the maximum salary in their department.

SELECT E.EmployeeName, E.DepartmentID, E.Salary
FROM Employees E
WHERE E.Salary = (
    SELECT MAX(E2.Salary)
    FROM Employees E2
    WHERE E2.DepartmentID = E.DepartmentID
);

--- find department with at least one employee earning more than 50000

SELECT *
FROM Departments D
WHERE EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DepartmentID = D.DepartmentID
      AND E.Salary > 50000
);

-- 1 find employees earning more than the company  average salary

SELECT*
FROM Employees
WHERE Salary>(
   SELECT AVG(Salary)
   FROM Employees
);

--2.find employees earning less than the company's average salary--

SELECT *
FROM Employees
WHERE Salary < (
    SELECT AVG(Salary)
    FROM Employees
);

--3. find employees earning more than amit--

SELECT *
FROM Employees
WHERE Salary > (
    SELECT Salary
    FROM Employees
    WHERE EmployeeName = 'Amit'
);
  

---4. find employees working in it and hr department using in

SELECT *
FROM Employees
WHERE DepartmentID IN (
    SELECT DepartmentID
    FROM Departments
    WHERE DepartmentName IN ('IT', 'HR')
);