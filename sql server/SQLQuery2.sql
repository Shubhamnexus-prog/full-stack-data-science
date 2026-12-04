
--creating table--

CREATE TABLE emp
 (
 empid SMALLINT ,
 ename VARCHAR(10),
 job VARCHAR(10),
 sal SMALLMONEY,
 hiredate DATE,
 dept VARCHAR(10)
 )

 --- insert the value in table--

 INSERT INTO emp VALUES(100,'sachin','clerk',4000,'2020-12-10','hr')

 SELECT *FROM emp

 --single row--
 INSERT INTO emp VALUES(101,'priya','analyst',9000,getdate(),'it')

 --multiple row--

 INSERT INTO emp VALUES(102,'arvind','manager',8000,'2018-02-20','hr') ,
 (103,'david','clerk',6000,'2019-09-05','sales')
 
 SELECT*FROM emp



 ---inserting a null value--
 --insert by user
  INSERT INTO emp VALUES(104,'vijay',NULL,NULL,'2021-05-12','it')

  --sql server bydefault insert null value
  INSERT INTO emp(empid,ename,hiredate,dept)
                 VALUES(105,'kumar','2022-03-18','sales')



SELECT * FROM emp


   


