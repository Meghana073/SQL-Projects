-- create a stored procedure to update salary --
DELIMITER $$
CREATE PROCEDURE update_salary(
          in e_emp_id int,
          in e_new_salary int)
BEGIN
UPDATE employees set salary = e_new_salary 
WHERE emp_id = e_emp_id;
END $$
DELIMITER ;

-- create a trigger to log changes --
DELIMITER $$
CREATE TRIGGER salary_log
AFTER UPDATE ON employees
for each row
BEGIN
INSERT INTO salary_history(emp_id,old_salary,new_salary)
VALUES(OLD.emp_id,OLD.salary,NEW.salary);
END $$
DELIMITER ;

-- create a function to calculate annual salary
DELIMITER $$
CREATE FUNCTION annual_salary(f_emp_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE yearly INT; 
    SELECT salary * 12 
    INTO yearly
    FROM employees
    WHERE emp_id = f_emp_id;
    RETURN yearly;
END $$
DELIMITER ;

-- create a view that shows department-wise salary summary --
CREATE VIEW dept_wise_salary AS
SELECT d.dept_name,SUM(e.salary) as salary_summary FROM departments d
JOIN employees e 
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY salary_summary;

-- 1. Dispaly all employee details;
SELECT * FROM employees;

-- 2. show employees who belong to the IT Department --
SELECT e.first_name,e.last_name,d.dept_name FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

-- 3. List employees who have salary greater than 50000 --
SELECT * FROM employees
WHERE salary > 50000;

-- 4. Display employees hired date after January 1, 2022 --
SELECT *
FROM employees
WHERE hire_date > '2022-01-01';

-- 5. show the total number of employees in each department --
SELECT d.dept_name,COUNT(*) AS employees_in_each_dept FROM departments d
JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY employees_in_each_dept DESC;

-- 6.Display employee names along with their department names --
SELECT e.first_name,e.last_name,d.dept_name FROM employees e
Join departments d 
ON e.dept_id = d.dept_id;

-- 7. Find the highest salary in each department --
SELECT d.dept_name,MAX(e.salary) highest_salary FROM employees e
Join departments d 
ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY highest_salary DESC;

SELECT * FROM dept_wise_salary; -- view( dept wise total salary summary as dept_wise_salary) -- 

-- 8.show the department that has the maximum total salary --
SELECT dept_name,salary_summary From dept_wise_salary
HAVING salary_summary = (SELECT MAX(d2.salary_summary) FROM dept_wise_salary d2);


-- 9.Dispaly employees in descending order of salary --
SELECT * FROM employees
ORDER BY salary DESC;

-- 10. Count how many employees are in the Finance department --
SELECT COUNT(*) AS employees_in_finance_dept FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'Finance'
GROUP BY d.dept_name;

-- 11. Dispaly data from department salary summary view --
SELECT * FROM dept_wise_salary;

-- 12. Use the annual_salary function to show annual income for all employees
SELECT first_name,last_name,annual_salary(emp_id) FROM employees;

-- 13. Find employees whose annual salary is greater than ₹700,000. --
SELECT first_name,last_name,(SELECT salary * 12) AS annual_salary
FROM employees
HAVING annual_salary > 700000;

-- 14. Use the stored procedure to increase salary of an employee by 10%.
--  (9,'William','Moore',4,50000,'2021-10-30'), --
DELIMITER $$
CREATE PROCEDURE salary_increment(
           IN i_emp_id INT,
           IN i_salary INT,
           IN increment_value DECIMAL(5,2))
BEGIN
UPDATE employees SET salary = i_salary + i_salary * increment_value
WHERE emp_id = i_emp_id;
END $$
DELIMITER ;

CALL salary_increment(9,50000,0.1);
SELECT * FROM salary_history;


-- 15. Update salary of employee 101 manually and check salary_history to confirm trigger execution. --
-- (1,'John','Smith',3,72000,'2021-04-10'), 
UPDATE employees set salary = 75000 
WHERE emp_id = 1;

SELECT * FROM salary_history;

-- 16. Show all records from salary_history in descending order by update date.
SELECT * FROM salary_history 
ORDER BY updated_at DESC;
use hr_project;

-- 17. Find employees earning more than the average salary.
SELECT first_name,last_name,salary FROM employees 
WHERE salary > (SELECT avg(e2.salary) FROM employees e2);

-- 18. Display the details of employees whose salary equals the maximum salary in the company.
SELECT * FROM employees
WHERE salary = (SELECT MAX(e.salary) FROM employees e);


-- 19. Display all employees whose name starts with letter ‘N’.
SELECT * FROM employees
WHERE first_name LIKE 'N%' ;


-- 20. Show employees who work in a department that has more than 2 employees.
SELECT e.first_name, e.last_name, d.dept_name FROM employees e
JOIN departments d 
ON e.dept_id = d.dept_id
WHERE e.dept_id IN ( SELECT dept_id FROM employees
	                   GROUP BY dept_id
					           HAVING COUNT(*) > 2);

