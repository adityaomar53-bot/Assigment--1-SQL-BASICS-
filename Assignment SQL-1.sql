Create database company_db;

Use company_db;
Create table employees
(
employee_id int primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary int,
hire_date date
);

insert into employees
values
(101, "Amit", "Sharma", "HR", 50000, "2020-01-15");

Select * from employees;

insert into employees
values
(102, "Riya", "Kapoor", "Sales", 75000, "2019-03-22");

insert into employees
values
(103, "Raj", "Mehta", "IT", 90000, "2018-07-11");

insert into employees
values
(104, "Neha", "Verma", "IT", 85000, "2021-09-01");

insert into employees
values
(105, "Arjun", "Singh", "Finance", 60000, "2022-02-10");

Select * from employees;

Alter table employees
Add primary key (employee_id);

## Sorting of data, Filtering the data

Select 
employee_id,
first_name,
last_name,
department,
salary,
hire_date
from employees
order by salary;

Select 
employee_id,
first_name,
last_name,
department,
salary,
hire_date
from employees
order by salary desc;

Select * from employees;

## Filtering the data

Select 
employee_id, first_name, last_name, department, salary, hire_date
from employees
where department ="IT";

Select 
employee_id, first_name, last_name, department, salary, hire_date
from employees
where department ="IT";

Use company_db;

Create table sales
(
sales_id int,
customer_name varchar(10),
amount int,
sale_date date
);

Select * from sales;

insert into sales (sales_id, customer_name, amount, sale_date)
values
(1 , "Aditi" , 1500 , "2024-08-01"),
 (2 , "Rohan" , 2200 , "2024-08-03"),
 (3 , "Aditi" , 3500 , "2024-09-05"),
 (4 , "Meena" , 2700 , "2024-09-15"),
 (5 , "Rohan" , 4500 , "2024-09-25");
 
 Select * from sales;
 
 ### sorting of sata , Fitering the data
 
 Select 
 sales_id,
 customer_name,
 amount,
 sale_date
 from sales
 order by amount desc;
 
 ## fitering the data 
 
  Select 
 sales_id,
 customer_name,
 amount,
 sale_date
 from sales
 where customer_name = "Aditi";
 
 A Primary Key uniquely identifies each record in a table. It ensures that no two rows have the same value in the specified column(s) and does not allow 
 NULL values. For example, in a STUDENT table, the STUD_NO column can be a primary key as it uniquely identifies each student.
 
 A Foreign Key, on the other hand, establishes a relationship between two tables. It is a column (or set of columns) in one table that references the primary key
 in another table. For instance, in a STUDENT_COURSE table, the STUD_NO column acts as a foreign key referencing the STUD_NO primary key in the STUDENT table.
 
 Key differences include:
 
 1. A Primary Key ensures uniqueness and does not allow NULL values, while a Foreign Key can contain duplicate and NULL values.
 2. A table can have only one Primary Key, but it can have multiple Foreign Keys.
 3. The Primary Key uniquely identifies records, whereas the Foreign Key establishes relationships between tables.
	
    Ans 10--
    In SQL, constraints are rules applied to table columns or the entire table to ensure data integrity,
    accuracy, and consistency. They prevent invalid data from being inserted, updated, or deleted, and can be defined during table creation or later using ALTER TABLE
    
    CREATE TABLE Student (
ID INT NOT NULL,
NAME VARCHAR(50) NOT NULL
);

UNIQUE – Ensures all values in a column are distinct. Allows NULL values but enforces uniqueness for non-NULL entries.
CREATE TABLE Student (
ID INT UNIQUE,
EMAIL VARCHAR(100) UNIQUE
);

PRIMARY KEY – Combines NOT NULL and UNIQUE to uniquely identify each row. A table can have only one primary key.
CREATE TABLE Student (
   ID INT PRIMARY KEY,
   NAME VARCHAR(50)
);
FOREIGN KEY – Maintains referential integrity by linking a column to a primary key in another table.
CREATE TABLE Orders (
   O_ID INT PRIMARY KEY,
   C_ID INT,
   FOREIGN KEY (C_ID) REFERENCES Customers(C_ID)
);

CHECK – Validates that column values meet a specific condition.
CREATE TABLE Student (
   ID INT PRIMARY KEY,
   AGE INT CHECK (AGE >= 18)
);
--------------------the end-------------------
