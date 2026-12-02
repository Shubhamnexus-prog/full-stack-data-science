-- STEP 1: Delete old tables
DROP TABLE IF EXISTS dbo.Employees;
DROP TABLE IF EXISTS dbo.Departments;


-- STEP 2: Create Departments table
CREATE TABLE dbo.Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);


-- STEP 3: Create Employees table
CREATE TABLE dbo.Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    Salary INT,
    City VARCHAR(50),
    DepartmentID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES dbo.Departments(DepartmentID)
);


-- STEP 4: Insert Departments records
INSERT INTO dbo.Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Marketing');


-- STEP 5: Insert Employees records
INSERT INTO dbo.Employees
(EmployeeID, EmployeeName, Department, Salary, City, DepartmentID)
VALUES
(101, 'Rahul', 'IT', 45000, 'Hyderabad', 1),
(102, 'Amit', 'HR', 35000, 'Delhi', 2),
(103, 'Priya', 'Finance', 50000, 'Mumbai', 3),
(104, 'Neha', 'IT', 60000, 'Hyderabad', 1),
(105, 'Rohit', 'Sales', 40000, 'Pune', 4),
(106, 'Kiran', NULL, 30000, 'Chennai', NULL),
(107, 'Arjun', 'Marketing', 42000, 'Bangalore', 5),
(108, 'Sneha', 'Finance', 55000, 'Hyderabad', 3),
(109, 'Vikas', 'HR', 38000, 'Delhi', 2),
(110, 'Pooja', 'Sales', 48000, 'Mumbai', 4);


-- STEP 6: Display Employees
SELECT * FROM dbo.Employees;


-- STEP 7: Display Departments
SELECT * FROM dbo.Departments;

---inner joins---

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName,
    E.Salary
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

SELECT * FROM  Employees;

SELECT *FROM Departments;



 ----- left joins left outer joins---

SELECT
    E.EmployeeName,
    E.DepartmentID,
    D.DepartmentName
FROM Employees E
LEFT JOIN Departments D
ON E.DepartmentID = D.DepartmentID;



---- find employees who don't belong to  any matching department

  SELECT*
  FROM Employees E
  LEFT JOIN Departments D
  ON E.DepartmentID = D.DepartmentID
  WHERE D.DepartmentID IS NULL;
  

  --- RIGHT joins----

   SELECT
       E.EmployeeName,
       D.DepartmentID,
       D.DepartmentName
  FROM Employees E
  RIGHT JOIN Departments D
  ON E.DepartmentID = D.DepartmentID

  ---- FULL OUTER JOINS----

 SELECT
    E.EmployeeName,
    E.DepartmentID,
    D.DepartmentName
FROM Employees E
FULL OUTER JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

---SELF JOINS--

CREATE TABLE Staff (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID INT NULL
);

INSERT INTO Staff VALUES
(1, 'Rahul', NULL),
(2, 'Amit', 1),
(3, 'Priya', 1),
(4, 'Neha', 2);

SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM Staff E
LEFT JOIN Staff M
ON E.ManagerID = M.EmployeeID;

---CROSS JOINS

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
CROSS JOIN Departments D;
 

 -- DISPLAY EMPLOYEE NAME WITH THEIR DEPARTMENT NAME

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

--find employees working in IT

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentName ='IT';


---- FIND employees whaose salary is greater tha  40000 with department names

SELECT
    E.EmployeeName,
    E.Salary,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID
WHERE E.Salary > 40000;


--- find department that have no employees.

SELECT
    D.DepartmentID,
    D.DepartmentName
FROM Departments D
LEFT JOIN Employees E
ON D.DepartmentID = E.DepartmentID
WHERE E.EmployeeID IS NULL;


--- calculate department -wise total salary

SELECT
    D.DepartmentName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
INNER JOIN Employees E
ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;
  
 ---- find department - wise employees count including department with zero employees.
    
SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Departments D
LEFT JOIN Employees E
ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;