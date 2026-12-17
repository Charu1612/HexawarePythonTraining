/*SELECT VERSION() AS mysql_version;

SELECT @@SESSION.sql_mode AS sql_mode;

SELECT @@SESSION.foreign_key_checks AS fk_enabled;

CREATE DATABASE IF NOT EXISTS ConstraintsTrainingDB;

USE ConstraintsTrainingDB;

SELECT DATABASE() AS active_database;

SHOW TABLES;

/*CREATE TABLE TrialLab (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;


DESC TrialLab;

SHOW CREATE TABLE TrialLab;

SELECT VERSION();

SELECT @@SESSION.sql_mode;

SELECT @@SESSION.foreign_key_checks;

SELECT * FROM Employee ORDER BY eid;*/

/*CREATE TABLE Employee (
    eid INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    salary DECIMAL(10,2)
);*/

/*INSERT INTO Employee (eid, name, role, salary)
VALUES
(1, 'Kiran', 'Manager', 60000),
(2, 'Arjun', 'Developer', 75000),
(3, 'Rahul', 'Developer', 35000),
(4, 'Priya', 'Tester', 45000),
(5, 'Sneha', 'Analyst', 30000),
(6, 'Meera', 'Designer', 50000);*/


/*SELECT * FROM Employee;*/

/*CREATE TABLE PrimaryKeyLab (
 eid INT PRIMARY KEY,
 name VARCHAR(100)
) ENGINE=InnoDB;*/

/*INSERT INTO PrimaryKeyLab VALUES (1,'Rahul'),(2,'Priya');*/

/*SELECT * FROM PrimaryKeyLab ORDER BY eid;*/


/*INSERT INTO PrimaryKeyLab VALUES (7,'Arjun');

INSERT INTO PrimaryKeyLab VALUES (NULL,'Sneha');*/

/*SELECT * FROM PrimaryKeyLab WHERE eid=1;
UPDATE PrimaryKeyLab SET name='Rahul Kumar' WHERE eid=1;
SELECT * FROM PrimaryKeyLab WHERE eid=1;*/

/*CREATE TABLE UniqueLab (
 eid INT PRIMARY KEY,
 employee_code VARCHAR(10) NOT NULL,
 email VARCHAR(100),
 UNIQUE KEY uq_ul_code (employee_code),
 UNIQUE KEY uq_ul_email (email)
) ENGINE=InnoDB;*/

/*INSERT INTO UniqueLab VALUES
(1,'E001','rahul@lab.test'),(2,'E002','priya@lab.test');

INSERT INTO UniqueLab VALUES (3,'E003','rahul@lab.test');*/

/*SELECT * FROM UniqueLab;

INSERT INTO UniqueLab VALUES
(3,'E003','rahul3@lab.test'),
(4,'E004','priya4@lab.test');

SELECT * FROM UniqueLab;*/

/*INSERT INTO UniqueLab VALUES
(5,'E005','rahul@lab.test');*/


