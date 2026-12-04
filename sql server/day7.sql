
-- window funcation--

 SELECT
    EmployeeName,
    DepartmentID,
    Salary,
    AVG(Salary) OVER() AS CompanyAverageSalary
FROM Employees; 



-- over() clause--

 SELECT
     EmployeeName,
     Salary,
     SUM(Salary)OVER() AS TotalCompanySalary
FROM Employees


--- partition by---

 SELECT
     EmployeeName,
     DepartmentID,
     Salary,
     AVG(Salary) OVER(
           PARTITION BY DepartmentID
     )AS DepartmentAverage
FROM Employees;


--- ROW number---

SELECT
    EmployeeName,
    Salary,
    ROW_NUMBER()OVER(
       ORDER BY Salary DESC
   )AS RowNum
FROM Employees;

---rank()--
  
   SELECT 
      EmployeeName ,
      Salary,
      RANK() OVER(
          ORDER BY Salary DESC
     ) AS SalaryRank
   FROM Employees

   --dense rank---

    SELECT 
       EmployeeName,
       Salary,
       DENSE_RANK() OVER(
          ORDER BY Salary DESC
    )AS  SalaryRank
    FROM Employees

   
   ----Display employee names, salaries and ROW_NUMBER ordered by salary descending.


     SELECT 
        EmployeeName,
        Salary,
        ROW_NUMBER() OVER(
           ORDER BY Salary DESC
   ) AS RowNum
FROM Employees

 ---Display employee names, salaries and RANK ordered by salary descending.
 
 SELECT
    EmployeeName,
    Salary,
    RANK() OVER (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;


---Display employee names, salaries and DENSE_RANK ordered by salary descending.

 SELECT
    EmployeeName,
    Salary,
    DENSE_RANK() OVER (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;

---Find the second-highest distinct salary using DENSE_RANK().

  WITH SalaryRanking AS (
    SELECT
        EmployeeName,
        Salary,
        DENSE_RANK() OVER (
            ORDER BY Salary DESC
        ) AS SalaryRank
    FROM Employees
)
SELECT *
FROM SalaryRanking
WHERE SalaryRank = 2;

----Find the highest-paid employee in each department.
  WITH EmployeeRanking AS (
    SELECT
        EmployeeID,
        EmployeeName,
        DepartmentID,
        Salary,
        DENSE_RANK() OVER (
            PARTITION BY DepartmentID
            ORDER BY Salary DESC
        ) AS SalaryRank
    FROM Employees
)
SELECT *
FROM EmployeeRanking
WHERE SalaryRank = 1;

 ---Find the top 2 employees in each department using ROW_NUMBER().

 WITH EmployeeRanking AS (
    SELECT
        EmployeeID,
        EmployeeName,
        DepartmentID,
        Salary,
        ROW_NUMBER() OVER (
            PARTITION BY DepartmentID
            ORDER BY Salary DESC
        ) AS RowNum
    FROM Employees
)
SELECT *
FROM EmployeeRanking
WHERE RowNum <= 2;

--Calculate department-wise average salary using PARTITION BY.

SELECT
    EmployeeName,
    DepartmentID,
    Salary,
    AVG(Salary) OVER (
        PARTITION BY DepartmentID
    ) AS DepartmentAverage
FROM Employees;