SELECT VERSION(), CURRENT_USER();

CREATE DATABASE IF NOT EXISTS EmployeeDB;
SHOW DATABASES;
USE EmployeeDB;
SELECT DATABASE();

CREATE TABLE Department (
 dept_id INT PRIMARY KEY,
 dept_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=

CREATE TABLE Employee (
 eid INT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(100) NOT NULL,
 age INT NOT NULL CHECK (age BETWEEN 18 AND 65),
 salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
 designation VARCHAR(50) NOT NULL,
 dept_id INT,
 manager_id INT,
 joining_date DATE NOT NULL,
 email VARCHAR(100) UNIQUE,
 FOREIGN KEY (dept_id) REFERENCES Department(dept_id),
 FOREIGN KEY (manager_id) REFERENCES Employee(eid)
) ENGINE=InnoDB;

DESC Employee;

SHOW CREATE TABLE Employee;

INSERT INTO Department VALUES
(10,'Engineering'), (20,'Quality Assurance'),
(30,'Operations'), (40,'Finance');

INSERT INTO Employee
(eid,name,age,salary,designation,dept_id,manager_id,
 joining_date,email)
VALUES
(1,'Kiran',30,60000,'Manager',10,NULL,
 '2021-01-10','kiran@example.com'),
(2,'Arjun',35,75000,'Manager',30,NULL,
 '2020-03-15','arjun@example.com');

INSERT INTO Employee
(eid,name,age,salary,designation,dept_id,manager_id,
 joining_date,email)
VALUES
(3,'Rahul',25,35000,'Developer',10,1,
 '2023-06-01','rahul@example.com'),
(4,'Priya',28,45000,'Tester',20,1,
 '2022-08-12','priya@example.com'),
(5,'Sneha',24,30000,'Developer',10,1,
 '2024-01-08',NULL),
(6,'Meera',29,50000,'Analyst',NULL,2,
 '2022-11-05','meera@example.com');

START TRANSACTION; 
INSERT INTO Employee
(name,age,salary,designation,dept_id,joining_date)
VALUES ('Anita',26,38000,'Tester',20,'2025-01-10');
SELECT LAST_INSERT_ID() AS new_id;
ROLLBACK;

START TRANSACTION;
INSERT INTO Employee
(name,age,salary,designation,joining_date)
VALUES
('Varun',25,32000,'Developer','2025-02-01'),
('Neha',27,42000,'Tester','2025-02-02');
SELECT ROW_COUNT() AS inserted_rows;
ROLLBACK;

CREATE TEMPORARY TABLE ManagerNames (name VARCHAR(100));
INSERT INTO ManagerNames (name)
SELECT name FROM Employee WHERE designation='Manager';
SELECT * FROM ManagerNames;
DROP TEMPORARY TABLE ManagerNames;

SELECT * FROM Employee ORDER BY eid;


SELECT eid, name, designation
FROM Employee
WHERE designation = 'Manager';

SELECT * FROM Employee;

DROP TEMPORARY TABLE IF EXISTS ManagerNames;

SELECT * FROM Employee ORDER BY eid;

SELECT name, salary FROM Employee ORDER BY eid;

SELECT * FROM Employee WHERE eid = 3;

SELECT * FROM Employee WHERE name = 'Priya';

SELECT name AS employee_name,
 salary * 12 AS annual_salary
FROM Employee WHERE eid = 3;

SELECT name FROM Employee WHERE salary >= 45000;

SELECT name FROM Employee
WHERE age > 25 AND salary > 40000;

SELECT name FROM Employee
WHERE (designation='Manager' OR designation='Developer')
 AND salary >= 35000;

SELECT name FROM Employee WHERE NOT designation='Manager';

SELECT name, salary FROM Employee
WHERE salary BETWEEN 30000 AND 50000;

SELECT name, designation FROM Employee
WHERE designation IN ('Manager','Tester');

SELECT name FROM Employee WHERE name LIKE 'S%';

SELECT name FROM Employee WHERE name LIKE '_a%';

SELECT name, COALESCE(email, 'Not provided') AS contact
FROM Employee WHERE eid = 5;

SELECT UPPER(name), CHAR_LENGTH(name),
 CONCAT(name, ' - ', designation) AS label
FROM Employee WHERE eid = 3;

SELECT ROUND(salary * 1.075, 2) AS proposed_salary,
 YEAR(joining_date) AS joined_year
FROM Employee WHERE eid = 3;

SELECT CURRENT_DATE();

SELECT name, salary FROM Employee
ORDER BY salary DESC;


SELECT name, designation, salary FROM Employee
ORDER BY designation ASC, salary DESC, eid ASC;

SELECT name, salary FROM Employee
ORDER BY salary DESC, eid ASC LIMIT 3;

SELECT eid, name FROM Employee
ORDER BY eid LIMIT 2 OFFSET 2;

SELECT DISTINCT designation FROM Employee
ORDER BY designation;


START TRANSACTION;
SELECT eid,name,salary FROM Employee WHERE eid=3;
UPDATE Employee SET salary=50000 WHERE eid=3;
SELECT eid,name,salary FROM Employee WHERE eid=3;
ROLLBACK;

START TRANSACTION;
UPDATE Employee
SET age=29, salary=55000, designation='Senior Tester'
WHERE eid=4;
SELECT * FROM Employee WHERE eid=4;
ROLLBACK;

START TRANSACTION;
UPDATE Employee SET salary=salary+5000
WHERE designation='Developer';
SELECT name,salary FROM Employee
WHERE designation='Developer';
ROLLBACK;

START TRANSACTION;
UPDATE Employee SET salary=salary+5000
WHERE designation='Developer';
SELECT name,salary FROM Employee
WHERE designation='Developer';
ROLLBACK;


START TRANSACTION;
SELECT * FROM Employee WHERE eid=5;
DELETE FROM Employee WHERE eid=5;
SELECT COUNT(*) FROM Employee;
ROLLBACK;

START TRANSACTION;
SELECT eid,name FROM Employee WHERE salary < 40000;
DELETE FROM Employee WHERE eid IN (3,5);
SELECT COUNT(*) FROM Employee;
ROLLBACK;


CREATE TABLE Employee_DeleteLab (eid INT PRIMARY KEY);
INSERT INTO Employee_DeleteLab SELECT eid FROM Employee;
START TRANSACTION;
DELETE FROM Employee_DeleteLab WHERE eid IN (1,2,3,4,5,6);
SELECT COUNT(*) FROM Employee_DeleteLab;
ROLLBACK;
DROP TABLE Employee_DeleteLab;

CREATE TABLE Employee_Lab (eid INT PRIMARY KEY,
 name VARCHAR(50) NOT NULL);
ALTER TABLE Employee_Lab ADD email VARCHAR(100);
ALTER TABLE Employee_Lab MODIFY name VARCHAR(150)
 NOT NULL;
DESC Employee_Lab;

ALTER TABLE Employee_Lab RENAME COLUMN name TO emp_name;
ALTER TABLE Employee_Lab DROP COLUMN email;
RENAME TABLE Employee_Lab TO EmployeeDetails_Lab;


TRUNCATE TABLE EmployeeDetails_Lab;
DROP TABLE EmployeeDetails_Lab;

SELECT COUNT(*) AS total, COUNT(email) AS email_count,
 SUM(salary) AS total_salary, AVG(salary) AS avg_salary,
 MIN(salary) AS min_salary, MAX(salary) AS max_salary
FROM Employee;

SELECT designation, COUNT(*) AS total,
 SUM(salary) AS salary_total
FROM Employee GROUP BY designation
ORDER BY designation;

SELECT designation, COUNT(*) AS total
FROM Employee WHERE salary >= 30000
GROUP BY designation HAVING COUNT(*) > 1;

SHOW CREATE TABLE Employee;

SELECT eid,name FROM Employee WHERE dept_id IS NULL;

SELECT e.name, d.dept_name
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id
ORDER BY e.eid;


SELECT e.name, d.dept_name
FROM Employee e
LEFT JOIN Department d ON e.dept_id = d.dept_id
ORDER BY e.eid;


SELECT e.name, d.dept_name
FROM Employee e RIGHT JOIN Department d
ON e.dept_id = d.dept_id
ORDER BY d.dept_id,e.eid;

SELECT e.name AS employee, m.name AS manager
FROM Employee e LEFT JOIN Employee m
ON e.manager_id = m.eid ORDER BY e.eid;

SELECT COUNT(*) AS combinations
FROM Employee CROSS JOIN Department;

SELECT e.name,d.dept_name FROM Employee e
LEFT JOIN Department d ON e.dept_id=d.dept_id
UNION ALL
SELECT e.name,d.dept_name FROM Employee e
RIGHT JOIN Department d ON e.dept_id=d.dept_id
WHERE e.eid IS NULL;

SELECT name,salary FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

SELECT MAX(salary) AS second_highest FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);

