-- =============================================
-- 🧠 Ultimate SQL Cheat Sheet
-- Covers: CRUD, Joins, Aggregates, Window Functions, Views, CTEs, Indexes, and more
-- Works best with PostgreSQL (adjust slightly for MySQL, SQLite, etc.)
-- =============================================

-- ========== BASICS ========== --

-- Create Table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    signup_date DATE DEFAULT CURRENT_DATE
);

-- Insert Data
INSERT INTO users (name, email) VALUES ('Alice', 'alice@example.com');

-- Select Data
SELECT * FROM users;
SELECT name, email FROM users WHERE signup_date >= '2024-01-01';

-- Update Data
UPDATE users SET name = 'Alicia' WHERE user_id = 1;

-- Delete Data
DELETE FROM users WHERE user_id = 1;

-- ========== FILTERING & LOGIC ========== --

-- WHERE Clause
SELECT * FROM users WHERE name = 'Bob';

-- AND / OR / NOT
SELECT * FROM users WHERE name = 'Bob' OR email LIKE '%@gmail.com';

-- IN / BETWEEN / LIKE
SELECT * FROM users WHERE email LIKE '%.edu';
SELECT * FROM users WHERE user_id BETWEEN 10 AND 20;
SELECT * FROM users WHERE name IN ('Alice', 'Bob');

-- ========== ORDERING, LIMITING, GROUPING ========== --

-- ORDER BY / LIMIT
SELECT * FROM users ORDER BY signup_date DESC LIMIT 5;

-- GROUP BY / HAVING
SELECT signup_date, COUNT(*) FROM users GROUP BY signup_date;
SELECT signup_date, COUNT(*) FROM users GROUP BY signup_date HAVING COUNT(*) > 10;

-- ========== JOINS ========== --

-- INNER JOIN
SELECT u.name, o.order_date
FROM users u
JOIN orders o ON u.user_id = o.user_id;

-- LEFT JOIN
SELECT u.name, o.order_date
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

-- RIGHT JOIN (PostgreSQL only)
SELECT u.name, o.order_date
FROM users u
RIGHT JOIN orders o ON u.user_id = o.user_id;

-- FULL OUTER JOIN
SELECT u.name, o.order_date
FROM users u
FULL OUTER JOIN orders o ON u.user_id = o.user_id;

-- ========== AGGREGATIONS ========== --

SELECT COUNT(*) FROM users;
SELECT AVG(price) FROM products;
SELECT SUM(quantity * price) AS revenue FROM order_items;
SELECT MAX(signup_date), MIN(signup_date) FROM users;

-- ========== WINDOW FUNCTIONS ========== --

-- ROW_NUMBER, RANK, DENSE_RANK
SELECT name,
       RANK() OVER (ORDER BY signup_date) AS signup_rank
FROM users;

-- RUNNING TOTAL
SELECT user_id, SUM(order_total) OVER (ORDER BY order_date) AS running_total
FROM orders;

-- PARTITION BY
SELECT user_id, order_date,
       ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY order_date) AS order_seq
FROM orders;

-- ========== CTEs ========== --

-- Common Table Expression
WITH recent_orders AS (
    SELECT * FROM orders WHERE order_date > CURRENT_DATE - INTERVAL '30 days'
)
SELECT * FROM recent_orders WHERE user_id = 5;

-- Recursive CTE
WITH RECURSIVE nums(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 10
)
SELECT * FROM nums;

-- ========== VIEWS ========== --

CREATE VIEW active_users AS
SELECT * FROM users WHERE signup_date > CURRENT_DATE - INTERVAL '6 months';

-- ========== INDEXES ========== --

-- Create Index
CREATE INDEX idx_users_email ON users(email);

-- Unique Index
CREATE UNIQUE INDEX idx_unique_email ON users(email);

-- ========== JSON (PostgreSQL specific) ========== --

-- JSON fields
CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    metadata JSONB
);

-- Query JSON
SELECT metadata->>'ip_address' FROM logs;
SELECT * FROM logs WHERE metadata @> '{"browser": "Chrome"}';

-- ========== DATE & TIME FUNCTIONS ========== --

SELECT CURRENT_DATE, CURRENT_TIME;
SELECT NOW();
SELECT AGE(NOW(), signup_date) FROM users;
SELECT DATE_TRUNC('month', signup_date) FROM users;

-- ========== TRANSACTIONS ========== --

BEGIN;
UPDATE users SET email = 'updated@example.com' WHERE user_id = 1;
-- COMMIT or ROLLBACK
COMMIT;
-- or
ROLLBACK;

-- ========== EXTRAS ========== --

-- CASE Statement
SELECT name,
       CASE 
           WHEN signup_date >= CURRENT_DATE - INTERVAL '7 days' THEN 'New'
           ELSE 'Regular'
       END AS user_type
FROM users;

-- COALESCE (Handle NULLs)
SELECT name, COALESCE(email, 'no email') FROM users;

-- IF EXISTS / DROP
DROP TABLE IF EXISTS logs;
DROP VIEW IF EXISTS active_users;

-- ========== END OF CHEATSHEET ========== --
