CREATE TABLE accounts (
  account_id INT PRIMARY KEY,
  holder_name VARCHAR(50),
  balance INT
);

CREATE TABLE transactions (
  txn_id INT PRIMARY KEY,
  account_id INT,
  txn_type VARCHAR(20),
  amount INT,
  txn_date DATE,
  FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

INSERT INTO accounts VALUES
(1,'Harsh',50000),
(2,'Rahul',20000),
(3,'Priya',80000);

INSERT INTO transactions VALUES
(1,1,'CREDIT',10000,'2026-12-01'),
(2,1,'DEBIT',5000,'2026-12-02'),
(3,2,'CREDIT',15000,'2026-12-01'),
(4,3,'DEBIT',20000,'2026-12-02'),
(5,1,'DEBIT',12000,'2026-12-03'),
(6,3,'CREDIT',30000,'2026-12-03');

-- Q1: Har customer ka total DEBIT
SELECT a.holder_name, SUM(t.amount) AS total_debit
FROM accounts a JOIN transactions t ON a.account_id = t.account_id
WHERE t.txn_type = 'DEBIT' GROUP BY a.holder_name;

-- Q2: 10000 se bade transaction - Fraud Check
SELECT * FROM transactions WHERE amount > 10000 ORDER BY amount DESC;

-- Q3: Running Total - Window Function
SELECT a.holder_name, t.txn_date, t.amount,
SUM(t.amount) OVER (PARTITION BY t.account_id ORDER BY t.txn_date) AS running_total
FROM transactions t JOIN accounts a ON t.account_id = a.account_id;

-- Q4: CTE se total CREDIT
WITH total_credit AS (
  SELECT account_id, SUM(amount) AS credit
  FROM transactions WHERE txn_type = 'CREDIT' GROUP BY account_id
)
SELECT * FROM total_credit;

USE bank_db;
GO

-- Pehle agar purana adhura procedure bana ho to delete karo
DROP PROCEDURE IF EXISTS GetBalance;
GO

CREATE PROCEDURE GetBalance @acc_id INT
AS
BEGIN
  SELECT holder_name, balance FROM accounts WHERE account_id = @acc_id;
END;
GO

EXEC GetBalance 1;
