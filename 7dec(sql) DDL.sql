USE Practice;

CREATE TABLE Customer(
Customer_id INT PRIMARY KEY,
Customer_Name VARCHAR(100) NOT NULL,
City VARCHAR(100) NOT NULL
);

RENAME TABLE Customer TO Customers;

ALTER TABLE Customers ADD Phone_NO BIGINT;

INSERT INTO Customers
VALUES(11,'Sakshi Deshmukh','Pune'),
(12,'Vaibhav More','Mumbai'),
(13,'Shruti Jadhav','Nashik'),
(14,'Bhakti Sawant','Beed'),
(15,'Arnav Waje','Bhosari');

SELECT * FROM Customers;


CREATE TABLE Branch(
Branch_ID INT PRIMARY KEY,
Branch_Name VARCHAR(100) NOT NULL,
Address VARCHAR(50)
);

INSERT INTO Branch
VALUES(101,'Pune Branch','Pune'),
(102,'Mumbai Branch','Mumbai'), 
(103,'Nashik Branch','Nashik'),
(104,'Delhi Branch','Delhi'),
(105,'Bhosari Branch','Bhosari');

SELECT * FROM Branch;

CREATE TABLE Account(
Account_ID INT PRIMARY KEY,
Account_Type VARCHAR(20),
Balance DECIMAL(10,2),
Branch_Id INT,FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);

INSERT INTO Account
VALUES(01,'Savings',2345.12,101),
(02,'Current',2000.31,102),
(03,'Current',1500.56,103),
(04,'Savings',23456.76,104),
(05,'Current',2313.00,105);

SELECT * FROM Account;


CREATE TABLE Loan(
Loan_ID INT PRIMARY KEY,
Loan_type VARCHAR(20) NOT NULL,
Customer_ID INT,FOREIGN KEY (Customer_Id) REFERENCES Customer(Customer_ID)
);

INSERT INTO Loan
VALUES(201,'Home Loan',11),
(202,'Car Loan',12),
(203,'Personal Loan',13),
(204,'Land Loan',14),
(205,'Car Loan',15);
DROP TABLE Loan;
TRUNCATE TABLE Loan;

SELECT * FROM Loan;


