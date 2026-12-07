# section 1
CREATE DATABASE BankDB;
SHOW DATABASES;
USE BankDB;
CREATE DATABASE BankPractice;
DROP DATABASE BankPractice;

#section 2
CREATE TABLE Customers(
customer_id INT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15) UNIQUE,
city VARCHAR(50),
dob date
);

CREATE TABLE Branches(
branch_id INT PRIMARY KEY,
branch_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL,
ifsc_code VARCHAR(20) UNIQUE
);

CREATE TABLE Accounts(
account_id INT PRIMARY KEY,
account_type VARCHAR(30) NOT NULL,
balance DECIMAL(12,2) DEFAULT 0,
opening_date DATE NOT NULL,
customer_id INT,
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
branch_id INT,
FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Transactions(
transaction_id INT PRIMARY KEY,
transaction_type VARCHAR(20) NOT NULL,
amount DECIMAL(12,2) NOT NULL,
transaction_date DATETIME NOT NULL,
account_id INT,
FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

CREATE TABLE Loans(
loan_id INT PRIMARY KEY,
loan_type VARCHAR(50) NOT NULL,
loan_amount DECIMAL(12,2) NOT NULL,
interest_rate DECIMAL(5,2) NOT NULL,
customer_id INT,
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


#section 3
ALTER TABLE Customers ADD COLUMN gender VARCHAR(50);

ALTER TABLE Customers ADD COLUMN address VARCHAR(50);

ALTER TABLE Customers MODIFY phone VARCHAR(20);

ALTER TABLE Accounts ADD account_status VARCHAR(50) DEFAULT 'Active';

ALTER TABLE Accounts ADD nominee_name VARCHAR(50);

ALTER TABLE Accounts MODIFY balance DECIMAL(15,2);

ALTER TABLE Customers DROP COLUMN gender;

#section 4
CREATE TABLE Temporary_Accounts(
account_id INT,
account_holder VARCHAR(50),
balance DECIMAL(12,2)
);

INSERT INTO Temporary_Accounts
VALUES(101,'Rahul',54329.98),
(102,'Shreya',5577.00),
(103,'Shruti',3456.87);

TRUNCATE TABLE Temporary_Accounts;

DROP TABLE Temporary_Accounts;








 





