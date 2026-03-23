---- DQL ----

-- Request: Retrieve all customers with a balance greater than $1,000.

SELECT CUSTOMER.ID, CUSTOMER.FIRSTNAME, CUSTOMER.LASTNAME, ACCOUNT.BALANCE
FROM CUSTOMER 
JOIN CUSTOMERACCOUNT ON CUSTOMER.ID = CUSTOMERACCOUNT.CUSTOMER_ID
JOIN ACCOUNT ON CUSTOMERACCOUNT.ACCOUNT_ID = ACCOUNT.ID
WHERE ACCOUNT.Balance > 1000;

-- Request: Calculate the total balance for each account type and only include account types where the total balance exceeds $500.

SELECT ACCOUNTTYPE, SUM(BALANCE) AS TOTAL
FROM ACCOUNT 
GROUP BY ACCOUNTTYPE
HAVING SUM(BALANCE) > 500;

-- Request: Count the number of loans for each loan type and show only those loan types that have at least 4 loans.

SELECT LOANTYPE, COUNT(*) AS LOANCOUNT 
FROM LOAN
GROUP BY LOANTYPE
HAVING COUNT(*) >= 4;

-- Request: List all customers who have accounts with a balance greater than the average balance of all accounts.

SELECT CUSTOMER.ID, CUSTOMER.FIRSTNAME, CUSTOMER.LASTNAME
FROM CUSTOMER
JOIN CUSTOMERACCOUNT ON CUSTOMER.ID = CUSTOMERACCOUNT.CUSTOMER_ID
JOIN ACCOUNT ON CUSTOMERACCOUNT.ACCOUNT_ID = ACCOUNT.ID
WHERE ACCOUNT.BALANCE > (SELECT AVG(BALANCE) FROM ACCOUNT);

-- Request: Find the branches that have employees with a salary higher than $70,000.

SELECT BRANCH.NAME FROM BRANCH
WHERE BRANCH.ID IN (
    SELECT BRANCH_ID
    FROM EMPLOYEE
    WHERE SALARY > 70000
);

-- Request: List all customers along with their account balances who have an account with a balance greater than the average balance of that specific customer's accounts.

SELECT C.ID, C.FIRSTNAME, C.LASTNAME, A.BALANCE
FROM CUSTOMER C
JOIN CUSTOMERACCOUNT CA ON C.ID = CA.CUSTOMER_ID
JOIN ACCOUNT A ON CA.ACCOUNT_ID = A.ID
WHERE A.BALANCE > (
    SELECT AVG(BALANCE)
    FROM ACCOUNT A1
    JOIN CUSTOMERACCOUNT CA1 ON A1.ID = CA1.ACCOUNT_ID
    WHERE CA1.CUSTOMER_ID = C.ID
);


---- DML ----

-- Request: Update the salary of all Tellers and increase it by 10% that works in Amestrian branch

UPDATE EMPLOYEE E
SET SALARY = SALARY * 1.1
WHERE POSITION = 'Teller'
AND EXISTS (
    SELECT 1
    FROM BRANCH B
    JOIN ADDRESS A ON B.ADDRESS_ID = A.ID
    WHERE E.BRANCH_ID = B.ID
    AND A.COUNTRY = 'Amestria'
);

-- Request: Delete all transactions where the transaction amount is less than the average transaction amount for the corresponding account.

DELETE FROM TRANSACTION
WHERE AMOUNT < (
    SELECT AVG(T.AMOUNT)
    FROM TRANSACTION T
    WHERE T.ACCOUNT_ID = TRANSACTION.ACCOUNT_ID
);
