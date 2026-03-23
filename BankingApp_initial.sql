-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-06-14 22:02:06.653

-- foreign keys
ALTER TABLE Account
    DROP CONSTRAINT Account_Branch;

ALTER TABLE Branch
    DROP CONSTRAINT Branch_Address;

ALTER TABLE Card
    DROP CONSTRAINT Card_CustomerAccount;

ALTER TABLE CustomerAccount
    DROP CONSTRAINT CustomerAccount_Account;

ALTER TABLE CustomerAccount
    DROP CONSTRAINT CustomerAccount_Customer;

ALTER TABLE CustomerAddr
    DROP CONSTRAINT CustomerAddr_Address;

ALTER TABLE CustomerAddr
    DROP CONSTRAINT CustomerAddr_Customer;

ALTER TABLE EmpAddr
    DROP CONSTRAINT EmpAddr_Address;

ALTER TABLE EmpAddr
    DROP CONSTRAINT EmpAddr_Employee;

ALTER TABLE Employee
    DROP CONSTRAINT Employee_Branch;

ALTER TABLE Loan
    DROP CONSTRAINT Loan_Customer;

ALTER TABLE Transaction
    DROP CONSTRAINT Transaction_Account;

ALTER TABLE Transaction
    DROP CONSTRAINT Transaction_Account2;

-- tables
DROP TABLE Account;

DROP TABLE Address;

DROP TABLE Branch;

DROP TABLE Card;

DROP TABLE Customer;

DROP TABLE CustomerAccount;

DROP TABLE CustomerAddr;

DROP TABLE EmpAddr;

DROP TABLE Employee;

DROP TABLE Loan;

DROP TABLE Services;

DROP TABLE Transaction;

-- End of file.

------------------| * CREATE SCRIPT * |------------------

-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-06-14 22:02:06.653

-- tables
-- Table: Account
CREATE TABLE Account (
    ID integer  NOT NULL,
    AccountNo varchar2(20)  NOT NULL,
    AccountType varchar2(35)  NOT NULL,
    Balance number(16,2)  NOT NULL,
    Branch_ID integer  NOT NULL,
    CONSTRAINT Account_pk PRIMARY KEY (ID)
) ;

-- Table: Address
CREATE TABLE Address (
    ID integer  NOT NULL,
    Street varchar2(30)  NOT NULL,
    No integer  NOT NULL,
    Suite integer  NULL,
    City varchar2(20)  NOT NULL,
    Province varchar2(20)  NOT NULL,
    PostCode varchar2(8)  NOT NULL,
    Country varchar2(35)  NOT NULL,
    CONSTRAINT Address_pk PRIMARY KEY (ID)
) ;

-- Table: Branch
CREATE TABLE Branch (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    Address_ID integer  NOT NULL,
    PhoneNumber varchar2(14)  NOT NULL,
    CONSTRAINT Branch_pk PRIMARY KEY (ID)
) ;

-- Table: Card
CREATE TABLE Card (
    ID integer  NOT NULL,
    Customer_ID integer  NOT NULL,
    Account_ID integer  NOT NULL,
    CardNumber varchar2(19)  NOT NULL,
    CardType varchar2(30)  NOT NULL,
    Network varchar2(14)  NOT NULL,
    ExpiryDate date  NOT NULL,
    CID varchar2(4)  NULL,
    CVV varchar2(3)  NOT NULL,
    CONSTRAINT Card_pk PRIMARY KEY (ID)
) ;

-- Table: Customer
CREATE TABLE Customer (
    ID integer  NOT NULL,
    FirstName varchar2(35)  NOT NULL,
    LastName varchar2(35)  NOT NULL,
    DateOfBirth date  NOT NULL,
    Email varchar2(75)  NOT NULL,
    PhoneNumber varchar2(14)  NOT NULL,
    CONSTRAINT Customer_pk PRIMARY KEY (ID)
) ;

