use mydb;

-- 1) Statement to create the Contact table 
-- Company Table
CREATE TABLE Company (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10)
);

-- Contact Table
CREATE TABLE Contact (
    ContactID INT PRIMARY KEY,
    CompanyID INT,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10),
    IsMain BOOLEAN,
    Email VARCHAR(45),
    Phone VARCHAR(12),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);


-- 2) Statement to create the Employee table 
-- Employee Table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Salary DECIMAL(10,2),
    HireDate DATE,
    JobTitle VARCHAR(25),
    Email VARCHAR(45),
    Phone VARCHAR(12)
);

-- ContactEmployee Table (Bridge Table)
CREATE TABLE ContactEmployee (
    ContactEmployeeID INT PRIMARY KEY,
    ContactID INT,
    EmployeeID INT,
    ContactDate DATE,
    Description VARCHAR(100),
    FOREIGN KEY (ContactID) REFERENCES Contact(ContactID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- Inserting record into Company Table
INSERT INTO Company VALUES
(1,'TCS','Street1','Mumbai','MH','400001'),
(2,'Infosys','Street2','Bangalore','KA','560001'),
(3,'Wipro','Street3','Hyderabad','TS','500001'),
(4,'HCL','Street4','Noida','UP','201301'),
(5,'TechM','Street5','Pune','MH','411001'),
(6,'Capgemini','Street6','Chennai','TN','600001'),
(7,'Cognizant','Street7','Kolkata','WB','700001'),
(8,'IBM','Street8','Delhi','DL','110001'),
(9,'Accenture','Street9','Gurgaon','HR','122001'),
(10,'Oracle','Street10','Ahmedabad','GJ','380001');
select * from company;

-- Inserting record into Contact Table
INSERT INTO Contact VALUES
(1,1,'Amit','Shah','S1','Mumbai','MH','400001',1,'amit@mail.com','9991110001'),
(2,2,'Rahul','Verma','S2','Bangalore','KA','560001',1,'rahul@mail.com','9991110002'),
(3,3,'Neha','Singh','S3','Hyderabad','TS','500001',0,'neha@mail.com','9991110003'),
(4,4,'Priya','Mehta','S4','Noida','UP','201301',1,'priya@mail.com','9991110004'),
(5,5,'Rohit','Sharma','S5','Pune','MH','411001',0,'rohit@mail.com','9991110005'),
(6,6,'Anjali','Patel','S6','Chennai','TN','600001',1,'anjali@mail.com','9991110006'),
(7,7,'Karan','Malhotra','S7','Kolkata','WB','700001',0,'karan@mail.com','9991110007'),
(8,8,'Sneha','Reddy','S8','Delhi','DL','110001',1,'sneha@mail.com','9991110008'),
(9,9,'Vikas','Yadav','S9','Gurgaon','HR','122001',0,'vikas@mail.com','9991110009'),
(10,10,'Pooja','Kapoor','S10','Ahmedabad','GJ','380001',1,'pooja@mail.com','9991110010');
select * from contact;

-- Inserting record into Employee Table
INSERT INTO Employee VALUES
(1,'John','Doe',50000,'2022-01-01','Manager','john@mail.com','8881110001'),
(2,'Jane','Smith',45000,'2022-02-01','Analyst','jane@mail.com','8881110002'),
(3,'Mike','Brown',40000,'2022-03-01','Developer','mike@mail.com','8881110003'),
(4,'Sara','Wilson',42000,'2022-04-01','HR','sara@mail.com','8881110004'),
(5,'David','Lee',48000,'2022-05-01','Lead','david@mail.com','8881110005'),
(6,'Chris','Evans',52000,'2022-06-01','Manager','chris@mail.com','8881110006'),
(7,'Emma','Stone',47000,'2022-07-01','Analyst','emma@mail.com','8881110007'),
(8,'Robert','Downey',55000,'2022-08-01','Director','robert@mail.com','8881110008'),
(9,'Scarlett','Johansson',53000,'2022-09-01','Consultant','scarlett@mail.com','8881110009'),
(10,'Tom','Holland',39000,'2022-10-01','Intern','tom@mail.com','8881110010');
select * from Employee;

-- 3) Statement to create the ContactEmployee table 
-- Inserting record into ContactEmployee
INSERT INTO ContactEmployee VALUES
(1,1,1,'2023-01-01','Meeting'),
(2,2,2,'2023-01-02','Call'),
(3,3,3,'2023-01-03','Email'),
(4,4,4,'2023-01-04','Discussion'),
(5,5,5,'2023-01-05','Support'),
(6,6,6,'2023-01-06','Demo'),
(7,7,7,'2023-01-07','Follow-up'),
(8,8,8,'2023-01-08','Presentation'),
(9,9,9,'2023-01-09','Review'),
(10,10,10,'2023-01-10','Closure');

-- 4) In the Employee table, the statement that changes Tom Holland’s phone number to 215-555-8800
update Employee
set phone = '215-555-8800'
where Firstname = 'Tom';