SELECT name FROM Employee WHERE dept_id IN
(SELECT dept_id FROM Department
 WHERE dept_name IN ('Engineering','Operations'));

 SELECT dept_name FROM Department d
WHERE EXISTS (SELECT 1 FROM Employee e
 WHERE e.dept_id=d.dept_id);

 SELECT dept_name FROM Department d
WHERE NOT EXISTS (SELECT 1 FROM Employee e
 WHERE e.dept_id=d.dept_id);

 SELECT eid,name FROM Employee WHERE designation='Manager'
UNION
SELECT eid,name FROM Employee WHERE salary >= 60000;


SELECT eid,name FROM Employee WHERE designation='Manager'
UNION ALL
SELECT eid,name FROM Employee WHERE salary >= 60000;

SELECT name, salary,
 CASE WHEN salary >= 60000 THEN 'High'
 WHEN salary >= 40000 THEN 'Medium'
 ELSE 'Entry' END AS salary_band
FROM Employee ORDER BY eid;


START TRANSACTION;
UPDATE Employee SET salary=salary+1000 WHERE eid=3;
ROLLBACK;
SELECT salary FROM Employee WHERE eid=3;

START TRANSACTION;
UPDATE Employee SET salary=36000 WHERE eid=3;
SAVEPOINT first_change;
UPDATE Employee SET salary=46000 WHERE eid=4;
ROLLBACK TO SAVEPOINT first_change;
SELECT eid,salary FROM Employee WHERE eid IN (3,4);
ROLLBACK;