/*INSERT INTO UniqueLab VALUES
(5,'E005',NULL),(6,'E006',NULL);

SELECT eid,employee_code,email FROM UniqueLab ORDER BY eid;

CREATE TABLE NotNullLab (
 id INT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 salary DECIMAL(10,2) NOT NULL,
 phone VARCHAR(20) NULL
) ENGINE=InnoDB;

INSERT INTO NotNullLab VALUES (1,'Rahul',35000,NULL);

INSERT INTO NotNullLab VALUES (2,NULL,40000,'9876500000');

INSERT INTO NotNullLab (id,name) VALUES (3,'Priya');

INSERT INTO NotNullLab VALUES (4,'',0,NULL);

SELECT id, name, salary FROM NotNullLab ORDER BY id;


CREATE TABLE CheckLab (
 eid INT PRIMARY KEY,
 age INT NOT NULL,
 salary DECIMAL(10,2) NOT NULL,
 CONSTRAINT ck_cl_age CHECK (age BETWEEN 18 AND 65),
 CONSTRAINT ck_cl_salary CHECK (salary >= 25000)
) ENGINE=InnoDB;



INSERT INTO CheckLab VALUES (1,25,35000);

INSERT INTO CheckLab VALUES (2,17,35000);

INSERT INTO CheckLab VALUES (3,30,20000);

UPDATE CheckLab SET salary=10000 WHERE eid=1;



CREATE TABLE CheckNullLab (
 id INT PRIMARY KEY,
 age INT CHECK (age >= 18)
) ENGINE=InnoDB;

INSERT INTO CheckNullLab VALUES (1,NULL);

SELECT * FROM CheckNullLab;



CREATE TABLE DefaultLab (
 eid INT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 designation VARCHAR(30) NOT NULL DEFAULT 'Trainee',
 salary DECIMAL(10,2) NOT NULL DEFAULT 25000.00,
 city VARCHAR(50) DEFAULT 'Bengaluru'
) ENGINE=InnoDB;

INSERT INTO DefaultLab(eid,name) VALUES (1,'Rahul');

INSERT INTO DefaultLab(eid,name,designation,salary,city)


VALUES (2,'Priya',DEFAULT,45000,NULL);

SELECT * FROM DefaultLab ORDER BY eid;

INSERT INTO DefaultLab(eid,name,designation)
VALUES (3,'Kiran',NULL);

UPDATE DefaultLab SET salary=DEFAULT WHERE eid=2;
SELECT salary FROM DefaultLab WHERE eid=2;


CREATE TABLE AutoIdLab (
 eid INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;


INSERT INTO AutoIdLab(name) VALUES ('Rahul'),('Priya');

SELECT * FROM AutoIdLab ORDER BY eid;
SELECT LAST_INSERT_ID() AS first_generated_id;

DELETE FROM AutoIdLab WHERE eid=2;

INSERT INTO AutoIdLab(name) VALUES ('Sneha');

SELECT * FROM AutoIdLab ORDER BY eid;

CREATE TABLE DeptRestrict (
 dept_id INT PRIMARY KEY, dept_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE EmpRestrict (
 eid INT PRIMARY KEY, name VARCHAR(100), dept_id INT,
 CONSTRAINT fk_er_dept FOREIGN KEY (dept_id)
 REFERENCES DeptRestrict(dept_id)
 ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB

INSERT INTO DeptRestrict VALUES (10,'Engineering'),(20,'QA');

INSERT INTO EmpRestrict VALUES
 (1,'Rahul',10),(2,'Priya',20),(3,'Meera',NULL);

INSERT INTO EmpRestrict VALUES (4,'Kiran',99);

UPDATE EmpRestrict SET dept_id=99 WHERE eid=1;

DELETE FROM DeptRestrict WHERE dept_id=10;


START TRANSACTION;

UPDATE EmpRestrict SET dept_id=20 WHERE eid=1;

DELETE FROM DeptRestrict WHERE dept_id=10;

ROLLBACK;


CREATE TABLE DeptCascade (
 dept_id INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE EmpCascade (
 eid INT PRIMARY KEY, dept_id INT NOT NULL,
 CONSTRAINT fk_ec_dept FOREIGN KEY (dept_id)
 REFERENCES DeptCascade(dept_id)
 ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO DeptCascade VALUES (10),(20)

INSERT INTO EmpCascade VALUES (1,10),(2,10),(3,20);

START TRANSACTION;
UPDATE DeptCascade SET dept_id=30 WHERE dept_id=10;
SELECT * FROM EmpCascade ORDER BY eid;
DELETE FROM DeptCascade WHERE dept_id=30;
SELECT * FROM EmpCascade ORDER BY eid;
ROLLBACK;


CREATE TABLE DeptNull (
 dept_id INT PRIMARY KEY
) ENGINE=InnoDB;


CREATE TABLE EmpNull (
 eid INT PRIMARY KEY, dept_id INT NULL,
 CONSTRAINT fk_en_dept FOREIGN KEY (dept_id)
 REFERENCES DeptNull(dept_id)
 ON DELETE SET NULL ON UPDATE SET NULL
) ENGINE=InnoDB;


INSERT INTO DeptNull VALUES(10),(20);
INSERT INTO EmpNull VALUES(1,10),(2,10),(3,20);
START TRANSACTION;
DELETE FROM DeptNull WHERE dept_id=10;
SELECT * FROM EmpNull ORDER BY eid;
ROLLBACK;


CREATE TABLE EnrollmentLab (
 student_id INT,
 course_id INT,
 enrolled_date DATE NOT NULL,
 PRIMARY KEY (student_id,course_id)
) ENGINE=InnoDB;

INSERT INTO EnrollmentLab VALUES
(1,101,'2026-01-10'),(1,102,'2026-01-10'),
(2,101,'2026-01-11');

INSERT INTO EnrollmentLab VALUES (1,101,'2026-02-01');

CREATE TABLE BookingLab (
 booking_id INT AUTO_INCREMENT PRIMARY KEY,
 room_no INT NOT NULL,
 booking_date DATE NOT NULL,
 UNIQUE KEY uq_bl_room_date (room_no,booking_date)
) ENGINE=InnoDB;

INSERT INTO BookingLab(room_no,booking_date)
VALUES (101,'2026-01-10'),(101,'2026-01-11');

CREATE TABLE Department (
 dept_id INT PRIMARY KEY,
 dept_name VARCHAR(50) NOT NULL,
 UNIQUE KEY uq_dept_name (dept_name)
) ENGINE=InnoDB;

CREATE TABLE Employee (
 eid INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(120) NOT NULL,
 age INT NOT NULL,
 salary DECIMAL(10,2) NOT NULL DEFAULT 25000.00,
 designation VARCHAR(50) NOT NULL DEFAULT 'Trainee',
 dept_id INT NULL,
 UNIQUE KEY uq_emp_email (email),
 CONSTRAINT ck_emp_name
 CHECK (CHAR_LENGTH(TRIM(name)) > 0),
 CONSTRAINT ck_emp_age CHECK (age BETWEEN 18 AND 65),
 CONSTRAINT ck_emp_salary CHECK (salary >= 25000),
 CONSTRAINT fk_emp_department FOREIGN KEY (dept_id)
 REFERENCES Department(dept_id)
 ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO Department VALUES
(10,'Engineering'),(20,'QA'),(30,'Operations'),(40,'Finance');

INSERT INTO Employee(name,email,age,salary,designation,dept_id)
VALUES
('Rahul','rahul@lab.test',25,35000,'Developer',10),
('Priya','priya@lab.test',28,45000,'Tester',20),
('Kiran','kiran@lab.test',30,60000,'Manager',10);

INSERT INTO Employee(name,email,age,dept_id)
VALUES ('Sneha','sneha@lab.test',24,NULL);

SELECT eid,name,age,salary,designation,dept_id
FROM Employee ORDER BY eid;

DESC Employee;
ALTER TABLE Employee
ADD age INT;
DESC Department;
INSERT INTO Department VALUES
(10,'Engineering'),
(20,'QA'),
(30,'Operations'),
(40,'Finance');

INSERT INTO Employee(name,email,age,salary,designation,dept_id)
VALUES
('Rahul','rahul@lab.test',25,35000,'Developer',10),
('Priya','priya@lab.test',28,45000,'Tester',20),
('Kiran','kiran@lab.test',30,60000,'Manager',10);


SELECT e.name,e.designation,d.dept_name
FROM Employee e LEFT JOIN Department d
ON e.dept_id=d.dept_id
ORDER BY e.eid;


CREATE TABLE AlterLab (
 id INT NOT NULL,
 name VARCHAR(80),
 email VARCHAR(120),
 age INT,
 salary DECIMAL(10,2)
) ENGINE=InnoDB;
*/
INSERT INTO AlterLab VALUES(1,'Rahul','r@lab.test',25,35000);

