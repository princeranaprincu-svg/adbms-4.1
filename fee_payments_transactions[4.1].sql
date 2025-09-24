
CREATE TABLE FeePayments (
    payment_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) CHECK (amount > 0),
    payment_date DATE NOT NULL
);


-- Part A: Insert Multiple Fee Payments in a Transaction

BEGIN TRANSACTION;

INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (1, 'Ashish', 5000.00, '2024-06-01');

INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (2, 'Smaran', 4500.00, '2024-06-02');

INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (3, 'Vaibhav', 5500.00, '2024-06-03');

COMMIT;


SELECT * FROM FeePayments;

-- Part B: Demonstrate ROLLBACK for Failed Payment

BEGIN TRANSACTION;

-- Valid insert
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (4, 'Kiran', 4800.00, '2024-06-04');

-- Invalid insert (duplicate payment_id = 1 and negative amount)
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (1, 'Ashish', -3000.00, '2024-06-05');

-- Since error occurs, rollback entire transaction
ROLLBACK;

-- Verify state after rollback (only original 3 records exist)
SELECT * FROM FeePayments;

-- Part C: Simulate Partial Failure (NULL Value)

BEGIN TRANSACTION;

-- Valid insert
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (5, 'Ravi', 4600.00, '2024-06-06');

-- Invalid insert (NULL student_name not allowed)
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (6, NULL, 4700.00, '2024-06-07');

-- Rollback due to failure
ROLLBACK;

-- Verify state after rollback (still only original 3 records)
SELECT * FROM FeePayments;


-- Part D: Verify ACID Compliance

BEGIN TRANSACTION;

-- Valid insert
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (7, 'Sneha', 4700.00, '2024-06-08');

-- Invalid insert (duplicate payment_id = 2)
INSERT INTO FeePayments (payment_id, student_name, amount, payment_date)
VALUES (2, 'Arjun', 4900.00, '2024-06-09');

-- Rollback entire transaction
ROLLBACK;

-- Final state of FeePayments table (after all tests)
SELECT * FROM FeePayments;
