
---day--3

select*from Employees

-- display only employeename and city

     SELECT EmployeeName,city
     FROM Employees;

---find all unique department
     
     SELECT DISTINCT Department
     FROM Employees

----FIND EMPLOYEES whose salary is  greater than 45000

     SELECT *
     FROM Employees
     WHERE Salary >45000

---find employees whose salary is between 35000 and 50000

    SELECT * 
    FROM Employees
    WHERE Salary BETWEEN 35000 AND 50000

--- FIND employee from hyderabad and delhi

    SELECT *
    FROM Employees
    WHERE City IN ('HYDERABAD' , 'DELHI')


----FIND employees who are noT from the id department

  SELECT *
  FROM Employees
  WHERE Department <> 'IT'


--- FIND the top 3 highest -paid employees

   SELECT TOP 3*
   FROM Employees
   ORDER BY Salary DESC


--- find employees whose names start with 'a'

  SELECT * 
  FROM Employees
  WHERE EmployeeName LIKE 'A%';


--Display employee in descending order of salary.

SELECT *
FROM Employees
ORDER BY Salary DESC;


--find employees whose name contain the latter 'h'

  SELECT * 
  FROM Employees
  WHERE EmployeeName LIKE '%h%';