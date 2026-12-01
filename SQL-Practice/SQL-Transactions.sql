SELECT @@autocommit;

SET autocommit = 0;

CREATE DATABASE prime;
USE prime;

CREATE TABLE accounts(
	id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    balance DECIMAL(10, 2)
);

INSERT INTO accounts (name,balance) VALUES
('Adam', 500.00),
('Bob', 300.00),
('Charlie', 1000.00);

select * from accounts;

-- TRANSACTIONS - COMMIT
START transaction;

UPDATE accounts SET balance = balance - 50 WHERE id = 1;

UPDATE accounts SET balance = balance + 50 WHERE id = 2;

COMMIT;

-- ROLLBACK
START transaction;

UPDATE accounts SET balance = balance - 100 WHERE id = 1;
COMMIT;
UPDATE accounts SET balance = balance + 100 WHERE id = 3;

ROLLBACK;

-- savepoint
START transaction;

UPDATE accounts SET balance = balance + 1000 WHERE id = 1;
savepoint after_wallet_topup;
UPDATE accounts SET balance = balance + 10 WHERE id = 1;
-- error
ROLLBACK TO after_wallet_topup;
commit;