-- Table: CustomerAccount
CREATE TABLE CustomerAccount (
    Customer_ID integer  NOT NULL,
    Account_ID integer  NOT NULL,
    CONSTRAINT CustomerAccount_pk PRIMARY KEY (Customer_ID,Account_ID)
) ;

-- Table: CustomerAddr
CREATE TABLE CustomerAddr (
    Address_ID integer  NOT NULL,
    Customer_ID integer  NOT NULL,
    CONSTRAINT CustomerAddr_pk PRIMARY KEY (Address_ID,Customer_ID)
) ;

-- Table: EmpAddr
CREATE TABLE EmpAddr (
    Address_ID integer  NOT NULL,
    Employee_ID integer  NOT NULL,
    CONSTRAINT EmpAddr_pk PRIMARY KEY (Address_ID,Employee_ID)
) ;

-- Table: Employee
CREATE TABLE Employee (
    ID integer  NOT NULL,
    FirstName varchar2(35)  NOT NULL,
    LastName varchar2(35)  NOT NULL,
    Position varchar2(50)  NOT NULL,
    Branch_ID integer  NOT NULL,
    PhoneNumber varchar2(14)  NOT NULL,
    Email varchar2(75)  NOT NULL,
    HireDate date  NOT NULL,
    Salary number(10,2)  NOT NULL,
    CONSTRAINT Employee_pk PRIMARY KEY (ID)
) ;

-- Table: Loan
CREATE TABLE Loan (
    ID integer  NOT NULL,
    LoanAmount number(16,2)  NOT NULL,
    LoanType varchar2(35)  NOT NULL,
    InterestRate number(5,2)  NOT NULL,
    LoanTerm integer  NOT NULL,
    StartDate date  NOT NULL,
    Customer_ID integer  NOT NULL,
    CONSTRAINT Loan_pk PRIMARY KEY (ID)
) ;

-- Table: Services
CREATE TABLE Services (
    ID integer  NOT NULL,
    ServiceName varchar2(50)  NOT NULL,
    ServiceDesc varchar2(150)  NOT NULL,
    CONSTRAINT Services_pk PRIMARY KEY (ID)
) ;

-- Table: Transaction
CREATE TABLE Transaction (
    ID integer  NOT NULL,
    Account_ID integer  NOT NULL,
    TransferTo integer  NULL,
    TransactionDate date  NOT NULL,
    Amount number(16,2)  NOT NULL,
    TransactionType varchar2(20)  NOT NULL,
    Description varchar2(150)  NOT NULL,
    CONSTRAINT Transaction_pk PRIMARY KEY (ID)
) ;

-- foreign keys
-- Reference: Account_Branch (table: Account)
ALTER TABLE Account ADD CONSTRAINT Account_Branch
    FOREIGN KEY (Branch_ID)
    REFERENCES Branch (ID);

-- Reference: Branch_Address (table: Branch)
ALTER TABLE Branch ADD CONSTRAINT Branch_Address
    FOREIGN KEY (Address_ID)
    REFERENCES Address (ID);

-- Reference: Card_CustomerAccount (table: Card)
ALTER TABLE Card ADD CONSTRAINT Card_CustomerAccount
    FOREIGN KEY (Customer_ID,Account_ID)
    REFERENCES CustomerAccount (Customer_ID,Account_ID);

-- Reference: CustomerAccount_Account (table: CustomerAccount)
ALTER TABLE CustomerAccount ADD CONSTRAINT CustomerAccount_Account
    FOREIGN KEY (Account_ID)
    REFERENCES Account (ID);

-- Reference: CustomerAccount_Customer (table: CustomerAccount)
ALTER TABLE CustomerAccount ADD CONSTRAINT CustomerAccount_Customer
    FOREIGN KEY (Customer_ID)
    REFERENCES Customer (ID);

-- Reference: CustomerAddr_Address (table: CustomerAddr)
ALTER TABLE CustomerAddr ADD CONSTRAINT CustomerAddr_Address
    FOREIGN KEY (Address_ID)
    REFERENCES Address (ID);

