-- Retrieve all columns from the employees table. 
SELECT *
FROM workspace.default.employees;

-- SELECT DISTINCT Statement 
SELECT DISTINCT department
FROM workspace.default.employees;

-- Retrieve all employees' first and last names, ordered by salary in  desc order
SELECT first_name,last_name,salary
FROM workspace.default.employees
ORDER BY salary DESC;

--Write a SQL query to retrieve the top 5 highest-paid employees.
SELECT *
FROM  workspace.default.employees
ORDER BY salary DESC
limit 5;


--Write a SQL query to find employees who work in the IT department. 
SELECT *
FROM  workspace.default.employees
WHERE department = 'IT';

--AND
SELECT *
FROM  workspace.default.employees
WHERE department = 'Finance'
AND salary > '58000';

--Write a SQL query to find employees who work in the HR department OR the Marketing 
SELECT *
FROM  workspace.default.employees
WHERE department = 'HR'
OR department= "Marketing";

--Write a SQL query to find employees who do not work in the IT department. 
SELECT *
FROM  workspace.default.employees
WHERE department <> 'IT';

--Write a SQL query to find employees who are in the HR, IT, or Finance departments. 
SELECT *
FROM  workspace.default.employees
WHERE department IN ('HR','Finance','IT');

--Write a SQL query to find employees who are not in the HR, IT, or Finance departments. 
SELECT *
FROM  workspace.default.employees
WHERE department NOT IN ('HR','Finance','IT');

-- Write a SQL query to find employees who are in the IT department, have a salary greater than 50,000, and are located in New York.
SELECT *
FROM  workspace.default.employees
WHERE department = 'IT'
AND salary > 50000
AND city = 'New York';

--Write a SQL query to retrieve the first and last names of employees who work in the Finance or Marketing department,
-- earn more than 52,000, and order the results by salary in descending order. 
SELECT first_name,last_name
FROM  workspace.default.employees
WHERE department = 'Finance'
OR department = 'Marketing'
AND salary > 52000
ORDER BY  salary desc;

--Write a SQL query to find all the unique cities where employees work, excluding those in the IT and HR departments. 
SELECT DISTINCT city
FROM  workspace.default.employees
WHERE department NOT IN ('IT','HR');

--Write a SQL query to retrieve employees who are NOT in the Finance department
--have a salary greater than 50,000, and order the results by hire date in ascending order
SELECT *
FROM  workspace.default.employees
WHERE department <> 'Finance'
AND salary > 50000
ORDER BY  hire_date asc;

--Write a SQL query to find the first 3 employees who work in either Chicago or Los Angeles and belong to the IT or Marketing department.
SELECT *
FROM  workspace.default.employees
WHERE city ='Los Angeles' 
OR  city = 'Chicago'
AND department = 'IT'
OR department = 'Marketing'
limit 3;

--EXERCISE2
--Write a SQL query to find the total number of employees in the company. 
SELECT COUNT(*)
FROM  workspace.default.employees;

--Write a SQL query to find the total salary paid to all employees in the IT department.
SELECT SUM(salary) AS total_salary
FROM  workspace.default.employees
WHERE department = 'IT' ;

--Write a SQL query to calculate the average salary of employees in the HR department. 
SELECT AVG(salary) AS avg_salary
FROM  workspace.default.employees
WHERE department = 'HR' ;

--Write a SQL query to find the highest and lowest salary in the company. 
SELECT MIN(salary) AS highest_salary,
MAX(salary) AS lowest_salary
FROM  workspace.default.employees;

--Write a SQL query to group employees by department and display the total salary paid in each department. 
SELECT department,SUM(salary) AS total_salary
FROM  workspace.default.employees
GROUP BY department;

--Write a SQL query to count how many employees work in each city.
SELECT city,COUNT(*) AS number_of_employees
FROM  workspace.default.employees
GROUP BY city;

--Write a SQL query to group employees by department, calculate the average salary in 
--each department, and order the results in descending order of average salary. 
SELECT department,AVG(salary) AS average_salary
FROM  workspace.default.employees
GROUP BY department
ORDER BY average_salary DESC;

--Write a SQL query to find departments where the total salary paid exceeds 100,000. --(Use GROUP BY and HAVING) 
SELECT department,SUM(salary) AS total_salary
FROM  workspace.default.employees
GROUP BY department
HAVING total_salary > 100000;

--9. Combining GROUP BY, HAVING, and ORDER BY 
--Write a SQL query to list cities where more than one employee works, ordered by the number of employees in descending order. 
SELECT city,COUNT(*) AS number_of_employees
FROM  workspace.default.employees
GROUP BY city
HAVING number_of_employees > 1
ORDER BY number_of_employees DESC;


--10. Combining Aggregate Functions Write a SQL query to find the department with the highest average salary.
SELECT department,AVG(salary) AS average_salary
FROM  workspace.default.employees
GROUP BY department
ORDER BY average_salary DESC;


--11. Combining Aggregate Functions and GROUP BY
--Write a SQL query to find,COUNT(*) AS number_of_employees
FROM  workspace.default.employees
GROUP BY city
HAVING number_of_employees > 1
ORDER BY number_of_employees DESC;