CREATE TABLE CommitLab (eid INT PRIMARY KEY,
 salary DECIMAL(10,2));
INSERT INTO CommitLab SELECT eid,salary FROM Employee;
START TRANSACTION;
UPDATE CommitLab SET salary=salary+1000 WHERE eid=3;
COMMIT;
DROP TABLE CommitLab;


SHOW INDEX FROM Employee;

CREATE INDEX idx_employee_salary ON Employee(salary);
EXPLAIN SELECT name,salary FROM Employee
WHERE salary >= 50000;


CREATE INDEX idx_employee_role_salary
ON Employee(designation,salary);
EXPLAIN SELECT name FROM Employee
WHERE designation='Developer' AND salary>30000;

DROP INDEX idx_employee_salary ON Employee;
DROP INDEX idx_employee_role_salary ON Employee;

CREATE OR REPLACE VIEW EmployeeSummary AS
SELECT e.eid,e.name,e.salary,d.dept_name
FROM Employee e LEFT JOIN Department d
ON e.dept_id=d.dept_id;
SELECT * FROM EmployeeSummary ORDER BY eid;

SELECT name,salary FROM EmployeeSummary
WHERE salary>=60000;

WITH HighSalary AS (
 SELECT name,salary FROM Employee WHERE salary>=50000
)
SELECT * FROM HighSalary ORDER BY salary DESC;

DROP VIEW EmployeeSummary;

SELECT name,salary,
 ROW_NUMBER() OVER(ORDER BY salary DESC,eid) AS row_num,
 DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM Employee ORDER BY salary DESC,eid;


SELECT name,designation,salary,
 AVG(salary) OVER(PARTITION BY designation) AS role_avg
FROM Employee ORDER BY eid;


WITH ranked AS (
 SELECT name,designation,salary,
 ROW_NUMBER() OVER(PARTITION BY designation
 ORDER BY salary DESC,eid) AS rn
 FROM Employee
)
SELECT name,designation,salary FROM ranked WHERE rn=1;


DELIMITER //
CREATE PROCEDURE GetAllEmployees()
BEGIN
 SELECT eid,name,salary FROM Employee ORDER BY eid;
END //
DELIMITER ;
CALL GetAllEmployees();

DELIMITER //
CREATE PROCEDURE GetEmployeeById(IN p_eid INT)
BEGIN
 SELECT * FROM Employee WHERE eid=p_eid;
END //
DELIMITER ;
CALL GetEmployeeById(3);


DELIMITER //
CREATE PROCEDURE GetEmployeeCount(OUT p_count INT)
BEGIN
 SELECT COUNT(*) INTO p_count FROM Employee;
END //
DELIMITER ;
CALL GetEmployeeCount(@total);
SELECT @total;
