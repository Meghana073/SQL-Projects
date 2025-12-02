HR Management System 
Tools used : SQL, MYSQL workbench

The project contains three tables only: 
1. departments -- Stores department information
2. employees stores employee data with salary and hire details 
3. salary_history Records old and new salaries whenever salary is updated

The system allows salary updates and automatically logs changes to the salary_history table using a trigger. 
A stored procedure increases employee salary by a given percentage, and a function calculates annual salary. 
A view summarizes employee count and salary totals per department. 

Project Guidelines:  
1. Create the database with three tables 
2. Insert sample data for at least 20 employees 
3. Create a stored procedure to update salary 
4. Create a trigger to log changes 
5. Create a function to calculate annual salary 
6. Create a view that shows department-wise salary summary 
7. Write SQL queries to analyze the data
   
Project Tasks: 
1. Display all employee details. 
2. Show employees who belong to the IT department. 
3. List employees who have salary greater than ₹50,000. 
4. Display employees hired after January 1, 2022. 
5. Show the total number of employees in each department.
   
---------------------------------------------------------------------------------------------------------------------

6. Display employee names along with their department names. 
7. Find the highest salary in each department. 
8. Show the department that has the maximum total salary. 
9. Display employees in descending order of salary. 
10. Count how many employees are in the Finance department.
    
---------------------------------------------------------------------------------------------------------------------

11. Display data from the department salary summary view. 
12. Use the annual_salary function to show annual income for all employees. 
13. Find employees whose annual salary is greater than ₹700,000.
14. Use the stored procedure to increase salary of an employee by 10%.
15. Update salary of employee 101 manually and check salary_history to confirm trigger execution. 
---------------------------------------------------------------------------------------------------------------------

16. Show all records from salary_history in descending order by update date.
17. Find employees earning more than the average salary. 
18. Display the details of employees whose salary equals the maximum salary in the company. 
19. Display all employees whose name starts with letter ‘N’. 
20. Show employees who work in a department that has more than 2 employees.
