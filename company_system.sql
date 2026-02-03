CREATE TABLE employees (  
   id INT PRIMARY KEY,
   name VARCHAR(50),     
   department_id INT,     
   salary DECIMAL(10,2) 
 ); 
CREATE TABLE departments (     
    id INT PRIMARY KEY,     
    name VARCHAR(50),     
    location VARCHAR(50) 
); 
CREATE TABLE projects (
     id INT PRIMARY KEY,     
     name VARCHAR(100),     
     department_id INT,     
     budget DECIMAL(10,2) 
);

INSERT INTO departments VALUES (1, 'Sales', 'New York'), (2, 'IT', 'Chicago'), (3, 'HR', 'Boston'), (4, 'Marketing', 'Seattle');  
INSERT INTO employees VALUES (101, 'John Smith', 1, 60000), (102, 'Sarah Johnson', 2, 75000), (103, 'Mike Davis', 2, 70000), (104, 'Lisa Brown', 1, 55000), (105, 'Tom Wilson', 3, 65000), (106, 'Emma Taylor', NULL, 50000); 
INSERT INTO projects VALUES (201, 'Website Redesign', 2, 100000), (202, 'Sales Campaign', 1, 50000), (203, 'HR System', 3, 75000), (204, 'Mobile App', NULL, 120000);


## Q1
SELECT employees.name, departments.name 
FROM employees INNER JOIN departments ON employees.department_id = departments.id;
## Q2
SELECT employees.name, departments.location 
FROM employees INNER JOIN departments ON employees.department_id = departments.id;
## Q3
SELECT projects.name, departments.name 
FROM projects INNER JOIN departments ON projects.department_id = departments.id;
## Q4
SELECT employees.name , departments.name 
FROM employees INNER JOIN departments ON employees.department_id = department_id 
WHERE departments.name = 'Sales';
## Q5
SELECT employees.name , departments.name , employees.salary
FROM employees INNER JOIN departments ON employees.department_id = departments.id
WHERE employees.salary > 60000 ;
## Q6
SELECT e.name , d.name , e.salary
FROM employees e INNER JOIN departments d ON e.department_id = d.id
WHERE e.salary > 60000 ;
## Q7
SELECT p.name , p.budget , d.location
FROM projects p INNER JOIN departments d ON p.department_id = d.id
## Q8
SELECT * FROM employees e LEFT JOIN departments d ON e.department_id = d.id
## Q9
SELECT * FROM departments d LEFT JOIN projects p ON p.department_id = d.id
## Q10
SELECT * FROM employees e LEFT JOIN departments d ON e.department_id = d.id
## Q11
SELECT d.name , COUNT(e.id) AS number_of_employees  FROM  departments d
LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name
## Q12
SELECT e.name , d.name 
FROM employees e INNER JOIN departments d ON e.department_id = d.id 
## Q13
SELECT e.name , d.name 
FROM employees e LEFT JOIN departments d ON e.department_id = d.id 
## Q14(Why is there a difference? Which employee appears only in the LEFT JOIN result?)
## (because the inner join only take the common values but the left join 
replay with all values of employees and what is the value in common in 
department column and if there is no value it will return null,Emma Taylor)

## Q15
SELECT name, salary FROM employees e WHERE salary > (SELECT AVG(salary) FROM employees);
## Q16
SELECT name, salary FROM employees e WHERE salary < (SELECT AVG(salary) FROM employees);
## Q17
SELECT name, salary FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

## Q18
SELECT p.name , p.budget FROM projects p WHERE budget > (SELECT AVG(budget)FROM projects)

## Q19
SELECT name FROM employees WHERE 
department_id IN (SELECT id FROM departments WHERE location = 'Chicago');
## Q20
SELECT name FROM employees WHERE 
department_id IN (SELECT department_id FROM projects);
## Q21
SELECT name FROM projects WHERE 
department_id IN (SELECT id FROM departments WHERE location = 'Boston');
## Q22
SELECT name FROM departments WHERE 
id NOT IN (SELECT department_id FROM projects  WHERE department_id IS NOT NULL);
## Q23
SELECT e.name , e.salary , d.name FROM employees e 
LEFT JOIN departments d ON e.department_id = d.id;
## Q24
SELECT e.name, d.location
FROM employees e INNER JOIN departments d
ON e.department_id = d.id WHERE e.salary > 65000;
## Q25
SELECT p.name, d.name
FROM projects p INNER JOIN departments d
ON p.department_id = d.id WHERE p.budget > 80000;
## Q26
SELECT e.name , e.salary FROM employees e 
WHERE salary > (SELECT AVG(salary)FROM employees e2 INNER JOIN departments d
 ON e2.department_id = d.id WHERE d.name = 'IT')
 ## Q27
 SELECT d.name , e.salary FROM employees e 
 INNER JOIN departments d ON e.department_id = d.id WHERE e.salary >= 70000
 ## Q28
 SELECT e.name , d.name , d.location FROM employees e
 LEFT JOIN departments d ON e.department_id = d.id 
 GROUP BY d.location , d.name , e.name
 ## Q29
 SELECT d.name , count(e.id) AS number_of_employees,
 SUM(e.salary) AS total_salary_paid FROM employees e INNER JOIN 
 departments d ON e.department_id = d.id 
 GROUP BY d.name 
 ## Q30
 SELECT d.name ,  AVG(e.salary) AS average_salary FROM employees e INNER JOIN departments d
 ON e.department_id = d.id
 GROUP BY d.name
 ORDER BY average_salary DESC
 LIMIT 1;
 ## Q31
 SELECT p.name , d.name , count(e.id) AS number_of_employees FROM projects p, employees e
 INNER JOIN departments d ON p.department_id = e.department_id = d.id
 WHERE number_of_employees >= 1
 GROUP BY p.name , d.name
 ## Q32
 SELECT e.name FROM employees e WHERE 
 e.department_id = ( SELECT department_id FROM employees WHERE name = 'John Smith' )
 ## Q33
 SELECT d.name AS department_name, e.name AS employee_name, e.salary FROM employees e
 INNER JOIN departments d ON e.department_id = d.id
 WHERE e.salary = (SELECT MAX(e2.salary) FROM employees e2 WHERE e2.department_id = e.department_id)
ORDER BY e.name 
 ## Q34
 SELECT e.name , e.salary , d.location FROM employees e 
 INNER JOIN departments d ON e.department_id = d.id 
 WHERE salary > (SELECT AVG(e2.salary) FROM employees e2 INNER JOIN departments d2
 ON e2.department_id = d2.id WHERE d2.location = 'Chicago')
 ## Q35
SELECT d.name , AVG(p.budget) AS average_budget, COUNT(p.id) AS projects_number FROM departments d
LEFT JOIN projects p ON p.department_id = d.id
GROUP BY d.name