-- Reference: CustomerAddr_Customer (table: CustomerAddr)
ALTER TABLE CustomerAddr ADD CONSTRAINT CustomerAddr_Customer
    FOREIGN KEY (Customer_ID)
    REFERENCES Customer (ID);

-- Reference: EmpAddr_Address (table: EmpAddr)
ALTER TABLE EmpAddr ADD CONSTRAINT EmpAddr_Address
    FOREIGN KEY (Address_ID)
    REFERENCES Address (ID);

-- Reference: EmpAddr_Employee (table: EmpAddr)
ALTER TABLE EmpAddr ADD CONSTRAINT EmpAddr_Employee
    FOREIGN KEY (Employee_ID)
    REFERENCES Employee (ID);

-- Reference: Employee_Branch (table: Employee)
ALTER TABLE Employee ADD CONSTRAINT Employee_Branch
    FOREIGN KEY (Branch_ID)
    REFERENCES Branch (ID);

-- Reference: Loan_Customer (table: Loan)
ALTER TABLE Loan ADD CONSTRAINT Loan_Customer
    FOREIGN KEY (Customer_ID)
    REFERENCES Customer (ID);

-- Reference: Transaction_Account (table: Transaction)
ALTER TABLE Transaction ADD CONSTRAINT Transaction_Account
    FOREIGN KEY (Account_ID)
    REFERENCES Account (ID);

-- Reference: Transaction_Account2 (table: Transaction)
ALTER TABLE Transaction ADD CONSTRAINT Transaction_Account2
    FOREIGN KEY (TransferTo)
    REFERENCES Account (ID);

-- End of file.

------------------| * DUMMY DATA * |------------------

-- Sample data for Account
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (1, 'ACC001', 'Savings', 25000.00, 1);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (2, 'ACC002', 'Checking', 1500.00, 2);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (3, 'ACC003', 'Business', 2000.00, 3);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (4, 'ACC004', 'Savings', 250.00, 4);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (5, 'ACC004', 'Savings', 500.00, 5);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (6, 'ACC004', 'Savings', 10.00, 6);

