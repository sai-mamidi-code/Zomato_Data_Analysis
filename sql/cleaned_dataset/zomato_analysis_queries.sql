-- database is created
CREATE DATABASE zomato_analysis;
USE zomato_analysis;
-- table is created and data is imported
CREATE TABLE zomato_cleaned (
name VARCHAR(255),
online_order VARCHAR(10),
book_table VARCHAR(10),
rate VARCHAR(20),
votes INT,
approx_cost_for_two_people INT,
listed_in_type VARCHAR(50)
);
SELECT * FROM zomato_cleaned;

-- Checked for NULL values in the table/dataset
SELECT
	SUM(name IS NULL) AS name_nulls,
    SUM(online_order IS NULL) AS online_order_nulls,
    SUM(book_table IS NULL) AS book_table_nulls,
    SUM(rate IS NULL) AS rate_nulls,
    SUM(votes IS NULL) AS votes_nulls,
    SUM(approx_cost_for_two_people IS NULL) AS cost_nulls,
    SUM(listed_in_type IS NULL) AS type_nulls
FROM zomato_cleaned;

-- Checked for DUPLICATES in the table/dataset
SELECT
	COUNT(*) AS total_rows,
	COUNT(DISTINCT CONCAT_WS('|',
		name,
        online_order,
        book_table,
        rate,
        votes,
        approx_cost_for_two_people,
        listed_in_type
	)) AS UNIQUE_ROWS
FROM zomato_cleaned;

-- So the rate column contains ratings stored as text, not numbers.
SELECT DISTINCT rate
FROM zomato_cleaned
ORDER BY rate;

-- Check for invalid ratings like NEW, -, or anything else that isn't in the number/5 format.
SELECT DISTINCT rate
FROM zomato_cleaned
WHERE rate NOT REGEXP '^[0-5]([.][0-9])? ?/5$';

-- Temporarily disable Safe Update Mode
SET SQL_SAFE_UPDATES = 0;

-- Clean the rate column and we need to remove /5 and the possible space.
UPDATE zomato_cleaned SET rate = TRIM(REPLACE(rate, '/5', ''));

-- Safe mode is turned ON.
SET SQL_SAFE_UPDATES = 1;

-- All the values are cleaned.
SELECT DISTINCT rate
FROM zomato_cleaned
ORDER BY rate;

-- Convert rate from VARCHAR to DECIMAL
ALTER TABLE zomato_cleaned
MODIFY COLUMN rate DECIMAL(3,1);

-- Check for values in online_order column.
SELECT DISTINCT online_order
FROM zomato_cleaned;
-- There are Yes or No values in it.

-- Check values in book_table column.
SELECT DISTINCT book_table
FROM zomato_cleaned;
-- There are Yes or No values in it.

-- Check values in listed_in_type column.
SELECT DISTINCT listed_in_type
FROM zomato_cleaned;
-- All are consistent values in the above three columns like online_order, book_table, and listed_in_type.


# ANSWER BUSINESS QUESTIONS
-- 1) What types of restaurants are present, and which is most common?
SELECT
	listed_in_type AS restaurant_type,
    COUNT(*) AS restaurant_count
FROM zomato_cleaned
GROUP BY listed_in_type
ORDER BY restaurant_count DESC;

-- 2. Which Restaurant Type Gets the Most Votes?
SELECT
	listed_in_type AS restaurant_type,
    SUM(votes) AS total_votes
FROM zomato_cleaned
GROUP BY listed_in_type
ORDER BY total_votes DESC;

-- 3) How many restaurants provide online ordering?
SELECT
	online_order,
    COUNT(*) AS restaurant_count
FROM zomato_cleaned
GROUP BY online_order;

-- 4) What is the distribution of restaurant ratings?
SELECT
	rate,
    COUNT(*) AS restaurant_count
FROM zomato_cleaned
GROUP BY rate
ORDER BY rate;

-- 5) What price range is most common for two people?
SELECT
	approx_cost_for_two_people AS common_cost,
    COUNT(approx_cost_for_two_people) AS cost_count
FROM zomato_cleaned
GROUP BY approx_cost_for_two_people
ORDER BY cost_count DESC;

-- 6) Do online-order restaurants have better ratings?
SELECT
	online_order,
    ROUND(AVG(rate),2) AS average_rating
FROM zomato_cleaned
GROUP BY online_order;

-- 7) Which restaurant type has more online orders?
SELECT listed_in_type, COUNT(*) AS online_order_restaurants
FROM zomato_cleaned
WHERE online_order = 'Yes'
GROUP BY listed_in_type
ORDER BY online_order_restaurants DESC;

-- 8) Which restaurants have the highest votes? (each restaurant counted once)
SELECT
    name,
    MAX(votes) AS votes
FROM zomato_cleaned
GROUP BY name
ORDER BY votes DESC
LIMIT 5;

-- 9) What are the most popular restaurant types based on customer engagement?
SELECT
    listed_in_type AS restaurant_type,
    COUNT(*) AS restaurant_count,
    SUM(votes) AS total_votes,
    ROUND(AVG(votes),2) AS avg_votes
FROM zomato_cleaned
GROUP BY listed_in_type
ORDER BY total_votes DESC;

SELECT *
FROM zomato_cleaned;