-- 5) In the Company table, the statement that changes the name of “Urban Outfitters, Inc.” to “Urban Outfitters” . 
insert into Company
values (11,"Urban Outfitters, Inc","Street2","Pune","MH","500002");

update company
set CompanyName = "Urban Outfitters"
where CompanyName = "Urban Outfitters, Inc";
select * from company;

-- 6) In ContactEmployee table, the statement that removes John Doe’s contact event with Jane Smith(one statement).
DELETE ce
FROM ContactEmployee ce
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Employee e ON ce.EmployeeID = e.EmployeeID
WHERE c.FirstName = 'Jane' AND c.LastName = 'Smith' AND e.FirstName = 'John' AND e.LastName = 'Doe';

/* 7) Write the SQL SELECT query that displays the names of the employees that
have contacted Mike Brown (one statement). Run the SQL SELECT query in
MySQL Workbench. Copy the results below as well.  */
SELECT DISTINCT 
    CONCAT(e.FirstName, ' ', e.LastName) AS Employee_Name
FROM ContactEmployee ce
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Employee e ON ce.EmployeeID = e.EmployeeID
WHERE c.FirstName = 'Mike'
  AND c.LastName = 'Brown';
  
-- 8) What is the significance of “%” and “_” operators in the LIKE statement? 
-- Ans: In SQL LIKE, % matches any number of characters (including zero), while _ matches exactly one character.

-- 9) Explain normalization in the context of databases. 
/* Ans: Normalization is the process of organizing a 
        database into structured tables to reduce redundancy 
        and improve data integrity by using primary key and forein key. */
        
-- 10) What does a join in MySQL mean? 
/* Ans: A JOIN in MySQL is used to combine data
        from two or more tables based on a related column (usually primary key) to retrieve meaningful results. */
-- 11) What do you understand about DDL, DCL, and DML in MySQL? 
/* DDL (Data Definition Language): Used to define or modify database structure (e.g., CREATE, ALTER, DROP)
   DML (Data Manipulation Language): Used to manage data inside tables (e.g., INSERT, UPDATE, DELETE)
   DCL (Data Control Language): Used to control access/permissions (e.g., GRANT, REVOKE) */

/* 12) What is the role of the MySQL JOIN clause in a query, and what are some
	   common types of joins? */
/* Ans: The JOIN clause in MySQL is used to combine rows from two or more tables based on 
		a related column, allowing you to retrieve meaningful data from multiple tables in a single query.
Common types of JOINs:
	INNER JOIN → returns matching records from both tables
	LEFT JOIN (LEFT OUTER JOIN) → returns all records from left table + matched from right
	RIGHT JOIN (RIGHT OUTER JOIN) → returns all records from right table + matched from left
	CROSS JOIN → returns all possible combinations (Cartesian product) */