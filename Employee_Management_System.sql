/*=========================================================
 Project Name : Employee Management System
 Database     : Employee_Management
 Tool         : MySQL Workbench
==========================================================*/

-- ===========================================
--  DATABASE NAME : employee_management
-- ===========================================
use employee_management;
desc employee;
desc department;
desc salary;
desc attendance;

-- ===========================================
-- VIEW ALL TABLES
-- ===========================================

SHOW TABLES;

-- ===========================================
-- DISPLAY ALL EMPLOYEES
-- ===========================================

SELECT * FROM Employee;

-- ===========================================
-- DISPLAY ALL DEPARTMENTS
-- ===========================================

SELECT * FROM Department;

-- ===========================================
-- DISPLAY ALL SALARY DETAILS
-- ===========================================

SELECT * FROM Salary;

-- ===========================================
-- DISPLAY ALL ATTENDANCE DETAILS
-- ===========================================

SELECT * FROM Attendance;


-- ===========================================
-- 1_EMPLOYEE WITH DEPARTMENT
-- ===========================================

SELECT
e.Emp_ID,
e.Emp_Name,
d.Dept_Name,
d.Location
FROM employee e
JOIN department d
ON e.Dept_ID=d.Dept_ID;

-- ===========================================
-- 2_EMPLOYEE WITH SALARY
-- ===========================================

SELECT
e.Emp_Name,
d.Dept_Name,
s.Basic_Salary,
s.Bonus,
(s.Basic_Salary+s.Bonus) AS Total_Salary
FROM Employee e
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
JOIN Department d
ON e.Dept_ID=d.Dept_ID;

-- ===========================================
-- 3_HIGHEST SALARY EMPLOYEE
-- ===========================================

SELECT
e.Emp_Name,
s.Basic_Salary
FROM Employee e
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
ORDER BY s.Basic_Salary DESC
LIMIT 1;

-- ===========================================
-- 4_TOP 3 HIGHEST PAID EMPLOYEES
-- ===========================================

SELECT
e.Emp_Name,
s.Basic_Salary
FROM Employee e
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
ORDER BY s.Basic_Salary DESC
LIMIT 3;

-- ===========================================
-- LOWEST SALARY EMPLOYEE
-- ===========================================

SELECT
e.Emp_Name,
s.Basic_Salary
FROM Employee e
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
ORDER BY s.Basic_Salary
LIMIT 1;

-- ===========================================
-- AVERAGE SALARY
-- ===========================================

SELECT
AVG(Basic_Salary) AS Average_Salary
FROM Salary;

-- ===========================================
-- DEPARTMENT WISE AVERAGE SALARY
-- ===========================================

SELECT
d.Dept_Name,
AVG(s.Basic_Salary) AS Average_Salary
FROM Employee e
JOIN Department d
ON e.Dept_ID=d.Dept_ID
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
GROUP BY d.Dept_Name;

-- ===========================================
-- DEPARTMENT WISE EMPLOYEE COUNT
-- ===========================================

SELECT
d.Dept_Name,
COUNT(e.Emp_ID) AS Total_Employees
FROM Department d
JOIN Employee e
ON d.Dept_ID=e.Dept_ID
GROUP BY d.Dept_Name;

-- ===========================================
-- FEMALE EMPLOYEE COUNT
-- ===========================================

SELECT
COUNT(*) AS Female_Employees
FROM Employee
WHERE Gender='Female';

-- ===========================================
-- MALE EMPLOYEE COUNT
-- ===========================================

SELECT
COUNT(*) AS Male_Employees
FROM Employee
WHERE Gender='Male';

-- ===========================================
-- EMPLOYEES ABOVE AVERAGE SALARY
-- ===========================================

SELECT
e.Emp_Name,
s.Basic_Salary
FROM Employee e
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
WHERE s.Basic_Salary >
(
SELECT AVG(Basic_Salary)
FROM Salary
);

-- ===========================================
-- EMPLOYEE ATTENDANCE REPORT
-- ===========================================

SELECT
e.Emp_Name,
a.Month,
a.Present_Days,
a.Leave_Days
FROM Employee e
JOIN Attendance a
ON e.Emp_ID=a.Emp_ID;

-- ===========================================
-- EXPERIENCE OF EMPLOYEES
-- ===========================================

SELECT
Emp_Name,
Hire_Date,
TIMESTAMPDIFF(YEAR,Hire_Date,CURDATE()) AS Experience_Years
FROM Employee;

-- ===========================================
-- EMPLOYEE HIRED AFTER 2020
-- ===========================================

SELECT *
FROM Employee
WHERE Hire_Date>'2020-12-31';

-- ===========================================
-- TOTAL MONTHLY PAYROLL
-- ===========================================

SELECT
SUM(Basic_Salary+Bonus) AS Total_Payroll
FROM Salary;

-- ===========================================
-- TOTAL BONUS PAID
-- ===========================================

SELECT
SUM(Bonus) AS Total_Bonus
FROM Salary;

-- ===========================================
-- DEPARTMENT WISE TOTAL SALARY
-- ===========================================

SELECT
d.Dept_Name,
SUM(s.Basic_Salary) AS Total_Salary
FROM Employee e
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
JOIN Department d
ON e.Dept_ID=d.Dept_ID
GROUP BY d.Dept_Name;

-- ===========================================
-- EMPLOYEE DETAILS WITH ATTENDANCE & SALARY
-- ===========================================

SELECT
e.Emp_Name,
d.Dept_Name,
s.Basic_Salary,
a.Present_Days,
a.Leave_Days
FROM Employee e
JOIN Department d
ON e.Dept_ID=d.Dept_ID
JOIN Salary s
ON e.Emp_ID=s.Emp_ID
JOIN Attendance a
ON e.Emp_ID=a.Emp_ID;

-- ===========================================
-- END OF PROJECT
-- ===========================================