-- Sample data for Address
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (1, 'Main St', 123, NULL, 'Springfield', 'IL', '62701', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (2, 'Maple St', 101, 202, 'Magnolia', 'Southeast', '80201', 'Fiore');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (3, 'Pine St', 789, NULL, 'Nameless Village', 'East City', '43201', 'Amestria');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (4, 'Oak St', 456, 101, 'Shiganshina', 'Wall Maria', '68501', 'Eldia');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (5, 'Acacia St', 456, 101, 'Stohess', 'Wall Sheena', '48501', 'Eldia');

-- Sample data for Branch
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (1, 'Downtown Branch', 1, '123-456-7890');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (2, 'Uptown Branch', 2, '234-567-8901');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (3, 'Eastside Branch', 3, '345-678-9012');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (4, 'Southside Branch', 4, '456-789-0123');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (5, 'Capital Branch', 5, '456-789-0123');

-- Sample data for Card
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (1, 1, 1, '1111-2222-3333-4444', 'Debit', 'Visa', TO_DATE('2025-12-31', 'YYYY-MM-DD'), NULL, '123');
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (2, 2, 2, '5555-6666-7777-8888', 'Credit', 'MasterCard', TO_DATE('2024-11-30', 'YYYY-MM-DD'), NULL, '456');
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (3, 3, 3, '9999-0000-1111-2222', 'Credit', 'AmEx', TO_DATE('2026-10-31', 'YYYY-MM-DD'), '9012', '789');
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (4, 4, 4, '3333-4444-5555-6666', 'Credit', 'Discover', TO_DATE('2025-09-30', 'YYYY-MM-DD'), NULL, '012');

-- Sample data for Customer
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (1, 'Frieda', 'Reiss', TO_DATE('829-02-20', 'YYYY-MM-DD'), 'megamisama@eldia.gov.tr', '555-454-5678');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (2, 'Annie', 'Leonhardt', TO_DATE('834-02-20', 'YYYY-MM-DD'), 'aleonhardt@warriors.marley.mil', '555-234-5678');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (3, 'Riza', 'Hawkeye', TO_DATE('1890-03-25', 'YYYY-MM-DD'), 'hawkeye@statealchemists.gov', '555-345-6789');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (4, 'Winry', 'Rockbell', TO_DATE('1897-04-30', 'YYYY-MM-DD'), 'petrolhead@coldmail.com', '555-456-7890');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (5, 'Erza', 'Scarlett', TO_DATE('767-01-15', 'YYYY-MM-DD'), 'misstitania@fairytail.org', '555-321-4567');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (6, 'Grey', 'Fullbuster', TO_DATE('766-01-15', 'YYYY-MM-DD'), 'grey-sama@fairytail.org', '555-123-4567');

-- Sample data for CustomerAccount
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (1, 1);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (2, 2);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (3, 3);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (4, 4);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (5, 5);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (6, 6);

-- Sample data for CustomerAddr
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (1, 5);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (2, 5);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (3, 3);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (4, 3);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (5, 2);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (6, 2);

-- Sample data for EmpAddr
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (1, 1);
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (2, 2);
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (3, 3);
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (4, 4);

-- Sample data for Employee
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (1, 'Alice', 'Johnson', 'Manager', 1, '555-111-2222', 'alice.johnson@example.com', TO_DATE('2010-05-15', 'YYYY-MM-DD'), 80000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (2, 'Bob', 'Williams', 'Account Representative', 2, '555-222-3333', 'bob.williams@example.com', TO_DATE('2015-06-20', 'YYYY-MM-DD'), 45000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (3, 'Charlie', 'Brown', 'Teller', 3, '555-333-4444', 'charlie.brown@example.com', TO_DATE('2018-07-25', 'YYYY-MM-DD'), 35000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (4, 'Diana', 'Prince', 'Security', 4, '555-444-5555', 'diana.prince@example.com', TO_DATE('2020-08-30', 'YYYY-MM-DD'), 40000.00);

-- Sample data for Loan
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (1, 10000.00, 'Personal', 5.5, 36, TO_DATE('2022-01-01', 'YYYY-MM-DD'), 1);
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (2, 20000.00, 'Auto', 3.9, 60, TO_DATE('2021-05-15', 'YYYY-MM-DD'), 2);
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (3, 50000.00, 'Mortgage', 4.2, 120, TO_DATE('2020-07-20', 'YYYY-MM-DD'), 3);
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (4, 15000.00, 'Education', 6.0, 48, TO_DATE('2023-09-10', 'YYYY-MM-DD'), 4);

-- Sample data for Services
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (1, 'Online Banking', 'Access to online banking services');
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (2, 'Mobile Banking', 'Access to mobile banking app');
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (3, 'Loan Application', 'Apply for loans online');
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (4, 'Credit Card Services', '

Manage your credit card services');

-- Sample data for Transaction
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (1, 1, 2, TO_DATE('2024-06-01', 'YYYY-MM-DD'), 150.00, 'Transfer', 'Transfer to Checking Account');
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (2, 2, 1, TO_DATE('2024-06-05', 'YYYY-MM-DD'), 200.00, 'Transfer', 'Transfer to Savings Account');
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (3, 3, NULL, TO_DATE('2024-06-10', 'YYYY-MM-DD'), 500.00, 'Deposit', 'Freelance payment');
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (4, 4, NULL, TO_DATE('2024-06-15', 'YYYY-MM-DD'), 100.00, 'Withdrawal', 'Grocery shopping');











------------------| * DUMMY DATA * |------------------

-- Sample data for Account
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (1, 'ACC001', 'Savings', 5000.00, 1);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (2, 'ACC002', 'Checking', 1500.00, 2);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (3, 'ACC003', 'Business', 25000.00, 3);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (4, 'ACC004', 'Savings', 8000.00, 4);

-- Sample data for Address
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (1, 'Main St', 123, NULL, 'Springfield', 'IL', '62701', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (2, 'Oak St', 456, 101, 'Lincoln', 'NE', '68501', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (3, 'Pine St', 789, NULL, 'Columbus', 'OH', '43201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (4, 'Maple St', 101, 202, 'Denver', 'CO', '80201', 'USA');

-- Sample data for Branch
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (1, 'Downtown Branch', 1, '123-456-7890');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (2, 'Uptown Branch', 2, '234-567-8901');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (3, 'Westside Branch', 3, '345-678-9012');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (4, 'Eastside Branch', 4, '456-789-0123');

-- Sample data for Card
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (1, 1, 1, '1111-2222-3333-4444', 'Debit', 'Visa', TO_DATE('2025-12-31', 'YYYY-MM-DD'), NULL, '123');
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (2, 2, 2, '5555-6666-7777-8888', 'Credit', 'MasterCard', TO_DATE('2024-11-30', 'YYYY-MM-DD'), NULL, '456');
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (3, 3, 3, '9999-0000-1111-2222', 'Credit', 'AmEx', TO_DATE('2026-10-31', 'YYYY-MM-DD'), '9012', '789');
INSERT INTO Card (ID, Customer_ID, Account_ID, CardNumber, CardType, Network, ExpiryDate, CID, CVV) VALUES (4, 4, 4, '3333-4444-5555-6666', 'Credit', 'Discover', TO_DATE('2025-09-30', 'YYYY-MM-DD'), NULL, '012');

-- Sample data for Customer
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (1, 'John', 'Doe', TO_DATE('1980-01-15', 'YYYY-MM-DD'), 'john.doe@example.com', '555-123-4567');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (2, 'Jane', 'Smith', TO_DATE('1990-02-20', 'YYYY-MM-DD'), 'jane.smith@example.com', '555-234-5678');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (3, 'Jim', 'Beam', TO_DATE('1975-03-25', 'YYYY-MM-DD'), 'jim.beam@example.com', '555-345-6789');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (4, 'Jill', 'Valentine', TO_DATE('1985-04-30', 'YYYY-MM-DD'), 'jill.valentine@example.com', '555-456-7890');

-- Sample data for CustomerAccount
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (1, 1);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (2, 2);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (3, 3);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (4, 4);

-- Sample data for CustomerAddr
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (1, 1);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (2, 2);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (3, 3);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (4, 4);

-- Sample data for EmpAddr
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (1, 1);
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (2, 2);
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (3, 3);
INSERT INTO EmpAddr (Address_ID, Employee_ID) VALUES (4, 4);

-- Sample data for Employee
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (1, 'Alice', 'Johnson', 'Manager', 1, '555-111-2222', 'alice.johnson@example.com', TO_DATE('2010-05-15', 'YYYY-MM-DD'), 80000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (2, 'Bob', 'Williams', 'Clerk', 2, '555-222-3333', 'bob.williams@example.com', TO_DATE('2015-06-20', 'YYYY-MM-DD'), 45000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (3, 'Charlie', 'Brown', 'Teller', 3, '555-333-4444', 'charlie.brown@example.com', TO_DATE('2018-07-25', 'YYYY-MM-DD'), 35000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (4, 'Diana', 'Prince', 'Security', 4, '555-444-5555', 'diana.prince@example.com', TO_DATE('2020-08-30', 'YYYY-MM-DD'), 40000.00);

-- Sample data for Loan
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (1, 10000.00, 'Personal', 5.5, 36, TO_DATE('2022-01-01', 'YYYY-MM-DD'), 1);
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (2, 20000.00, 'Auto', 3.9, 60, TO_DATE('2021-05-15', 'YYYY-MM-DD'), 2);
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (3, 50000.00, 'Mortgage', 4.2, 120, TO_DATE('2020-07-20', 'YYYY-MM-DD'), 3);
INSERT INTO Loan (ID, LoanAmount, LoanType, InterestRate, LoanTerm, StartDate, Customer_ID) VALUES (4, 15000.00, 'Education', 6.0, 48, TO_DATE('2023-09-10', 'YYYY-MM-DD'), 4);

-- Sample data for Services
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (1, 'Online Banking', 'Access to online banking services');
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (2, 'Mobile Banking', 'Access to mobile banking app');
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (3, 'Loan Application', 'Apply for loans online');
INSERT INTO Services (ID, ServiceName, ServiceDesc) VALUES (4, 'Credit Card Services', '

Manage your credit card services');

-- Sample data for Transaction
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (1, 1, 2, TO_DATE('2024-06-01', 'YYYY-MM-DD'), 150.00, 'Transfer', 'Transfer to Checking Account');
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (2, 2, 1, TO_DATE('2024-06-05', 'YYYY-MM-DD'), 200.00, 'Transfer', 'Transfer to Savings Account');
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (3, 3, NULL, TO_DATE('2024-06-10', 'YYYY-MM-DD'), 500.00, 'Deposit', 'Freelance payment');
INSERT INTO Transaction (ID, Account_ID, TransferTo, TransactionDate, Amount, TransactionType, Description) VALUES (4, 4, NULL, TO_DATE('2024-06-15', 'YYYY-MM-DD'), 100.00, 'Withdrawal', 'Grocery shopping');

------------------| * DUMMY DATA * |------------------

-- Insert sample data into Address table
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (1, 'Broadway', 123, NULL, 'New York', 'NY', '10001', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (2, 'Main St', 456, 7, 'Los Angeles', 'CA', '90001', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (3, 'High St', 789, NULL, 'San Francisco', 'CA', '94101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (4, 'Wall St', 101, NULL, 'New York', 'NY', '10005', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (5, 'Elm St', 12, NULL, 'Boston', 'MA', '02108', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (6, 'Oak St', 34, 8, 'Chicago', 'IL', '60601', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (7, 'Pine St', 56, NULL, 'Houston', 'TX', '77001', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (8, 'Maple St', 78, NULL, 'Miami', 'FL', '33101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (9, 'Cedar St', 90, NULL, 'Seattle', 'WA', '98101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (10, 'Birch St', 11, NULL, 'Denver', 'CO', '80201', 'USA');
-- Employee addresses
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (11, 'Linden St', 22, NULL, 'Phoenix', 'AZ', '85001', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (12, 'Ash St', 33, NULL, 'Dallas', 'TX', '75201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (13, 'Willow St', 44, NULL, 'Philadelphia', 'PA', '19101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (14, 'Spruce St', 55, NULL, 'Atlanta', 'GA', '30301', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (15, 'Sycamore St', 66, NULL, 'San Diego', 'CA', '92101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (16, 'Poplar St', 77, NULL, 'Detroit', 'MI', '48201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (17, 'Fir St', 88, NULL, 'San Jose', 'CA', '95101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (18, 'Alder St', 99, NULL, 'Austin', 'TX', '73301', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (19, 'Beech St', 101, NULL, 'Indianapolis', 'IN', '46201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (20, 'Cypress St', 102, NULL, 'Columbus', 'OH', '43201', 'USA');
-- Customer addresses
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (21, 'Dogwood St', 103, NULL, 'Fort Worth', 'TX', '76101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (22, 'Magnolia St', 104, NULL, 'Charlotte', 'NC', '28201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (23, 'Redwood St', 105, NULL, 'San Antonio', 'TX', '78201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (24, 'Sequoia St', 106, NULL, 'San Francisco', 'CA', '94102', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (25, 'Juniper St', 107, NULL, 'Jacksonville', 'FL', '32201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (26, 'Hemlock St', 108, NULL, 'Nashville', 'TN', '37201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (27, 'Hickory St', 109, NULL, 'Louisville', 'KY', '40201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (28, 'Palm St', 110, NULL, 'Las Vegas', 'NV', '89101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (29, 'Olive St', 111, NULL, 'Oklahoma City', 'OK', '73101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (30, 'Yew St', 112, NULL, 'New Orleans', 'LA', '70112', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (31, 'Cherry St', 113, NULL, 'Baltimore', 'MD', '21201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (32, 'Aspen St', 114, NULL, 'Portland', 'OR', '97201', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (33, 'Holly St', 115, NULL, 'Kansas City', 'MO', '64101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (34, 'Walnut St', 116, NULL, 'Memphis', 'TN', '38101', 'USA');
INSERT INTO Address (ID, Street, No, Suite, City, Province, PostCode, Country) VALUES (35, 'Chestnut St', 117, NULL, 'Washington', 'DC', '20001', 'USA');

-- Insert sample data into Branch table
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (1, 'Downtown Branch', 1, '212-555-1234');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (2, 'Hollywood Branch', 2, '213-555-4567');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (3, 'Bay Area Branch', 3, '415-555-7890');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (4, 'Financial District Branch', 4, '212-555-1010');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (5, 'South Side Branch', 5, '617-555-2020');
INSERT INTO Branch (ID, Name, Address_ID, PhoneNumber) VALUES (6, 'Lakeview Branch', 6, '312-555-3030');

-- Insert sample data into Account table
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (1, '1234567890', 'Checking', 15000.00, 1);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (2, '2345678901', 'Savings', 8000.00, 1);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID

) VALUES (3, '3456789012', 'Checking', 2000.00, 2);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (4, '4567890123', 'Savings', 12000.00, 2);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (5, '5678901234', 'Checking', 2500.00, 3);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (6, '6789012345', 'Savings', 5000.00, 3);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (7, '7890123456', 'Checking', 3500.00, 4);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (8, '8901234567', 'Savings', 7000.00, 4);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (9, '9012345678', 'Checking', 4000.00, 5);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (10, '0123456789', 'Savings', 10000.00, 5);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (11, '1234509876', 'Checking', 4500.00, 6);
INSERT INTO Account (ID, AccountNo, AccountType, Balance, Branch_ID) VALUES (12, '2345609876', 'Savings', 6000.00, 6);

-- Insert sample data into Customer table
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (1, 'John', 'Doe', TO_DATE('1990-01-01', 'YYYY-MM-DD'), 'john.doe@example.com', '212-555-1111');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (2, 'Jane', 'Smith', TO_DATE('1985-02-02', 'YYYY-MM-DD'), 'jane.smith@example.com', '213-555-2222');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (3, 'Alice', 'Johnson', TO_DATE('1970-03-03', 'YYYY-MM-DD'), 'alice.johnson@example.com', '415-555-3333');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (4, 'Bob', 'Brown', TO_DATE('1965-04-04', 'YYYY-MM-DD'), 'bob.brown@example.com', '212-555-4444');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (5, 'Charlie', 'Davis', TO_DATE('2000-05-05', 'YYYY-MM-DD'), 'charlie.davis@example.com', '617-555-5555');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (6, 'Dana', 'Martinez', TO_DATE('1988-06-06', 'YYYY-MM-DD'), 'dana.martinez@example.com', '312-555-6666');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (7, 'Evan', 'Miller', TO_DATE('1995-07-07', 'YYYY-MM-DD'), 'evan.miller@example.com', '212-555-7777');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (8, 'Fiona', 'Garcia', TO_DATE('1982-08-08', 'YYYY-MM-DD'), 'fiona.garcia@example.com', '213-555-8888');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (9, 'George', 'Lee', TO_DATE('1975-09-09', 'YYYY-MM-DD'), 'george.lee@example.com', '415-555-9999');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (10, 'Hannah', 'Walker', TO_DATE('1992-10-10', 'YYYY-MM-DD'), 'hannah.walker@example.com', '212-555-0101');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (11, 'Ian', 'Harris', TO_DATE('1998-11-11', 'YYYY-MM-DD'), 'ian.harris@example.com', '617-555-0202');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (12, 'Jack', 'Young', TO_DATE('1983-12-12', 'YYYY-MM-DD'), 'jack.young@example.com', '312-555-0303');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (13, 'Karen', 'King', TO_DATE('1987-01-13', 'YYYY-MM-DD'), 'karen.king@example.com', '212-555-0404');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (14, 'Leo', 'Scott', TO_DATE('1993-02-14', 'YYYY-MM-DD'), 'leo.scott@example.com', '213-555-0505');
INSERT INTO Customer (ID, FirstName, LastName, DateOfBirth, Email, PhoneNumber) VALUES (15, 'Mia', 'Adams', TO_DATE('1980-03-15', 'YYYY-MM-DD'), 'mia.adams@example.com', '415-555-0606');

-- Insert sample data into CustomerAddr table
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (21, 1);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (22, 2);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (23, 3);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (24, 4);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (25, 5);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (26, 6);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (27, 7);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (28, 8);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (29, 9);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (30, 10);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (31, 11);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (32, 12);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (33, 13);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (34, 14);
INSERT INTO CustomerAddr (Address_ID, Customer_ID) VALUES (35, 15);

-- Insert sample data into CustomerAccount table
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (1, 1);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (2, 2);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (3, 3);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (4, 4);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (5, 5);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (6, 6);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (7, 7);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (8, 8);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (9, 9);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (10, 10);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (11, 11);
INSERT INTO CustomerAccount (Customer_ID, Account_ID) VALUES (12, 12);

-- Insert sample data into Employee table
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (1, 'Alice', 'Smith', 'Manager', 1, '212-555-1111', 'alice.smith@example.com', TO_DATE('2010-01-01', 'YYYY-MM-DD'), 120000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (2, 'Bob', 'Jones', 'Teller', 2, '213-555-6666', 'bob.jones@example.com', TO_DATE('2015-03-20', 'YYYY-MM-DD'), 45000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (3, 'Carol', 'Miller', 'Teller', 3, '415-555-7777', 'carol.miller@example.com

', TO_DATE('2016-05-10', 'YYYY-MM-DD'), 47000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (4, 'David', 'Wilson', 'Teller', 4, '212-555-8888', 'david.wilson@example.com', TO_DATE('2017-06-15', 'YYYY-MM-DD'), 46000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (5, 'Eva', 'Davis', 'Account Representative', 5, '617-555-9999', 'eva.davis@example.com', TO_DATE('2018-07-30', 'YYYY-MM-DD'), 55000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (6, 'Frank', 'Taylor', 'Account Representative', 6, '312-555-0101', 'frank.taylor@example.com', TO_DATE('2019-08-20', 'YYYY-MM-DD'), 56000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (7, 'Grace', 'Brown', 'Security Guard', 1, '212-555-1212', 'grace.brown@example.com', TO_DATE('2012-02-15', 'YYYY-MM-DD'), 35000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (8, 'Hank', 'Garcia', 'Security Guard', 2, '213-555-1313', 'hank.garcia@example.com', TO_DATE('2013-03-10', 'YYYY-MM-DD'), 37000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (9, 'Ivy', 'Martinez', 'Teller', 3, '415-555-1414', 'ivy.martinez@example.com', TO_DATE('2014-04-20', 'YYYY-MM-DD'), 45000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (10, 'Jack', 'Robinson', 'Account Representative', 4, '212-555-1515', 'jack.robinson@example.com', TO_DATE('2015-05-25', 'YYYY-MM-DD'), 54000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (11, 'Karen', 'Gonzalez', 'Account Representative', 5, '617-555-1616', 'karen.gonzalez@example.com', TO_DATE('2016-06-30', 'YYYY-MM-DD'), 53000.00);
INSERT INTO Employee (ID, FirstName, LastName, Position, Branch_ID, PhoneNumber, Email, HireDate, Salary) VALUES (12, 'Leo', 'Martinez', 'Manager', 6, '312-555-1717', 'leo.martinez@example.com', TO_DATE('2017-07-10', 'YYYY-MM-DD'), 119000.00);

-- Insert sample data into EmployeeAddr table
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (11, 1);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (12, 2);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (13, 3);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (14, 4);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (15, 5);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (16, 6);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (17, 7);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (18, 8);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (19, 9);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (20, 10);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (11, 11);
INSERT INTO EmployeeAddr (Address_ID, Employee_ID) VALUES (12, 12);