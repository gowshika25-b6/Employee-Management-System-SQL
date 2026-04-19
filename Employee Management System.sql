                       -- Employee Management System.
Create Database EmployeeManagementSystem;

-- Departments.
Create Table Departments (dept_id INTEGER  PRIMARY KEY,dept_name VARCHAR(50));

-- Employees.
Create Table Employees (emp_id INTEGER PRIMARY KEY,emp_name VARCHAR(50),salary INTEGER,
  dept_id INTEGER,hire_date DATE,FOREIGN KEY (dept_id)REFERENCES Departments(dept_id));

Insert into Departments Values (10, 'HR');
Insert into Departments Values (20, 'IT');
Insert into Departments Values (30, 'Finance');

Insert Into Employees Values(101,'Mani',35000,10,'19-01-14');
Insert Into Employees Values(102, 'Sam', 40000, 20, '2022-02-15');
Insert Into Employees Values (103, 'Anu', 25000, 10,'2023-06-19');
Insert Into Employees Values (104, 'John', 50000, 20,'2024-05-16');
Insert Into Employees Values (105, 'Ravi', 28000, NULL,'2025-06-18');

-- 1)Display records from EMPLOYEES.
Select * From Employees;

-- 2)Show emp_name and salary from EMPLOYEES.
select emp_name, salary From Employees;

-- 3)Find employees whose salary is greater than 30000 
select * From Employees Where salary > 30000;

-- 4)Display employees who belong to dept_id = 10 
select * From Employees Where dept_id = 10;

-- 5)Show employees hired after '2022-02-15'' 
select * From Employees Where hire_date >('2022-02-15');

-- 6.	Display employees whose name starts with 'A' 
select * From Employees Where emp_name Like'A%';

-- 7)Find employees whose salary is between 20000 and 50000 
select * From Employees Where salary Between 20000 and 50000;

-- 8)Sort all employees by salary in descending order
select * From Employees order by salary DESC; 

-- 9)Count total number of employees in EMPLOYEES 
Select COUNT(*) From Employees;

-- 10)Find the highest salary in EMPLOYEES 
Select MAX(salary) From Employees;

-- 11)Find the lowest salary in EMPLOYEES 
Select  MIN(salary) From  Employees;

-- 12)Calculate average salary of employees 
Select  AVG(salary) From Employees;

-- 13)Display dept_id and count of employees in each department 
Select dept_id, COUNT(*)From Employees group by dept_id; 

-- 14)Find total salary paid in each department 
Select  dept_id, SUM(salary) From Employees
Group by dept_id;

-- 15)Display emp_name and dept_name using JOIN 
Select Employees.emp_name,Departments .dept_name
From Employees 
Join Departments 
on Employees.dept_id = Departments.dept_id;

-- 16)Show all employees even if they don’t belong to any department (LEFT JOIN) 
Select Employees.emp_name, Departments.dept_name
From Employees 
Left join Departments
on Employees.dept_id = Departments.dept_id;

-- 17)Find the employee who has the highest salary (subquery)
Select * From Employees Where salary = (Select MAX(salary) From Employees);

-- 18)Find employees whose salary is greater than average salary 
Select * From Employees Where salary > (Select AVG(salary) From  Employees);

-- 19)Insert a new record into EMPLOYEES 
Insert Into Employees
Values (106, 'Kumar', 35000, 30, '2025-07-22');

-- 20)Update salary of employee where emp_id = 101 
Update Employees
Set salary = 45000
Where emp_id = 101;

-- 21)Delete employee where emp_id = 105
 DELETE FROM EMPLOYEES
WHERE emp_id = 105;

-- 22)Add UNIQUE constraint to emp_name 
Alter Table Employees
Add Constraint unique_emp_name Unique (emp_name);

-- 23)Rename EMPLOYEES table to EMP_DETAILS 
Alter Table Employees
Rename To Emp_Details;

-- 24)Drop column hire_date from EMPLOYEES
Alter Table Emp_Details
Drop Column  hire_date;

-- 25)Find employees whose dept_id does not exist in Departments
Select * From Emp_Details Where  dept_id Not in (Select dept_id From Departments);

