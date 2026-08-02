--                             Assignment No - 1
--Q1 . Create a database named `school_db` ?
Create Database School_db ;

--Q2. Create a table `Studen0` with: id (Primary Key, Auto Increment), name (NOT NULL), email (UNIQUE) ? 
 -- in SQL Server we have to use Identity(1,1) keyword Instead of using Auto_Increment keyword.
Create Table Studen0(
Stu_ID Int Primary Key Identity(1,1) ,
Name Varchar(56) Not Null ,
Email Varchar(100)UNIQUE
);

--Q3.Drop the table 'Studen0' ? 
Drop Table Studen0;

--Q4.Drop the Database 'School_db' ?
Drop Database School_db ;

--Q5.Create a database `company_db` and use it ?
Create Database company_db ;
use company_db ;

--Q6.Create a table `employees` with: emp_id (Primary Key), emp_name (NOT NULL) ?
Create Table employees(
emp_id Int Primary Key ,
emp_Name Varchar(50) NOT NULL 
);
Insert into employees(emp_id , emp_Name)
Values
(101 , 'Anuj'),
(102 , 'Ritik'),
(103 , 'Yash'),
(104 , 'Shivam');
Select * from employees ;

--Q7.Create a table `products` with: product_id (Primary Key, Auto Increment), product_name,(NOT NULL, UNIQUE), price (NOT NULL) ?
Create Table Products(
Product_id Int Primary key Identity(1,1),
Product_name Varchar(40) NOT NULL UNIQUE ,
price Decimal(10,2) NOT NULL 
);
Insert into Products(Product_name , price)
Values 
('Washing Machine',55000),
('Sony T.V.',76000),
('Hitachi A.C.',65000);
Select * from Products ;

--Q8. Create a table `orders` with: order_id (Primary Key), order_date (NOT NULL) ?
Create Table orders(
order_id Int Primary Key ,
order_date Date Not Null);

Insert Into orders(order_id , order_date)
values
(2132,'2026-04-21'),
(2333,'2026-03-12'),
(2134,'2026-01-10');

Select * from orders;

