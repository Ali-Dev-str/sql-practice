-- 01-select.sql
-- Chapter 1: SELECT, WHERE, GROUP BY, HAVING, ORDER BY, aggregate functions
-- Database: SQL Server
-- Table: customers (id, first_name, country, score)

-- 1) Select specific columns only
SELECT first_name, country
FROM customers;

-- 2) Get unique countries (GROUP BY removes duplicates)
SELECT country
FROM customers
GROUP BY country;

-- 3) Filter customers with score above 500, highest score first
SELECT *
FROM customers
WHERE score > 500
ORDER BY score DESC;

-- 4) Count the number of customers in each country
SELECT country, COUNT(first_name) AS total_customers
FROM customers
GROUP BY country;

-- 5) Total score for each country
SELECT country, SUM(score) AS total_score
FROM customers
GROUP BY country;

-- 6) Top 3 customers by score (TOP is SQL Server syntax)
SELECT TOP 3 *
FROM customers
ORDER BY score DESC;

-- 7) Average score per country, ignoring customers with score 0
-- WHERE filters rows BEFORE grouping
SELECT country, AVG(score) AS average_score
FROM customers
WHERE score > 0
GROUP BY country;

-- 8) Countries with an average score above 350
-- HAVING filters groups AFTER aggregation
SELECT country, AVG(score) AS average_score
FROM customers
GROUP BY country
HAVING AVG(score) > 350;

-- 9) Countries with a total score above 750
SELECT country, SUM(score) AS total_score
FROM customers
GROUP BY country
HAVING SUM(score) > 750;

-- 10) Count, highest and lowest score per country, sorted by highest score
SELECT country,
       COUNT(first_name) AS total_customers,
       MAX(score) AS highest_score,
       MIN(score) AS lowest_score
FROM customers
GROUP BY country
ORDER BY highest_score DESC;

-- 11) View the whole table
SELECT *
FROM customers;