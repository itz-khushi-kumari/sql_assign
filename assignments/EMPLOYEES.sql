CREATE TABLE employees (
    employees_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50)NOT NULL,
    last_name VARCHAR(50)NOT NULL,
    department VARCHAR(50),
    salary NUMERIC(10,2)CHECK (salary>0),
    joining_date DATE NOT NULL,
    age INT CHECK (AGE>=18)
);

SELECT * FROM employees;


INSERT INTO employees(first_name, last_name, department, salary, joining_date, age)
VALUES
('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01', 29),
('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
('Ravi', 'kumar', 'Finance', 70000.00, '2020-03-10', 35),
('Sono', 'verma', 'IT', 65000.00, '2019-11-22', 28),
('Ajay', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);


-- RETRIEVE ALL EMPLOYEES' FRIST_NAME AND THEIR DEPARTMENTS. 

SELECT first_name , department FROM employees;

-- UPDATE THE SALARY OF ALL EMPLOYEES IN THE 'IT' DEPARTMENT BY INCREASING IT BY 10%.

UPDATE employees
SET salary = salary * 1.10
WHERE department = 'IT';

-- DELETE ALL EMPLOYEES WHO ARE OLDER THAN 34 YEAR.

DELETE FROM employees
WHERE age>34;

-- ADD A NEW COLUMN 'EMAIL' TO THE 'EMPLOYEES' TABLE.

ALTER TABLE employees
ADD COLUMN email VARCHAR (100);

-- RENAME THE 'DEPARTMENT' COLUMN TO 'DEPT_NAME'.

ALTER TABLE employees
RENAME COLUMN department TO dept_name;

-- RETRIVE THE NAME OF EMPLOYEES WHO JOINED AFTER JANURARY 1,2021.

SELECT first_name, last_name, joining_date FROM employees
WHERE joining_date > '2021-01-01';

-- CHANGE THE DATA TYPE OF THE 'SALARY' COLOUMN TO 'INTEGER'.

ALTER TABLE employees
ALTER COLUMN salary TYPE INTEGER;

-- LIST ALL EMPLOYEES WITH THEIR AGE AND SALARY IN DESCENDING ORDER OF SALARY.

SELECT first_name , last_name , age , salary FROM employees
ORDER BY salary DESC;

-- INSERT A NEW EMPLOYEE WITH THE FOLLOWING DETAILS.

('Raj' , 'Singh' , 'Marketing' ,60000,'2023-09-15',30)

-- UPDATE AGE OF EMPLOYEE + 1 TO EVERY EMPLOYEE.

UPDATE employees
SET age = age + 1 ;




																																																				Z