--Q9. Write a query to delete the database `company_db ?
Drop Database company_db ;
--We have to use (Drop) keyword for deleting database because (Delete) Keyword always deletes the rows in a Table.

--Q10.Create a table `users` with: user_id (Primary Key), username (NOT NULL, UNIQUE), password (NOT NULL) ?
Create Table users(
user_id Int Primary Key ,
username varchar(45) Not Null Unique ,
password Char(8) Not Null );

Insert Into users values(28832,'Aman437Dhaiya','DBWUb43');

Select * from users;

--Q11. Create a table `courses` where: course_id is Primary Key, course_name is NOT NULL and UNIQUE ?
Create Table courses(
course_id Int Primary Key , 
course_name varchar(56) Not Null Unique );

Insert Into courses(course_id , course_name)
values
(2321,'Cyber Security'),
(2323,'Data Science'),
(2343,'Data Analytics'),
(2351,'Graphic Designing'),
(2352,'Digital Marketing');

Select * from courses ;

--Q12. Create a table `books` with: book_id (Primary Key), title (NOT NULL), author (NOT NULL) ?
Create Table books(
book_id Int Primary Key,
title varchar(60) Not Null ,
author varchar(56) Not Null );

Insert Into books(book_id,title,author)
values
(32443,'The Begnning of Life','RS Bhatt'),
(43554,'The Secrets of Life','SK Dhaiya'),
(44545,'The Art of Life','VS Bhati');

Select * from books;

--Q13.Drop the `books` table only if it exists ?
Drop Table books ;

--Q14. Can you create a table without PRIMARY KEY? Try it .
Create Table Yog(
Class_Id Int,
Yog_name varchar(54));

Insert Into Yog values(3448,'Pranayam');

Select * from Yog;

--So yes It is Possible to make a Table without Primary Key Also.

--Q15.  What error will occur if you insert NULL into a NOT NULL column? 

Ans --Msg 515, Level 16, State 2
   --Cannot insert the value NULL into column 'column_name', table 'table_name';
   --column does not allow nulls. INSERT fails.

--Q16.What happens if you try to create a database that already exists ?
Ans -- It will Show that (Database is Already Exists).

--Q17.Can two columns have UNIQUE constraint in same table ?
Ans -- Yes Two columns can have uniwue constraints but only First unique Constraint is only Termed as a Primary Key not a second Constraint.

--Q18.Difference between DROP TABLE and DELETE ?
Ans--Drop Table removes the Full Database where as Delete Table only removes the rows inside the Table column
-- And Delete keyword does not work on removing Database.

--                           Assignment no - 2

--Q.1
Create table Employees(
emp_id Int Primary key,
name varchar(58),
department Char(10),
joining_date Date,
basic_salary Decimal(10,2),
Status varchar(40) Check(Status ='Present' or Status = 'Absent'));

INSERT INTO Employees
(emp_id, name, department, joining_date, basic_salary, Status)
VALUES
(1, 'Aman Sharma', 'HR', '2023-01-10', 45000.00, 'Present'),
(2, 'Rohit Verma', 'IT', '2022-07-15', 60000.00, 'Present'),
(3, 'Neha Gupta', 'FIN', '2021-03-22', 52000.00, 'Absent'),
(4, 'Sahil Khan', 'IT', '2024-06-01', 48000.00, 'Present'),
(5, 'Priya Singh', 'HR', '2023-09-12', 40000.00, 'Absent');

Select * from Employees;
te
--Q2.
Create Table Attendance(
Attendance_id Int Primary Key ,
emp_id Int,
date date,
status varchar(34),
Foreign key(emp_id)references Employees(emp_id)); 

INSERT INTO Attendance (Attendance_id, emp_id, date, status)
VALUES
(1, 1, '2026-05-01', 'Present'),
(2, 2, '2026-05-01', 'Absent'),
(3, 3, '2026-05-01', 'Present'),
(4, 4, '2026-05-01', 'Present'),
(5, 5, '2026-05-01', 'Absent');

Select * from Attendance;

--Q3. 
Create Table Salary(
salary_id Int Primary Key,
emp_id Int,
Foreign Key (emp_id) references Employees(emp_id),
month varchar(65),
year varchar(31),
basic_salary Decimal(10,2),
hra Decimal(10,2),
da Decimal(10,2),
bonus Decimal(10,2),
deductions decimal(10,2),
net_salary Decimal(10,2));

INSERT INTO Salary
(salary_id, emp_id, month, year, basic_salary, hra, da, bonus, deductions, net_salary)
VALUES
(1, 1, 'May', '2026', 45000.00, 5000.00, 3000.00, 2000.00, 1000.00, 54000.00),
(2, 2, 'May', '2026', 60000.00, 6000.00, 4000.00, 3000.00, 2000.00, 71000.00),
(3, 3, 'May', '2026', 52000.00, 4500.00, 3500.00, 2500.00, 1500.00, 61000.00),
(4, 4, 'May', '2026', 48000.00, 4000.00, 3000.00, 2000.00, 1000.00, 56000.00),
(5, 5, 'May', '2026', 40000.00, 3500.00, 2500.00, 1500.00, 1000.00, 46500.00);

Select * from Salary;

--Q4.
Create Table Departments(
dept_id Int Primary Key,
dept_name Varchar(46));

INSERT INTO Departments (dept_id, dept_name)
VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Admin');

Select * from Departments;

SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Departments';
-- This statement is used to Describe The Table.

--                             Assignment No - 3

--Q1. Create a Student Table Where:
    -- Student_id is primary key
    -- email must be unique and not null
    -- age must be between 17 and 30
    -- admission_date defaults to current date
   -- (HINT : use CURRENT_DATE() after default keyword)

   Create Table Students32(
   Student_id INT Primary Key,
   email Varchar(80) Unique Not Null,
   age Int Check(age>=17 and age <=30),
   admission_date date default GETDATE()
   );
--In SQL Server we have to use (GetDate()) keyword instead of (Current_Date).

INSERT INTO Students32(Student_id, email, age)
VALUES
(1, 'vaibhav@gmail.com', 20),
(2, 'rahul@gmail.com', 22),
(3, 'aman@gmail.com', 19),
(4, 'priya@gmail.com', 24),
(5, 'neha@gmail.com', 21);

Select * from Students32 ;

--Q2.Create an Employees table:  
-- emp_id auto-increment primary key  
-- salary must be greater than 20,000  
-- department cannot be null  
-- email must be unique  
-- status default = 'Active'

Create Table Employees1(
emp_id INT Primary Key Identity(1,1),
salary Decimal(10,2),
department varchar(34) Not Null,
email varchar(60) Unique,
Status varchar(39) default 'Active'
);

INSERT INTO Employees1(salary, department, email)
VALUES
(45000.50, 'HR', 'hr1@gmail.com'),
(52000.75, 'IT', 'it1@gmail.com'),
(38000.00, 'Sales', 'sales1@gmail.com'),
(61000.25, 'Finance', 'finance1@gmail.com'),
(47000.90, 'Marketing', 'marketing1@gmail.com');

select * from Employees1;

--Q3.Create a Products table:  
-- product_id primary key  
-- price must be > 0  
-- stock cannot be negative  
-- category must be either 'Electronics', 'Clothing', or 'Food'  

Create Table Products1(
product_id Int Primary Key,
price Decimal(10,2) check(price > 0),
stock Int check(stock >=0),
category varchar(50) check(category = 'Electronics' or category = 'Clothing' or category = 'Food')
);

INSERT INTO Products1(product_id, price, stock, category)
VALUES
(101, 55000.00, 10, 'Electronics'),
(102, 1200.50, 25, 'Clothing'),
(103, 250.75, 100, 'Food'),
(104, 79999.99, 5, 'Electronics'),
(105, 899.00, 40, 'Clothing');

select * from Products1 ;

--Q4.Create a Users table:  
-- username unique and not null  
-- password not null  
-- role default = 'user'  
-- age must be ≥ 18 

Create Table Users1(
username varchar(34) unique not null,
password Char(10) Not Null,
role varchar(25) default 'user',
age Int check(age >= 18)
);

INSERT INTO Users1(username, password, age)
VALUES
('vaibhav', 'pass1234', 20),
('rahul', 'rahul567', 22),
('aman', 'aman1111', 19),
('priya', 'priya222', 24),
('neha', 'neha3333', 21);

Select * from Users1 ;

--Q5.Create a Books table:  
-- isbn primary key  
-- title not null  
-- price > 100  
-- language default = 'English'  

Create Table Books1(
isbn Int Primary Key ,
title varchar(35) Not Null,
price Decimal(10,2) check(price > 100),
language varchar(40) default 'English' 
);

INSERT INTO Books1(isbn, title, price)
VALUES
(101, 'SQL Basics', 450.00),
(102, 'Python Guide', 650.50),
(103, 'Data Science', 899.99),
(104, 'Web Development', 550.75),
(105, 'Machine Learning', 1200.00);

Select * from Books1 ;

--Q6. Create two tables: Departments and Employees  
-- Department has dept_id (PK)  
-- Employee references department  
-- Ensure referen al integrity (fk)

Create Table Departments1(
dept_id Int Primary Key ,
emp_id Int  ,
Foreign Key (emp_id) references Employees1(emp_id)
);

INSERT INTO Departments1(dept_id, emp_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

Select * from Departments1;

--Q7.Create Customers and Orders:  
-- Orders must belong to a valid customer  
-- Order amount must be > 0  
-- Order date default = current date  

Create Table Customers(
Customer_id Int Primary Key ,
Name Varchar(50) Not Null,
Email Varchar(80) Unique Not Null
);

Create Table orders(
order_id Int Primary Key ,
Customer_id Int ,
amount Decimal(10,2) check(amount > 0),
order_date Date default GetDate(),
Foreign Key(Customer_id) References Customers(Customer_id)
);

INSERT INTO Customers(customer_id, name, email)
VALUES
(1, 'Amit', 'amit@gmail.com'),
(2, 'Rahul', 'rahul@gmail.com'),
(3, 'Neha', 'neha@gmail.com');

INSERT INTO Orders(order_id, Customer_id, amount)
VALUES
(101, 1, 500.00),
(102, 2, 1200.50),
(103, 3, 750.00),
(104, 1, 300.00),
(105, 2, 999.99);

Select * from Customers ;

Select * from Orders ;

--Q8. Create Teachers and Courses:  
-- Each course must be assigned to a teacher  
-- Teacher email must be unique  

CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(100) NOT NULL,
    subject VARCHAR(50),
    salary DECIMAL(10,2)
);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration_months INT,
    teacher_id INT,
    
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

-- Insert data into Teachers
INSERT INTO Teachers VALUES
(1, 'Aman Sharma', 'SQL', 45000),
(2, 'Priya Verma', 'Python', 50000),
(3, 'Rahul Mehta', 'Java', 47000);

-- Insert data into Courses
INSERT INTO Courses VALUES
(101, 'SQL Basics', 3, 1),
(102, 'Advanced Python', 4, 2),
(103, 'Java Programming', 5, 3);

Select * from Teachers;

Select * from Courses;

--Q9. Create Bank_Accounts:  
-- Balance cannot be nega ve  
-- Account type only 'Savings' or 'Current'  
-- Default balance = 0 

-- Create Bank_Accounts table

CREATE TABLE Bank_Accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    
    account_type VARCHAR(20)
    CHECK (account_type IN ('Savings', 'Current')),
    
    balance DECIMAL(10,2) DEFAULT 0
    CHECK (balance >= 0)
);

INSERT INTO Bank_Accounts 
(account_id, account_holder, account_type, balance)
VALUES
(101, 'Aman', 'Savings', 5000),

(102, 'Priya', 'Current', 12000),

(103, 'Rahul', 'Savings', DEFAULT);

Select * from Bank_Accounts;

--Q10.Create Table Transactions:  
    -- Amount > 0  
    -- Type must be 'Credit' or 'Debit'  
    --Timestamp default current time

Create Table Transactions(
Amount Decimal(10,2) check(Amount > 0),
Amount_Type varchar(50) check(Amount_Type = 'Credit' or Amount_Type = 'Debit'),
TimeStamp Time Default CAST(GETDATE() AS Time)
);
--CAST(GETDATE() is used to get the actually time).
INSERT INTO Transactions (Amount, Amount_Type)
VALUES
(5000, 'Credit'),
(2500, 'Debit');

Select * from Transactions;

--Q11.Create Vehicles:  
-- Year must be between 2000 and current year  
-- Fuel type restricted values 

Create Table Vehicles(
Vehicle_id Int Primary Key Identity(1,1),
vehicle_name varchar(100) Not Null,
vehicle_year Int Check(vehicle_year Between 2000 And year(GETDATE())),
fuel_type varchar(20) Check(fuel_type In ('Petrol','Diesel','Electric','CNG'))
);

INSERT INTO Vehicles(vehicle_name, vehicle_year, fuel_type)
VALUES
('Hyundai Creta', 2022, 'Petrol'),

('Tata Nexon EV', 2024, 'Electric'),

('Maruti WagonR', 2021, 'CNG');

Select * from Vehicles ; 

--Q12.Create Job_Applications:  
-- Status default = 'Pending'  
-- Status must be 'Pending', 'Accepted', 'Rejected'  

-- Create Job_Applications table

CREATE TABLE Job_Applications (
    application_id INT PRIMARY KEY IDENTITY(1,1),

    applicant_name VARCHAR(100) NOT NULL,

    job_title VARCHAR(100) NOT NULL,

    status VARCHAR(20)
    DEFAULT 'Pending'
    CHECK (status IN ('Pending', 'Accepted', 'Rejected'))
);

-- Default status = Pending
INSERT INTO Job_Applications
(applicant_name, job_title)
VALUES
('Aman Sharma', 'Python Developer');

-- Custom status
INSERT INTO Job_Applications
(applicant_name, job_title, status)
VALUES
('Priya Verma', 'SQL Analyst', 'Accepted');

select * from Job_Applications ;

--Q13. Create a table where:
-- Email must be Unique only if not null
-- Phone number must be exactly 10 digits

Create table Information(
Name Varchar(50),
Email Varchar(100) UNIQUE NOT NULL,
Phone_Number BIGINT
);

INSERT INTO Information
VALUES ('Vaibhav', 'vaibhav@gmail.com', 9876543210);

INSERT INTO Information
VALUES ('Rahul', 'rahul@gmail.com', 9123456780);

Select * From Information ;

--Q14.Create a table with:  
--Conditonal check: salary > 50,000 if role = 'Manager' 

CREATE TABLE Employees11 (
    Emp_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Role VARCHAR(50),
    Salary DECIMAL(10,2),

    CHECK (
        (Role = 'Manager' AND Salary > 50000)
        OR
        (Role <> 'Manager')
    )
);

INSERT INTO Employees11 (Emp_ID, Employee_Name, Role, Salary)
VALUES
(1, 'Rahul', 'Manager', 75000),

(2, 'Aman', 'Developer', 40000),

(3, 'Sneha', 'HR', 35000),

(4, 'Karan', 'Tester', 28000),

(5, 'Priya', 'Manager', 90000);

Select * from Employees11;

--Q15.Create a table enforcing:  
-- End date must be greater than start date 
Create table Projects(
Project_ID INT Primary key ,
Project_Name VARCHAR(100) ,
Start_Date DATE,
End_Date DATE,
Check(End_Date > Start_Date)
);

Insert into Projects(Project_ID,Project_Name,Start_Date,End_Date)
values
(1,'Website Devolopment','2026-05-12','2026-05-20'),
(2,'Mobile App','2026-05-10','2026-05-15'),
(3,'Testing Project','2026-05-07','2026-05-13');

Insert into Projects
values
(4,'Car BluePrint','2026-05-12','2026-05-18');
Select * From Projects;

--Q16.Create a table :
-- Default timestamp + auto update on insert (if DB Supports it).

Create Table Ord(
Order_ID Int Primary Key,
Customer_Name Varchar(100),
Order_Date DateTime Default GetDate(),
Last_Updated DateTime Default GetDate()
);

Insert into Ord(Order_ID,Customer_Name)
Values
(1,'Ram'),
(2,'Bharat'),
(3,'Laxman'),
(4,'Shatrughan');

Select * from ord;

--                  Assignment No - 4  (ER Diagram Based Management System + Composite Key)
--Q1.1.	Create Authors and Books: 
--	Each book must have an author 
--	Prevent duplicate book titles per author (composite UNIQUE)

Create Table Authors(
Author_ID Int Primary Key,
Author_Name Varchar(100)
);

Create Table Books(
Book_ID Int Primary Key,
Book_Title Varchar(100),
Author_ID Int ,
Foreign Key(Author_ID) references Authors(Author_ID),
Unique(Book_Title,Author_ID)
);

Insert into Authors(Author_ID,Author_Name)
Values
(1,'Chetan Bhagat'),
(2,'J.K.Rowling');

Insert into Books(Book_ID,Book_Title,Author_ID)
Values
(101,'Half Girlfriend',1),
(102,'Harry Poter',2),
(103,'Harry Poter',1);

Select * from Authors;
Select * from Books;

--Q2.Create Students12 and Enrollments: 
--	A student cannot enroll in same course twice 
--	Use composite PRIMARY KEY 

Create Table Students12(
Stu_id Int Primary key,
Stu_Name Varchar(50)
);

Create Table Enrollments(
Stu_id Int,
Course_Name Varchar(55),
Primary Key(Stu_id,Course_Name),
Foreign Key(Stu_id)References Students12(Stu_id)
);

Insert into Students12(Stu_id,Stu_Name)
Values
(101,'Raj Malhotra'),
(102,'Ajay Sehrawal'),
(103,'Karan Jain'),
(104,'Akash Sharma'),
(105,'Pankaj Sharma');

Insert into Enrollments(Stu_id,Course_Name)
values
(101,'Data Science'),
(102,'Digital Marketing'),
(103,'Graphic Designing'),
(104,'Computer Science'),
(105,'Machine Learning');

Select * from Students12;
Select * from Enrollments;

--Q3.Create Order_Details table: 
--	Composite primary key (order_id, product_id) 
--	Quantity must be > 0 

Create Table Order_Details(
order_Id Int,
product_id Int,
product_Name Varchar(59),
Quantity Int Check(Quantity > 0),
Primary Key(order_id,product_id)
);

Insert Into Order_Details(order_id,product_id,product_Name,Quantity)
values
(111,3274,'Surfexcel',5),
(112,3244,'Bread',6),
(113,4379,'Tops Ketchup',7),
(114,5467,'Tata Salt',8),
(115,4836,'Soap',4);
Insert into Order_Details
values
(116,4865,'Match Sticks',11);

Select * from Order_Details;

--Q4.Create Attendance table: 
--	Composite key (student_id, Attendance_Date) 
--	Status must be 'Present', 'Absent', or 'Leave' 

Create Table Attendance(
Student_id Int,
Attendance_Date Date,
Status Varchar(50),
Check (Status = 'Present' or Status = 'Absent' or Status = 'Leave'),
Primary Key(Student_id,Attendance_Date)
);
Insert into Attendance(Student_id,Attendance_Date,Status)
values
(1, '2026-05-22', 'Present'),
(2, '2026-05-22', 'Absent'),
(3, '2026-05-22', 'Leave');

Select * from Attendance;

--Q5.Create Project_Assignments: 
-- One employee can have multiple projects 
-- Same project cannot be assigned twice to same employee 

Create Table Project_Assignments(
Employee_ID Int,
Project_Name Varchar(100),
Primary Key(Employee_ID,Project_Name)
);

Insert Into Project_Assignments(Employee_ID,Project_Name)
values
(1,'Python Project'),
(2,'SQL Project'),
(3,'PowerBi project'),
(3,'Machine learning');

Insert into Project_Assignments
values
(4,'Machine learning');

Select * from Project_Assignments;

--Q6.Create Exam_Results: 
--	Marks must be between 0 and 100 
--	Grade defaults to 'Pending' 

Create Table Exam_Results(
Student_Name Varchar(60),
Stu_Marks Int,
Check(Stu_Marks Between 0 and 100),
Grade char(8) Default 'Pending'
);

INSERT INTO Exam_Results (Student_Name, Stu_Marks)
VALUES
('Rahul', 85),
('Aman', 72),
('Sneha', 91),
('Karan', 66),
('Priya', 49);

Select * from Exam_Results;

--Q7.ADVANCED HOSPITAL MANAGEMENT SYSTEM
--  Design a system where:
--	Each patient is uniquely identified by Aadhaar 
--	Age must be 0–120 
--	Doctors belong to departments 
--	Patients can book appointments with doctors 
--	A doctor cannot have 2 appointments at same date & time 
--	Track appointment status (Scheduled, Completed, Cancelled) 

--  Tables to Create
--  1. Patients
--	patient_id (PK) 
--	aadhaar (UNIQUE, NOT NULL) 
--	name (NOT NULL) 
--	age (CHECK 0–120) 
--	gender (CHECK values) 
--	phone (UNIQUE) 

--  2. Doctors
--	doctor_id (PK) 
--	name 
--	specialization 
--	department 
--	email (UNIQUE) 

--  3. Appointments
--	appointment_id (PK) 
--	patient_id (FK) 
--	doctor_id (FK) 
--	appointment_date 
--	appointment_time 
--	status (DEFAULT 'Scheduled') 

--  Advanced Constraints
--	Prevent double booking: 
--  UNIQUE (doctor_id, appointment_date, appointment_time)
 
 Create Table Patients(
 Patient_id Int Primary Key,
 Aadhaar BigInt Unique Not Null,
 Name varchar(60) Not Null,
 Age Int Check(Age > 0 and Age < 120),
 Gender Varchar(50) Check(Gender = 'Male' OR Gender = 'Female' OR Gender = 'Other'),
 Phone Bigint Unique
 );
 -- Insert into Patients
INSERT INTO Patients
VALUES
(1, 123456789012, 'Rahul Sharma', 25, 'Male', 9876543210),
(2, 234567890123, 'Sneha Verma', 30, 'Female', 9123456780),
(3, 345678901234, 'Aman Gupta', 40, 'Male', 9988776655);

--------------------------------------------------

--------------------------------------------------
 Create Table Doctors(
 Doctor_id Int Primary Key,
 Name Varchar(60),
 Specialization Varchar(50),
 Department Varchar(25),
 Email Varchar(100) Unique
 );
 
-- Insert into Doctors
INSERT INTO Doctors
VALUES
(101, 'Dr. Mehta', 'Cardiologist', 'Cardiology', 'mehta@gmail.com'),
(102, 'Dr. Priya', 'Dermatologist', 'Skin', 'priya@gmail.com'),
(103, 'Dr. Khan', 'Neurologist', 'Neuro', 'khan@gmail.com');

 Create Table Appointments(
 Appointment_id Int Primary Key,
 patient_id Int,
 Foreign Key(patient_id) references Patients(Patient_id),
 doctor_id Int,
 Foreign Key(doctor_id) references Doctors(Doctor_id),
 Appointment_date Date ,
 Appointment_time Time ,
 Status Varchar(67) Default 'Scheduled',
 Unique(doctor_id,Appointment_date,Appointment_time)
 );
 
-- Insert into Appointments
INSERT INTO Appointments
(Appointment_ID, Patient_ID, Doctor_ID,
 Appointment_Date, Appointment_Time)
VALUES
(1001, 1, 101, '2026-05-22', '10:00:00'),
(1002, 2, 102, '2026-05-22', '11:00:00'),
(1003, 3, 103, '2026-05-23', '09:30:00');

Select * from Patients;
Select * from Doctors;
Select * from Appointments;

--Q8.ADVANCED E-COMMERCE SYSTEM
--	Users can place multiple orders 
--	Orders contain multiple products 
--	Product stock cannot go negative 
--	Order must have at least one item 
--	Track order status 
--	Prevent duplicate products in same order 

Tables
--  1. Users
--	user_id (PK) 
--	email (UNIQUE, NOT NULL) 
--	password (NOT NULL) 
--	created_at (DEFAULT CURRENT_TIMESTAMP) 

--  2. Products
--	product_id (PK) 
--	name (NOT NULL) 
--  price (CHECK > 0) 
--	stock (CHECK ≥ 0) 
--	category 

--  3. Orders
--	order_id (PK) 
--	user_id (FK) 
--	order_date (DEFAULT CURRENT_DATE) 
--	status (CHECK: Pending, Shipped, Delivered) 

--  4. Order_Items
--	order_id (FK) 
--	product_id (FK) 
--	quantity (CHECK > 0) 
--	price_at_purchase 

-- Advanced Constraints
--	Composite PK: 
-- PRIMARY KEY (order_id, product_id)

Create Table Users(
user_id Int Primary Key,
Email varchar(100) Unique Not Null,
Password Int Not Null,
Created_at DateTime Default Current_Timestamp
);

INSERT INTO Users
VALUES
(1, 'rahul@gmail.com', 1234, CURRENT_TIMESTAMP),
(2, 'aman@gmail.com', 5678, CURRENT_TIMESTAMP),
(3, 'sneha@gmail.com', 9876, CURRENT_TIMESTAMP);
---------------------------------------------------
Create Table Products(
Product_id Int Primary Key,
Name varchar(55) Not Null,
Price BigInt Check(Price > 0),
Stock varchar(50) Check(Stock >= 0),
Category varchar(55)
);

INSERT INTO Products
VALUES
(101, 'Laptop', 50000, '10', 'Electronics'),
(102, 'Phone', 20000, '25', 'Electronics'),
(103, 'Book', 500, '100', 'Education');
------------------------------------------------------
Create Table Orders2(
order_id Int Primary Key,
user_id Int,
Foreign Key(user_id)references Users(user_id),
order_date Date Default GetDate(),
Status varchar(44),
Check(Status In('pending','Shipped','Delivered'))
);

INSERT INTO Orders2
(order_id, user_id, Status)
VALUES
(1001, 1, 'pending'),
(1002, 2, 'Shipped'),
(1003, 3, 'Delivered');
---------------------------------------------------------
Create Table Order_Items(
order_id Int,
product_id Int,
Quantity Varchar(50),
Check (Quantity > 0),
Price_at_Purchase Decimal(10,2),
Primary key(order_id,product_id),
Foreign Key(order_id) references Orders2(order_id),
Foreign Key(product_id) references Products(Product_id)
);

INSERT INTO Order_Items
VALUES
(1001, 101, 1, 50000),
(1002, 102, 2, 40000),
(1003, 103, 3, 1500);
------------------------------------------------------------
Select * from users;
Select * from Products;
Select * from Orders2;
Select * from Order_Items;

--Q9.ADVANCED UNIVERSITY DATABASE

--	Students enroll in multiple courses 
--	Courses taught by faculty 
--	Students cannot enroll twice in same course 
--	Grade must be valid (A–F) 

--              Tables
--  1. Students
--	student_id (PK) 
--	name 
--	email (UNIQUE) 
--	age (CHECK ≥ 17) 

--  2. Faculty
--	faculty_id (PK) 
--	name 
--	department 

--  3. Courses
--	course_id (PK) 
--	course_name 
--	faculty_id (FK) 

--  4. Enrollments
--	student_id (FK) 
--	course_id (FK) 
--	grade (CHECK A–F) 

--             Constraints
-- PRIMARY KEY (student_id, course_id)
-- CHECK (grade IN ('A','B','C','D','F'))

Create Table Students01(
Student_id Int Primary key,
Name varchar(50),
Email varchar(100) Unique,
age Int Check(age >= 17)
);

INSERT INTO Students01
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 18),
(2, 'Aman Gupta', 'aman@gmail.com', 19),
(3, 'Sneha Verma', 'sneha@gmail.com', 20),
(4, 'Karan Mehta', 'karan@gmail.com', 21);
------------------------------------------------
Create Table Faculty(
faculty_id Int Primary Key,
Name Varchar(40),
department Varchar(50)
);

INSERT INTO Faculty
VALUES
(101, 'Dr. Singh', 'Computer Science'),
(102, 'Dr. Mehta', 'Mathematics'),
(103, 'Dr. Khan', 'Physics');
---------------------------------------------
Create Table Coursei(
course_id Int Primary key,
course_name varchar(55),
faculty_id Int,
Foreign Key(faculty_id) references Faculty(faculty_id)
);

INSERT INTO Coursei
VALUES
(1001, 'Database Systems', 101),
(1002, 'Calculus', 102),
(1003, 'Quantum Physics', 103);
----------------------------------------------------------
Create Table Enrollments1(
Student_id Int,
course_id Int,
grade Char(4),
check (grade IN ('A','B','C','D','E','F')),
Primary Key(Student_id,course_id)
);

INSERT INTO Enrollments1
VALUES
(1, 1001, 'A'),
(2, 1002, 'B'),
(3, 1003, 'C'),
(4, 1001, 'A'),
(2, 1003, 'D');
-------------------------------------------------------
Select * from Students01;
Select * from Faculty;
Select * from Coursei;
Select * from Enrollments1;

--Q10.Create a table: 
--   Prevent duplicate entries based on 3 columns (composite UNIQUE) 

CREATE TABLE Employee_Project (
Emp_ID INT,
Project_ID INT,
Role VARCHAR(50),
Assigned_Date DATE,
UNIQUE (Emp_ID, Project_ID, Role)
);

INSERT INTO Employee_Project
VALUES
(1, 101, 'Developer', '2026-05-22'),
(2, 102, 'Tester', '2026-05-22'),
(3, 103, 'Manager', '2026-05-23'),
(1, 102, 'Developer', '2026-05-24'),
(2, 101, 'Analyst', '2026-05-25');

Select * from Employee_Project;
----------------------------------------------------------------------------------------------------------------------
--                                     Assignment No - 5 (CREATE DATABASE sql_practice;(USE sql_practice);)
Create Database sql_practice;
use sql_practice;

Create Table employees(
emp_id INT Primary Key,
name varchar(50),
age INT,
salary INT,
department Varchar(50),
job_role varchar(50)
);

INSERT INTO employees VALUES
(1, 'Aman', 28, 55000, 'HR', 'Manager'),
(2, 'Rohit', 32, 72000, 'Finance', 'Analyst'),
(3, 'John', 30, 40000, 'IT', 'Developer'),
(4, 'Smithson', 45, 90000, 'HR', 'Director'),
(5, 'Alison', 26, 35000, 'IT', 'Tester'),
(6, 'Raj', 29, 60000, 'Finance', 'Manager'),
(7, 'Arjun', 35, 80000, 'IT', 'Lead'),
(8, 'Ankit', 24, 30000, 'HR', 'Executive'),
(9, 'Jackson', 38, 70000, 'Finance', 'Consultant'),
(10, 'Ayaan', 27, 45000, 'IT', 'Developer');

Select * from employees;

CREATE TABLE students(
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    stream VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Amit', 75, 'Science'),
(2, 'Neha', 35, 'Commerce'),
(3, 'Riya', 90, 'Science'),
(4, 'Karan', 60, 'Arts'),
(5, 'Anil', 25, 'Science'),
(6, 'Priya', 80, 'Commerce'),
(7, 'Rahul', 55, 'Science'),
(8, 'Sneha', 40, 'Arts');

Select * from students;
-----------------------------------------------------
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Aman', 'Delhi', 'Delhi', 'India'),
(2, 'Riya', 'Mumbai', 'Maharashtra', 'India'),
(3, 'John', 'New York', 'NY', 'USA'),
(4, 'Ankit', 'Delhi', 'Delhi', 'India'),
(5, 'Sara', 'London', 'NA', 'UK'),
(6, 'Arjun', 'Mumbai', 'Maharashtra', 'India'),
(7, 'Alex', 'Delhi', 'Delhi', 'India');

Select * from customers;
------------------------------------------------------------
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(50),
    price INT,
    stock INT,
    category VARCHAR(50)
);

INSERT INTO products VALUES
(1, 'iPhone', 800, 10, 'Electronics'),
(2, 'Laptop', 1200, 5, 'Electronics'),
(3, 'Pen', 20, 0, 'Stationery'),
(4, 'Notebook', 50, 100, 'Stationery'),
(5, 'Headphones', 150, 0, 'Electronics'),
(6, 'Mouse', 25, 50, 'Electronics'),
(7, 'Phone Cover', 15, 0, 'Accessories');

Select * from products;
---------------------------------------------------------
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount INT
);

INSERT INTO orders VALUES
(1, 1, '2023-01-10', 500),
(2, 2, '2023-05-15', 1500),
(3, 3, '2022-12-20', 700),
(4, 4, '2023-07-01', 2000),
(5, 5, '2023-03-25', 300),
(6, 6, '2023-11-11', 1200),
(7, 7, '2024-01-01', 900);

Select * from orders;
------------------------------------------------------------
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    email VARCHAR(100),
    city VARCHAR(50),
    status VARCHAR(20),
    role VARCHAR(20)
);

INSERT INTO users VALUES
(1, 'Aman', 22, 'aman@gmail.com', 'Delhi', 'active', 'admin'),
(2, 'Riya', 24, 'riya@yahoo.com', 'Mumbai', 'inactive', 'user'),
(3, 'Ankit', 19, 'ankit@gmail.com', 'Delhi', 'active', 'user'),
(4, 'Arjun', 27, 'arjun@gmail.com', 'Mumbai', 'active', 'admin'),
(5, 'Sara', 30, 'sara@hotmail.com', 'London', 'inactive', 'user'),
(6, 'Alex', 21, 'alex@gmail.com', 'Delhi', 'active', 'user');

Select * from users;
-------------------------------------------------------------------
--              Questions -
--Q1.Retrieve all employees whose salary is greater than 50,000 ?
Select * from employees 
where salary > 50000
order by salary DESC;

--Q2.Fetch records of students who scored less than 40 marks ?
Select * from students 
where marks < 40;

--Q3.Get all customers from the city 'Delhi' ?
Select * from customers 
Where city = 'Delhi';

--Q4.Display products where stock is equal to 0 ?
Select * from products
Where stock = 0;

--Q5.Find employees whose age is not equal to 30 ?
Select * from employees
Where age != 30;
--              Or Second Method
Select * From employees
WHERE age <> 30;

--Q6.Retrieve orders placed after '2023-01-01' ?
Select * from orders
Where order_date > '2023-01-01';

--Q7.Get users whose status is 'active' and role is 'admin' ?
Select * from users 
Where Status = 'active'
And 
role = 'admin';

--Q8.Find employees whose salary is between 30,000 and 70,000 using WHERE ?
Select * from employees
WHERE salary Between 30000 And 70000;

--Q9.Retrieve all columns from the employees table ?
Select * from employees ;

--Q10.Fetch all records from the orders table ?
Select * from orders ;

--Q11.Get all data from customers where country is 'India' ?
Select * from customers 
Where country = 'India';

--Q12.Select all columns but filter only rows where age > 25 ?
Select * from employees 
Where age > 25;

--Q13.Why is using * considered bad practice in production? Explain with example.
-- Ans - Select * is bad Practice because it reduces performance , increases unnecessary data transfer , expose sensitive data and make code less compatible.

--Q14.Rewrite a query using specific column names instead of * ?
Select emp_id , name , age , Department , salary from employees;

--Q15.Find all unique cities from the customers table ?
Select Distinct city from customers ;

--Q16.Retrieve distinct job roles from employees ?
Select Distinct job_role from employees;

--Q17.Count the number of distinct departments ?
Select count(Distinct department) from employees;
-- Firstly this will remove all duplicate department and then count that department.

--Q18.Get distinct combinations of city and state ?
Select Distinct city , state from customers;

--Q19.Find distinct salaries in descending order ?
Select Distinct Salary from employees order by salary DESC;

--Q20.Retrieve employees whose salary is between 40,000 and 80,000 ?
Select * from employees Where Salary Between 40000 and 80000 ;

--Q21.Find orders placed between '2023-01-01' and '2023-12-31' ?
Select * from orders 
Where order_date between '2023-01-01' and '2023-12-31';

--Q22.Get students whose marks are between 60 and 90 AND belong to 'Science' stream ?
Select * from students 
WHERE Marks Between 60 and 90
And Stream = 'Science';

--Q23.Retrieve employees who work in 'HR' OR 'Finance' ?
Select name 
from employees 
Where department = 'HR'
OR
department = 'Finance';

--Q24.Fetch products with price between 100 and 500 OR category 'Electronics' ?
Select name 
from products 
WHERE price Between 100 And 500 
OR
category = 'Electronics';

--Q25.Find users whose age is between 18 and 25 AND city is 'Mumbai' OR 'Delhi' ? 
Select name , city
from users 
Where age Between 18 And 25
And 
city = 'Mumbai'
OR
city = 'Delhi';

--Q26.Explain operator precedence in WHERE with AND and OR using example ?
-- When we use WHERE with (AND) Operator it checks that both values is available or not 
--because (AND) says that both values should be there in a Condition 
--basically (AND) used to check both condition and then give answers if condition comes TRUE.
--Whereas (OR) uses to check condition like if there is one is condition becomes TRUE then it gives condition answers.

--Q27.Find customers whose name starts with 'A' ?
Select * from customers where name like 'A%';

--Q28.Retrieve employees whose name ends with 'son' ?
Select name 
from employees 
where name like '%son';

--If we have search name from last keywords so we use like '%keywords'.
--If we have search name from starting keywords so we use like 'keywords%'.

--Q29.Get users whose email contains '@gmail.com' ?
Select email
from users 
WHERE email like '%@gmail.com%';

--If we have to find keywords from middle so we use like '%@gmail.com%'.

--Q30.Find products whose name contains 'phone' ?
select *
from products 
Where name like '%phone%';

--Q31.Retrieve names that have exactly 5 characters ?
Select name 
from employees
where name like '_____';

--Q32.Find records where name starts with 'A' and ends with 'n' ?
Select name
from employees 
where name like 'A%' 
and 
name like '%n'; 

--Q33.Explain difference between LIKE '%a%' and LIKE 'a%' ?
-- The main difference is that like '%a%' is used to find the keywords from the middle of the name
-- Whereas like 'a%' is used to find the keywords from Starting side that is from (front side).

--Q34.Retrieve first 5 records from employees table ?
Select Top 5 
* from 
employees;
--                      or second method 
Select Top 5
emp_id , name , age ,salary , department , job_role 
from employees;

--Q35.Get top 3 highest salaries using LIMIT ? (Insteaad of limit we have to use (TOP)keyword) 
Select Top 3  salary 
from employees 
order by salary DESC;

--Q36.Fetch second highest salary using LIMIT ? (Instead of limit we have to use (TOP)keyword)
Select Top 1 salary 
from(Select Distinct Top 2 salary from employees order by salary DESC)
employees 
order by salary ASC ;

--Q37.Retrieve records from 6th to 10th row ?
select * from 
employees 
order by Emp_id 
offset 5 rows 
Fetch next 5 rows only ;

--Q38.Explain difference between LIMIT and TOP (SQL Server) ?
-- Both are used to restrict number of rows returned but they are used in different database.
--(TOP n) is used in SQL Server , MS Access.
--(LIMIT n) is used in MySQl , PostgreSQL.

--Q39.Sort employees by salary in ascending order ?
Select name , salary
from employees 
order by salary ASC;

--Q40.Sort products by price descending and name ascending ?
Select name , price 
from products 
order by price DESC , name ASC;

--                        Assignment No - 6 (SET and UPDATE With CASE)

Create Database sql_assignment;

use sql_assignment;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY Identity(1,1),
    emp_name VARCHAR(50),
    department VARCHAR(30),
    designation VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT,
    city VARCHAR(30),
    bonus DECIMAL(10,2),
    joining_date DATE
);

INSERT INTO employees (emp_name, department, designation, salary, experience, city, bonus, joining_date) VALUES
('Ritika','IT','Manager',85000,8,'Delhi',5000,'2020-05-10'),
('Aman','HR','Staff',45000,3,'Noida',2000,'2022-01-15'),
('Neha','Sales','Team Lead',65000,6,'Mumbai',3000,'2019-07-21'),
('Karan',NULL,'Staff',38000,2,'Gurgaon',1000,NULL),
('Simran','IT','Team Lead',72000,5,'Delhi',4000,'2021-03-11'),
('Rohit','HR','Manager',90000,10,'Pune',6000,'2018-08-01');

CREATE TABLE students (
    student_id INT PRIMARY KEY Identity(1,1),
    student_name VARCHAR(50),
    marks INT,
    attendance INT,
    grade VARCHAR(5),
    scholarship VARCHAR(20),
    result VARCHAR(10)
);

INSERT INTO students (student_name, marks, attendance) VALUES
('Priya',95,92),
('Arjun',78,85),
('Sneha',62,70),
('Dev',35,80),
('Tina',88,95),
('Kabir',28,60);

CREATE TABLE products (
    product_id INT PRIMARY KEY Identity(1,1),
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2),
    stock INT,
    expiry_date DATE,
    discount INT,
    stock_status VARCHAR(20)
);

INSERT INTO products (product_name, category, price, stock, expiry_date) VALUES
('Laptop','Electronics',55000,20,'2028-12-31'),
('Mobile','Electronics',25000,0,'2027-05-10'),
('Shirt','Clothing',1200,50,'2030-01-01'),
('Rice','Grocery',900,10,'2025-01-01'),
('TV','Electronics',42000,5,'2029-09-09'),
('Jeans','Clothing',2200,100,'2031-11-11');

CREATE TABLE customers (
    customer_id INT PRIMARY KEY Identity(1,1),
    customer_name VARCHAR(50),
    city VARCHAR(30),
    total_purchase DECIMAL(12,2),
    customer_type VARCHAR(20),
    loyalty VARCHAR(20),
    status VARCHAR(20)
);

INSERT INTO customers (customer_name, city, total_purchase) VALUES
('Anjali','Delhi',120000),
('Raj','Mumbai',60000),
('Pooja','Pune',25000),
('Vikas','Delhi',90000),
('Nitin','Noida',15000);

CREATE TABLE orders (
    order_id INT PRIMARY KEY Identity(1,1),
    customer_id INT,
    quantity INT,
    amount DECIMAL(10,2),
    order_date DATE,
    delivery_date DATE,
    order_status VARCHAR(20),
    priority_level VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (customer_id, quantity, amount, order_date, delivery_date) VALUES
(1,2,60000,'2025-01-10','2025-01-15'),
(2,1,25000,'2025-02-01',NULL),
(3,5,15000,'2025-03-05','2025-03-09'),
(4,3,50000,'2025-04-02',NULL),
(1,1,70000,'2025-05-01','2025-05-06');

CREATE TABLE accounts (
    acc_id INT PRIMARY KEY Identity(1,1),
    holder_name VARCHAR(50),
    acc_type VARCHAR(20),
    balance DECIMAL(12,2)
);

INSERT INTO accounts (holder_name, acc_type, balance) VALUES
('Ritika','Savings',45000),
('Aman','Current',82000),
('Neha','Savings',39000);

CREATE TABLE library (
    book_id INT PRIMARY KEY Identity(1,1),
    student_name VARCHAR(50),
    return_delay INT,
    fine INT
);

INSERT INTO library (student_name, return_delay) VALUES
('Priya',12),
('Arjun',6),
('Kabir',2);

CREATE TABLE electricity (
    bill_id INT PRIMARY KEY Identity(1,1),
    customer_name VARCHAR(50),
    units INT,
    slab VARCHAR(20)
);

INSERT INTO electricity (customer_name, units) VALUES
('Raj',80),
('Vikas',220),
('Pooja',420);

CREATE TABLE users (
    user_id INT PRIMARY KEY Identity(1,1),
    username VARCHAR(50),
    password VARCHAR(50),
    password_strength VARCHAR(20)
);

INSERT INTO users (username, password) VALUES
('ritika','abc123'),
('aman','welcome12345'),
('neha','pass12');

--Q1.Update all employees’ salary by increasing it by 10% ?
update employees
SET salary = salary + 0.10 ;

--Q2.Set department as 'HR' where department is NULL ?
update employees
SET department = 'HR'
Where department is Null;

--Q3.Update all products and set stock = 0 where expiry date is less than current date ? 
Update products 
Set stock = 0
where expiry_date < GetDate()

--Q4.Change city to 'Gurgaon' where city = 'Gurugram' ?
Update employees
SET city = 'Gurgaon'
WHERE city = 'Gurugram';

--Q5.Set bonus = 5000 for employees with experience > 5 years ?
Update employees
SET bonus = 5000
Where experience < 5;

--Q6.Update order status to 'Delivered' where delivery_date is not NULL ?
Update orders
SET order_status = 'Delivered'
WHERE delivery_date IS NOT NULL;

--Q7.Set phone number as 'Not Provided' where phone is NULL ?
Update Table_name 
SET phone number = 'Not Provided'
WHERE phone is Null;

--Q8.Increase price by 15% for products in Electronics category ? 
Update products 
SET price = price * 0.15
WHERE category = 'Electronics';

--Q9.Set marks = 0 where marks is NULL ?
Update students
SET marks = 0
WHERE marks IS NULL;

--Q10.Update joining_date to current date where joining_date is NULL ?
Update employees
SET joining_date = GETDATE()
WHERE joining_date IS NULL;

--Q11.Increase salary by 5000 for all employees ?
Update employees
SET salary = salary + 5000;

--Q12.Reduce price by 20% for products with stock > 100 ?
Update products 
SET price = price - 0.20
WHERE stock > 100;

--Q13.Add 5 bonus marks to students who scored below 35 ?
Update students
SET marks = marks + 5
Where marks < 35;

--Q14.Double quantity for orders placed by customer_id = 1 ?
Update orders
SET quantity = quantity * 2
WHERE customer_id = 1;

--Q15.Increase rent by 8% for flats in Delhi ?
Update customers
SET Rent = Rent * 0.8
WHERE city = 'Delhi';

--Q16.Deduct 1000 from balance where account type = 'Savings' ?
Update accounts
SET balance = balance - 1000
WHERE acc_type = 'Savings';

--Q17.Increase stock by 50 where supplier = 'ABC Ltd' ?
Update products
SET stock = stock + 50
Where Supplier = 'ABC Ltd';

--Q18.Reduce marks by 2 for late submission students ?
Update students
SET marks = marks - 2
Where submission = 'Late';

--Q19.Add tax = amount * 0.18 in invoice table ? 
Update invoice
SET tax = amount * 0.18

--Q20.Increase age by 1 for all members ?
Update Table_name 
SET age = age + 1

--Q21.Update grade using CASE: 
--	marks >= 90 → A 
--	marks >= 75 → B 
--	marks >= 60 → C 
--	else D 

Update students
SET grade = CASE
WHEN marks >= 90 Then   'A'
WHEN marks >= 75 Then   'B'
WHEN marks >= 60 Then   'C'
ELSE  'D'
END ;

--Q22.Update salary bonus: 
--	HR → 3000 
--	IT → 5000 
--	Sales → 4000 

Update employees
SET bonus = CASE
WHEN department = 'HR' Then bonus + 3000
WHEN department = 'IT' Then bonus + 5000
WHEN department = 'Sales' Then bonus + 4000
End 
Where bonus is Not Null;

--Q23.Update customer type: 
--	purchase > 100000 → Premium 
--	purchase > 50000 → Gold 
--	else Silver 

Update customers
SET customer_type = CASE
WHEN total_purchase > 100000 Then 'Premium'
WHEN total_purchase > 50000 Then 'Gold'
ELSE 'Silver'
End;

--Q24.Update attendance status: 
--	present_days >= 25 → Excellent 
--	=20 → Good
--	else Poor 

Update students 
SET Attendance_Status = CASE
WHEN attendance >= 25 Then 'Excellent'
WHEN attendance = 20 Then 'Good'
ELSE 'Poor'
End;

--Q25.Update loan risk: 
--	salary > 80000 → Low Risk 
--	40000 → Medium Risk
--	else High Risk 

update employees
SET Loan_risk = CASE
When salary > 80000 Then 'Low Risk'
When salary = 40000 Then 'Medium Risk'
Else 'High Risk'
End;

--Q26.Update delivery charges: 
--	city = Delhi → 50 
--	Mumbai → 70 
--	else 100 

Update customers
SET Delivery_Charges = CASE
When city = 'Delhi' Then 50
When city = 'Mumbai' Then 70
ELSE 100
End;

--Q27.Update product discount: 
--	Electronics → 20% 
--	Clothing → 15% 
--	Grocery → 5% 

update products
SET discount = case
when category = 'Electronics' Then 20
when category = 'Clothing' Then 15
when category = 'Grocery' Then 5
End ;

--Q28.Update employee shift: 
--	dept = IT → Night 
--	HR → Morning 
--	Others → General 

update employees
set Employee_Shift = case
when department = 'IT' Then 'Night'
when department = 'HR' Then 'Morning'
Else 'General'
End ;

--Q29.Update scholarship: 
--	marks > 90 → Full 
--	80 → Half
--	else None 

update students
set scholarship = case
when marks > 90 Then 'Full'
when marks = 80 Then 'Half'
Else 'None'
End ;

--Q30.Update order priority: 
--	amount > 50000 → High 
--	20000 → Medium
--	else Low 

update orders
SET PRIORITY_LEVEL = CASE
When amount > 50000 Then 'High'
When amount = 20000 Then 'Medium'
Else 'Low'
End ;

--Q31.Increase salary: 
--	Manager → +20% 
--	Team Lead → +10% 
--	Staff → +5% 

Update employees
Set salary = CASE
when designation = 'Manager' Then salary + 0.20
when designation = 'Team Lead' Then salary + 0.10
when designation = 'Staff' Then salary + 0.5
End ;

--Q32.Update stock status: 
--	stock = 0 → Out of Stock 
--	stock < 20 → Low Stock 
--	else Available 

update products
set stock_status = case
when stock = 0 Then 'out of stock'
when stock < 20 Then 'Low stock'
Else 'Available'
End ;

--Q33.Update exam result: 
--	marks >= 40 and attendance >=75 → Pass 
--	else Fail 

update students
set result = case
when marks >= 40 and attendance >= 75 Then 'Pass'
Else 'Fail'
End;

--Q34.Update employee category: 
--	salary > avg salary → Above Average 
--	else Below Average 

update employees
set Employee_Category = case
when salary > (Select Avg(salary) from employees) Then 'Above Average' 
Else 'Below Average'
End ;

--Q35.Update order discount: 
--	first order → 10% 
--	repeat customer → 15% 

update orders
Set Discount = Case
         When customer_id IN (Select customer_id from orders 
                              GROUP BY customer_id 
                              Having count(*) = 1
                              )
                              Then 10
                              Else 15
END ;

--Q35.Update order discount: 
--	first order → 10% 
--	repeat customer → 15% 
--	VIP → 25% 

update orders
set discount = case
when customer_type = 'VIP' Then 25
when customer_id IN (select customer_id from orders
                     Group by customer_id
                     Having count(*) = 1)
                     Then 10
                     Else 15
END ;

--Q36.Update fine: 
--	return delay > 10 days → 500 
--	5 days → 200
--	else 0 

update library
set fine = case
when return_delay > 10 Then 500
when return_delay = 5 Then 200
Else 0
END ;

--Q37.Update seat type: 
--	age > 60 → Senior 
--	age < 12 → Child 
--	else Adult 

update employees 
Set seat_type = case
When age > 60 Then 'Senior'
When age < 12 Then 'Child'
Else 'Adult'
END ;

--Q38.Update leave approval: 
--	leave_days <=2 → Auto Approved 
--	<=5 → Manager Approval 
--	else HR Approval 

update Table_name
when leave_days <=2 Then 'Auto Approved'
when leave_days <=5 Then 'Manager Approval'
Else 'HR Approval'
End ;

--Q39.Update electricity slab: 
--	units <100 → Low 
--	<300 → Medium 
--	else High 

update electricity
set slab = case
when units < 100 Then 'Low'
when units < 300 Then 'Medium'
Else 'High'
End ;

--Q40.Update password strength: 
--	length(password) >=10 → Strong 
--	=6 → Medium
--	else Weak 

update users
set password_strength = case
when len(password) >= 10 Then 'Strong'
when len(password) = 6 Then 'Medium'
Else 'Weak'
End;

--Q41.Update salary = salary + 5000 for employees earning below department average ? 

update employees
set salary = salary + 5000
Where Salary < (select Avg(E2.salary) from employees E2
                Where E2.department = employees.department)
;
--This is called as Co-related subqueries.
--                                  OR (Second Method)   
update employees
set salary = salary + 5000
From employees E
Join (Select department , Avg(salary) AS Avg_Salary 
      from employees 
      Group by department)D
on E.department = D.department
Where E.salary < D.Avg_Salary;

--Q42.Update marks category: 
--	greater than class average → Above Avg 
--	less than average → Below Avg 

update students
set category = case
when marks > (select Avg(marks) from students) Then 'Above avg'
when marks < (select Avg(marks) from students) Then 'Below Avg'
Else 'Average'
End ;

--Q43.Update product price: 
--	top 5 expensive products reduce by 10% 
--	rest unchanged 

update products 
set price = case
when product_id In (select Top 5 product_id from products
                    order by price DESC) Then price * 0.90
                    Else price
End ;

--Q44.Update customer loyalty: 
--	ordered every month in 2025 → Loyal 
--	else Normal 

update customers
set loyalty = CASE
when customer_id IN (select customer_id from orders 
                    where YEAR(order_date) = 2025
                    Group by customer_id
                    Having COUNT(Distinct Month(order_date)) = 12
                    ) Then 'Loyal'
                      Else 'Normal'
END ;

--Q45.Update status: 
--	if no orders placed ever → Inactive 
--	else Active

update customers
set status = case 
when customer_id NOT IN (select Distinct customer_id 
                        from orders) Then 'Inactive'
                                     Else 'Active'
End;

--                         Assignment No - 7 (SELECT + AGGREGATE Functions)

--Q1. Display all employee records using SELECT ?
Select * from employees;

--Q2.Show employee names and salaries only ?
Select emp_name , salary from employees;

--Q3.Find total number of employees using Aggregate functions ?
Select count(*) AS Total_Employees from employees;

--Q4.Find average salary of all employees ? 
Select Avg(salary) AS Avg_Salary from employees;

--Q5.Find highest salary in employees table ?
Select Max(salary) AS Max_Salary from employees;

--Q6.Find lowest salary in employees table ?
Select Min(salary) As Min_Salary from employees;

--Q7.Show youngest employee name and age (if age column exists, otherwise use lowest experience) ? 
Select Top 1 emp_name , age 
from employees 
order by age ;

--Q8.Show oldest employee name and age (or highest experience) ?
Select Top 1 emp_name, age 
from employees
order by age DESC;

--Q9.Find earliest joining date employee name ?
Select Top 1 emp_name , joining_date
from employees
order by joining_date;

--Q10.Find latest joining date employee name ?
Select Top 1 emp_name , joining_date 
from employees
order by joining_date DESC;

--Q11.Find total salary paid to all employees ?
Select emp_name , salary AS Total_Salary from employees;

--Q12.Count employees department-wise ?
Select department , count(*) As Total_Employees
from employees 
Group by department ;

--Q13.Find average salary department-wise ?
Select department , Avg(Salary) As Average_Salary
from employees
Group by department ;

--Q14.Show employees earning above average salary ?
Select emp_name 
from employees
where salary > (select Avg(salary) from employees);

--Q15.Show students scoring above average marks ?
Select student_name from students
Where marks > (select Avg(marks) from students);

--Q16.Show products priced above average product price ?
Select product_name from products
where price > (select Avg(price) from products);

--Q17.Find 23% of total sales amount from orders table ?
Select sum(amount) * 0.23 As Twenty_Three_precent_Sales from orders;

--Q18.Find total amount, then calculate GST @18% ?
Select product_name , price , 
(price * 0.18) AS Gst_Amount ,
price + (price * 0.18) As Final_price 
from products ;
--GST Formula (pice * 0.18) AS GST_Amount
--Final_price (price + (price * 0.18) ) AS Final_Price

--Q19.Show customer names whose purchase is above average purchase ?
Select customer_name from customers
where total_purchase > (select Avg(total_purchase) from customers);

--Q20.Show names whose frequency is 3 or more than 3 times in table ?
Select emp_name , count(*) from employees
Group by emp_name 
Having count(*) >= 3;

--Q21.Find duplicate employee names ?
Select emp_name , count(*)
from employees
Group by emp_name 
Having count(*) > 1;

--Q22.Count how many NULL values in city/location column ?
Select count(*) AS Null_Values from employees
where city IS NULL ;

--Q23.Count NULL joining dates in employees table ?
Select Count(*) As Null_Values from employees 
where joining_date IS NULL ;

--Q24.Count NULL departments ?
Select count(*) As Null_Values from employees
where department IS NULL ;

--Q25.Show employees whose bonus is greater than average bonus ?
Select emp_name 
from employees 
Where bonus > (select Avg(bonus) from employees);

--Q26.Find maximum marks student name ?
Select Top 1 Student_name from students
Where Marks = (Select Max(marks) from students);

--Q27.Find minimum marks student name ?
Select Student_name from students 
where marks = (Select Min(marks) from students);

--Q28.Show second highest salary ?
Select emp_name , salary
from employees 
where salary = (select Max(salary) from employees Where salary < (Select max(salary) from employees));
--                                 OR
-- This is the Dense_Rank() Formula Easiest And Best way 
With Ranked As (
        Select emp_name , salary ,
        DENSE_RANK() over(order by salary DESC) AS Rank from employees
        )
Select emp_name , salary 
from Ranked 
Where Rank = 2;

--Q29.Show third highest marks ?
Select emp_name , salary 
from employees
where salary = (select Max(salary) from employees 
                Where salary < (select Max(salary) from employees 
                where salary < (Select Max(salary) from employees)));
--                          OR(Second Method with Dense_Rank)
With Ranked AS(
               Select emp_name , Salary , 
               Dense_Rank() over(order by salary Desc) As Rnk from employees)
Select emp_name , Salary 
From Ranked
Where Rnk = 3 ;

--Q30.Count total students ?
Select Count(*) AS Total_Students from students ;

--Q31.Find average attendance ?
Select Avg(attendance)As Average_Attendance from students ;

--Q32.Show departments having more than 1 employee ?
Select department ,count(*) AS Total_Employees from employees
Group by department
Having count(department) > 1 ;

--Q33.Find total stock of all products ?
Select sum(stock) As Total_Stock from products;

--Q34.Find average product price by category ?
Select category , Avg(Price) AS Average_Price from products 
Group by category;

--Q35.Show category with highest average price ?
Select Top 1 category , Avg(price) AS Average_Price
from products
Group by category
order by Avg(price) DESC;

--Q36.Show customers with total purchase below average ?
Select customer_name , total_purchase 
from customers
Where total_purchase < (Select Avg(total_purchase) from customers);

--Q37.Find total number of orders ?
Select Count(*) AS Total_order from orders ;

--Q38.Find latest order date ?
select Max(order_date) AS LatestOrder_date from orders;

--Q39.Find earliest order date ?
Select Min(order_date) AS EarliestOrder_date from orders ;

--Q40.Find order amount greater than average order amount ?
Select * from orders
where amount > (select Avg(amount) from orders);

--Q41.Count number of customers city-wise ?
Select city , count(*) AS Customers 
from customers
Group by city ;

--Q42.Show cities having more than 1 customer ?
Select city , count(*) AS City_Count from customers
Group by city 
Having count(*) > 1 ;

--Q43.Find sum of all bonuses ?
Select Sum(bonus) AS Total_Bonus from employees ; 

--Q44.Find average experience of employees ?
Select Avg(experience) AS Average_Experience from employees;

--Q45.Show employees whose experience is above average experience ?
Select emp_name from employees
Where experience > (select Avg(experience) from employees);

--                              Assignment No - 8
--Q1.Add column age in employees table ? 
Alter Table employees
Add age Int ;

--Q2.Add column email in students table ?
Alter Table students 
Add email Varchar(100);

--Q3.Add column phone in customers table ?
Alter Table customers
Add phone INT ;

--Q4.Add column discount in products table ?
Alter Table products 
Add discount INT ;

--Q5.Add column status in orders table ?
Alter Table orders
Add order_status varchar(50);

--Q6.Add column bonus in employees table ?
Alter Table employees
Add bonus Decimal(10,2);

--Q7.Add column address in customers table ?
 Alter Table customers
 Add Address varchar(60);
 
 --Q8.Add column attendance in students table ?
Alter Table students
Add attendance Int ;

--Q9.Add column brand in products table ?
Alter Table products 
Add Brand varchar(30);

--Q10.Add column payment_mode in orders table ?
Alter Table orders
Add payment_mode varchar(50);

--Q11.Change employee name column size to VARCHAR(100) ?
Alter Table employees
Alter column emp_name varchar(100);

--Q12.Modify salary datatype to DECIMAL(12,2) ?
Alter Table employees
Alter column salary DECIMAL(12,2);
-- We have to give (Alter Column) instead of keyword 'Modify'.

--Q13.Change phone column size to VARCHAR(15) ?
Alter Table customers
Alter Column phone Varchar(15);

--Q14.Modify marks datatype to FLOAT ?
Alter Table students 
Alter Column marks FLOAT ;

--Q15.Change city column size to VARCHAR(50) ?
Alter Table employees
Alter Column city VARCHAR(50);

--Q16.Modify product price datatype to DECIMAL(10,2) ?
Alter Table products
Alter Column price DECIMAL(10,2);

--Q17.Change email size to VARCHAR(120) ?
Alter table students
Alter column email varchar(120);

--Q18.Modify attendance datatype to INT ?
Alter Table students
Alter column attendance Int ;

--Q19.Change Status column to VARCHAR(30) ?
Alter Table customers
Alter Column Status Varchar(30) ;

--Q20.Modify bonus datatype to INT ?
Alter Table employees
Alter Column bonus INT ;

--Q21.Rename column emp_name to employee_name ?
Exec sp_rename 'employees.emp_name','employee_name', 'COLUMN';
--This is the Syntax for changing name in SQL SERVER.

-- Meaning of this Syntax is -:

--EXEC (means) Execute a Stored Procedure or Command .
--sp_rename (means) is a built-in SQL Server stored procedure used to rename: Tables , Columns , Indexes , Databases object.
--'employees.emp_name' (means) This tells that to SQL Server that employees is a table name and emp_name is a column name.
--'employee_name' (means) It is the new value that we have to give as a COLUMN name.
--'COLUMN' (means) It tells to the SQL Server that I am renaming a COLUMN Name.

--Q22.Rename Column marks to score ?
Exec SP_rename 'Students.marks' , 'Score' , 'Column' ;

--Q23.Rename column price to product_price ?
EXEC SP_rename 'Products.Price' , 'Product_Price' , 'COLUMN' ;

--Q24.Rename Column city to location ?
exec sp_rename 'employees.city' , 'location' ,'column' ;

--Q25.Rename table students to student_records ?
exec sp_rename 'students' , 'student_records' ;

--Q26.Rename table orders to customer_orders ?
exec sp_rename 'orders' , 'customer_orders' ;

--Q27.Rename table products to inventory ?
exec sp_rename 'products' , 'inventory' ;

--Q28.Rename table customers to client_data ?
exec sp_rename 'customers' , 'client_data' ;

--Q29.Rename column phone to mobile_no ?
exec sp_rename 'client_data.phone' , 'mobile_no' ;

--Q30.Rename column email to student_email ?
Exec sp_rename 'student_records.email' , 'student_email' ;

--Q31.Delete employee whose id = 5 ?
Delete from employees
where emp_id = 5 ;

--Q32.Delete students scoring below 35 ?
Delete from student_records
where score < 35 ;

--Q33.Delete products with stock = 0 ?
Delete from inventory
where stock = 0 ;

--Q34.Delete customers from Delhi ?
Delete from client_data
where city = 'Delhi';

--Q35.Delete orders placed before '2024-01-01' ?
Delete from customer_orders
where order_date < '2024-01-01';

--Q36.Delete employees whose salary < 30000 ?
Delete from employees
where salary < 30000;

--Q37.Delete students with NULL marks ?
Delete from student_records
where score IS NULL ;

--Q38.Delete duplicate employee names keeping one record ?
with CTE as
           (Select * , ROW_NUMBER() 
           over(partition by employee_name order by emp_id) AS RN
           from employees )
Delete from CTE 
Where RN > 1 ;
--Here firstly we have make an Alias of CTE in which we have run a subquery
--That is Select All , Row_Number() which means on the basis of rows number
--And over partition by employees_name and order by emp_id And we have make their Alias AS RN.
--And [ OVER ] is basically a Window Function It tells us that How ROW_NUMBERS() do numbering.
--And [Partition by] means to divide the data into a Groups so that Window function can Actually works better.
--So here Partition by employee_name means that it is Dividing the data into a Groups.
--Partition by mostly use with [ ROW_NUMBER() ] , [ RANK ] , [ SUM ] , [ Avg ] , [ COUNT ]
--In simple language partition by is mostly used for Group-Wise-Calculations.
--And [order by] har group ke andar sorting karta hai.


--39.Delete customers whose purchase < average purchase ?
Delete from client_data
where total_purchase < (select Avg(total_purchase) from client_data);

--Q40.Delete products whose expiry date passed ?
Delete from inventory
where expiry_date < GetDate();

--Q41.Drop column bonus from employees table ?
Alter Table employees
Drop Column bonus

--Q42.Drop column discount from products table ?
Alter Table inventory
Drop column discount;

--Q43.Drop table temp_data ?
Drop Table temp_data ;
-- Isse [temp_data] ki table database me se permanently delete hojayega along with its data.

--Q44.Drop table old_orders ?
Drop Table old_orders;
-- Isse [old_orders] ki table database me se permanently delete hojayega along with its data.

--Q45.Drop entire database practice_db ?
Drop Database practice_db ;

--                                Assignment no - 9 (GROUP BY)
CREATE TABLE Employee_Sales_Data (
EmpID INT,
Name VARCHAR(50),
Department VARCHAR(30),
Designation VARCHAR(30),
City VARCHAR(30),
Age INT,
Salary INT,
ProductCategory VARCHAR(30),
SalesAmount INT,
OrderID INT,
OrderDate DATE,
PaymentMode VARCHAR(20),
Quantity INT,
Branch VARCHAR(20)
);

INSERT INTO Employee_Sales_Data VALUES
(101,'Amit','HR','Manager','Delhi',35,60000,'Electronics',15000,5001,'2024-01-10','UPI',2,'North'),
(102,'Priya','IT','Analyst','Mumbai',28,50000,'Clothing',8000,5002,'2024-01-12','Card',1,'West'),
(103,'Rahul','Sales','Executive','Delhi',30,45000,'Grocery',5000,5003,'2024-01-13','Cash',5,'North'),
(104,'Sneha','IT','Developer','Pune',27,55000,'Electronics',12000,5004,'2024-02-01','Card',1,'West'),
(105,'Neha','HR','Executive','Delhi',32,42000,'Grocery',3000,5005,'2024-02-05','UPI',3,'North'),
(106,'Arjun','Sales','Manager','Mumbai',40,70000,'Furniture',20000,5006,'2024-02-10','Card',2,'West'),
(107,'Karan','IT','Analyst','Pune',29,51000,'Electronics',14000,5007,'2024-03-01','UPI',2,'South'),
(108,'Pooja','Sales','Executive','Delhi',26,43000,'Clothing',7000,5008,'2024-03-05','Cash',1,'North'),
(109,'Riya','HR','Analyst','Mumbai',31,47000,'Grocery',4000,5009,'2024-03-12','Card',4,'West'),
(110,'Vivek','IT','Manager','Pune',38,75000,'Furniture',25000,5010,'2024-03-18','UPI',1,'South');

--Q1.Write a query to count total employees in each department ?
Select department , count(*) AS Total_employees from Employee_Sales_Data
Group by department ;

--Q2.Find the average salary of employees department wise ?
Select department , Avg(salary) As Average_Salary from Employee_Sales_Data
Group by department;

--Q3.Display the highest salary in each department ?
Select department , Max(salary) As Highest_Salary from Employee_Sales_Data
Group by department ;

--Q4.Show the minimum salary for every job role ?
Select designation , Min(Salary) As Minimum_Salary from Employee_Sales_Data
Group by designation ;

--Q5.Count how many customers belong to each city ?
select city , count(*) AS Total_Customers from Employee_Sales_Data
Group by city ;

--Q6.Find total sales amount for each product category ?
select ProductCategory , Sum(SalesAmount) AS Total_Sales from Employee_Sales_Data
Group by ProductCategory;

--Q7.Display number of orders placed by each customer ?
Select Name , count(OrderID) As Total_orders from Employee_Sales_Data
Group by Name  ;

--Q8.Show total revenue generated each month using GROUP BY ?
Select Month(orderdate) AS Month , Sum(SalesAmount) AS Total_revenue from Employee_Sales_Data
Group by Month(OrderDate) ;

--Q9.Find departments having more than 10 employees using HAVING ?
Select Department , count(*) AS Employees from Employee_Sales_Data
Group by Department
Having count(*) > 10 ;

--Q10.Show cities where average customer age is above 30 ?
select city , Avg(age) AS Average_Age from Employee_Sales_Data
Group by city 
Having Avg(age) > 30;

--Q11.Count number of students in each course ?
Select course , count(*) from Employee_Sales_Data
Group by course ;

--Q12.Find sum of salaries by department and designation together ?
Select Department , Designation , Sum(Salary) AS Total_Salary 
from Employee_Sales_Data
Group by Department , Designation ;

--Q13.Display product category with highest total sales ?
Select ProductCategory , Max(SalesAmount) AS Total_Sales 
from Employee_Sales_Data
Group by ProductCategory 
Order by Total_Sales DESC;

--Q14.Count how many times each payment mode was used ?
Select PaymentMode , count(*) AS Total_Times 
from Employee_Sales_Data
Group by PaymentMode ;

--Q15.Find customers who placed more than 5 orders ?
Select Name , Count(OrderID) AS Order_Placed 
from Employee_Sales_Data
Group by Name 
Having Count(OrderID) > 5 ;

--Q16.Show total quantity sold for each product ?
Select ProductCategory , SUM(Quantity) AS Total_Quantity 
from Employee_Sales_Data
Group by ProductCategory ;

--Q17.Find branch-wise total employees and average salary ?
Select Branch , Count(*) AS Total_Employees , Avg(Salary) AS Average_Salary
from Employee_Sales_Data
Group by Branch ;

--Q18.Count employees hired each year ?
Select Year(OrderDate) AS Each_Year , Count(*) AS Total_Employees
from Employee_Sales_Data
Group by Year(OrderDate);

--Q19.Show day-wise total orders from an orders table ?
Select DAY(OrderDate) AS Days , Count(OrderID) AS Total_orders 
from Employee_Sales_Data
Group by DAY(OrderDate);

--Q20.Find duplicate names in employee table using GROUP BY ?
Select Name , Count(*)AS Duplicate_Names 
from Employee_Sales_Data
Group by Name 
Having Count(*) > 1 ;
