-- ============================================================
-- SQL STORED PROCEDURES & FUNCTIONS PROJECT
-- Author: [Your Name]
-- Description:
-- This file contains SQL stored procedures and functions
-- demonstrating problem-solving using MySQL.
-- ============================================================


-- ============================================================
-- Q1: Generate Prime Numbers & Count
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GeneratePrimes(IN limit_num INT)
BEGIN
    DECLARE i INT DEFAULT 2;
    DECLARE j INT;
    DECLARE isPrime BOOLEAN;
    DECLARE prime_count INT DEFAULT 0;

    DROP TEMPORARY TABLE IF EXISTS PrimeNumbers;
    CREATE TEMPORARY TABLE PrimeNumbers (prime INT);

    WHILE i < limit_num DO
        SET j = 2;
        SET isPrime = TRUE;

        WHILE j <= SQRT(i) DO
            IF i % j = 0 THEN
                SET isPrime = FALSE;
                LEAVE;
            END IF;
            SET j = j + 1;
        END WHILE;

        IF isPrime THEN
            INSERT INTO PrimeNumbers VALUES(i);
            SET prime_count = prime_count + 1;
        END IF;

        SET i = i + 1;
    END WHILE;

    SELECT * FROM PrimeNumbers;
    SELECT prime_count AS Total_Primes;
END$$

DELIMITER ;

-- Test
CALL GeneratePrimes(20);



-- ============================================================
-- Q2: Update Employee Salary & Fetch Top 5 Highest Paid
-- ============================================================

CREATE TABLE IF NOT EXISTS PR_EMPLOYEE(
    EMP_ID INT PRIMARY KEY,
    ENAME VARCHAR(20),
    BASIC DECIMAL(10,2),
    DEPT VARCHAR(20)
);

INSERT INTO PR_EMPLOYEE VALUES
(1,"GOVIND",30000,'IT'),
(2,"AYUSH",35000,'HR'),
(3,"RAASHID",50000,'FINANCE'),
(4,"ANU",45000,'IT'),
(5,"LAL",50000,'FINANCE'),
(6,"MEENA",28000,'HR'),
(7,"RAJ",60000,'IT'),
(8,"HARI",40000,'HR'),
(9,"ARAVIND",47000,'FINANCE'),
(10,"GOKUL",52000,'IT');

DELIMITER $$

CREATE PROCEDURE UPDATE_SAL(IN empid INT, IN percent_inc INT)
BEGIN
    -- Update salary
    UPDATE PR_EMPLOYEE
    SET BASIC = BASIC + (BASIC * percent_inc / 100)
    WHERE EMP_ID = empid;

    -- Fetch top 5 highest-paid employees
    SELECT ENAME, BASIC, DEPT
    FROM PR_EMPLOYEE
    ORDER BY BASIC DESC
    LIMIT 5;
END$$

DELIMITER ;

-- Test
CALL UPDATE_SAL(3, 10);



-- ============================================================
-- Q3: Count Orders by Status
-- ============================================================

CREATE TABLE IF NOT EXISTS CUSTOMER (
    CUST_ID INT PRIMARY KEY,
    CUST_NAME VARCHAR(20),
    ADDRESS VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS ORDERS (
    ORD_NO INT PRIMARY KEY,
    CUST_ID INT,
    ORD_DATE DATE,
    SHIP_DATE DATE,
    STATUS VARCHAR(10),
    COMMENTS VARCHAR(20),
    FOREIGN KEY (CUST_ID) REFERENCES CUSTOMER(CUST_ID)
);

INSERT INTO CUSTOMER VALUES
(1,'RAVI','KOCHI'),
(2,'VEENA','CALICUT'),
(3,'MEENA','BANGLORE');

INSERT INTO ORDERS VALUES
(101,1,'2024-01-01','2024-01-05','DELIVERED','ON_TIME'),
(102,1,'2024-03-11',NULL,'PENDING','TB_SHIPPED'),
(103,2,'2024-03-14','2024-03-18','SHIPPED','SHP_VIA_DHL'),
(104,2,'2024-03-14',NULL,'CANCELLED','USER_REQ'),
(105,3,'2024-03-20','2024-03-29','DELIVERED','LATE');

DELIMITER $$

CREATE PROCEDURE ORDERSTATUSCOUNT()
BEGIN
    SELECT
        SUM(CASE WHEN STATUS='DELIVERED' THEN 1 ELSE 0 END) AS DELIVERY_COUNT,
        SUM(CASE WHEN STATUS='PENDING' THEN 1 ELSE 0 END) AS PENDING_COUNT,
        SUM(CASE WHEN STATUS='SHIPPED' THEN 1 ELSE 0 END) AS SHIPPING_COUNT,
        SUM(CASE WHEN STATUS='CANCELLED' THEN 1 ELSE 0 END) AS CANCELLED_COUNT
    FROM ORDERS;
END$$

DELIMITER ;

-- Test
CALL ORDERSTATUSCOUNT();



-- ============================================================
-- Q4: Factorial Function
-- ============================================================

DELIMITER $$

CREATE FUNCTION FACTORIAL_FN(n INT)
RETURNS BIGINT
DETERMINISTIC
BEGIN
    DECLARE result BIGINT DEFAULT 1;
    DECLARE i INT DEFAULT 1;

    IF n < 0 THEN
        RETURN NULL;
    END IF;

    WHILE i <= n DO
        SET result = result * i;
        SET i = i + 1;
    END WHILE;

    RETURN result;
END$$

DELIMITER ;

-- Test
SELECT FACTORIAL_FN(5) AS FACT_5,
       FACTORIAL_FN(0) AS FACT_0,
       FACTORIAL_FN(10) AS FACT_10;



-- ============================================================
-- Q5: Check Number Type (Perfect / Abundant / Deficient)
-- ============================================================

DELIMITER $$

CREATE FUNCTION CHECK_NUMBER_TYPE(n INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE sum_div INT DEFAULT 0;
    DECLARE i INT DEFAULT 1;

    WHILE i <= n/2 DO
        IF n % i = 0 THEN
            SET sum_div = sum_div + i;
        END IF;
        SET i = i + 1;
    END WHILE;

    IF sum_div = n THEN
        RETURN 'PERFECT';
    ELSEIF sum_div > n THEN
        RETURN 'ABUNDANT';
    ELSE
        RETURN 'DEFICIENT';
    END IF;
END$$

DELIMITER ;

-- Test
SELECT CHECK_NUMBER_TYPE(6) AS NUM_6,
       CHECK_NUMBER_TYPE(12) AS NUM_12,
       CHECK_NUMBER_TYPE(8) AS NUM_8;