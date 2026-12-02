
---- calculate total company salary expense--

 SELECT*FROM Employees;

 SELECT SUM(Salary)AS TotalCompanySalary
 FROM Employees


 ------find the department with the highest total salary

    SELECT TOP 1
        Department,
        SUM(Salary) AS TotalSalary
    FROM Employees
    GROUP BY Department
    ORDER BY SUM(Salary)DESC;


---- FIND department having more than 5 employees.

SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 5;


--- find the highest salary in each city

   SELECT City ,MAX(Salary) AS HighestSalary
   FROM Employees
   GROUP BY City;


   SELECT * FROM Employees


---find the total number of employees

  SELECT COUNT(*) AS TotalEmployees
  FROM Employees

--- find the total salary of all employees.

  SELECT SUM(Salary) AS TotalSalary
  FROM Employees

--- find the average salary of employees.

  SELECT AVG(Salary)  AS AverageSalary
  FROM Employees

--- find the highest and lowest salary.

   SELECT 
       MAX(Salary) AS HighestSalary,
       MIN(Salary) AS LowestSalary
   FROM Employees;


---FIND the total salary department-wise

 SELECT
    Department,
    SUM(Salary) AS TotalSalary
 FROM Employees
 GROUP BY Department

 --find the average salary department-wise

   SELECT
       Department,
       AVG(Salary) AS AverageSalary
   FROM Employees
   GROUP BY Department

---- find the number of employees in each department

  SELECT 
      Department,
      COUNT(*) AS TotalEmployees
  FROM Employees
  GROUP BY Department
  
  ---find employees whose salary is null

SELECT *
FROM Employees
WHERE Salary IS NULL;