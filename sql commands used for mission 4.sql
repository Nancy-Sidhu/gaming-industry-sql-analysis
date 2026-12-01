- Mission 4

CREATE DATABASE games;


SHOW CREATE TABLE games_description;
ALTER TABLE games_description
ADD PRIMARY KEY (game_id);

ALTER TABLE games_description
MODIFY game_id INT;

SELECT game_id
FROM games_description
WHERE game_id REGEXP '[^0-9]';

SELECT *
FROM games_description;

SELECT * 
FROM games_revenue;

SELECT *
FROM games_reviews;

-- Altering datatype for game_id

ALTER TABLE games_description
MODIFY game_id VARCHAR(20) NOT NULL;

ALTER TABLE games_revenue
MODIFY game_id VARCHAR(20) NOT NULL;

ALTER TABLE games_reviews
MODIFY game_id VARCHAR(20) NOT NULL;


-- Adding Primary and Foreign Keys

ALTER TABLE games_description
ADD PRIMARY KEY (game_id);

ALTER TABLE games_revenue
ADD CONSTRAINT fk_revenue_description
FOREIGN KEY (game_id)
REFERENCES games_description(game_id);


ALTER TABLE games_reviews
ADD CONSTRAINT fk_reviews_description
FOREIGN KEY (game_id)
REFERENCES games_description(game_id);

-- Calculating total revenue for each game

SELECT 
    d.game_id,
    d.game_name,
    r.Number_of_Purchases,
    r.Unit_Price,
    (r.Number_of_Purchases * r.Unit_Price) AS total_revenue
FROM games_revenue r
JOIN games_description d
    ON r.game_id = d.game_id;


-- Top 5 games by revenue
SELECT 
    d.game_id,
    d.game_name,
    r.Number_of_Purchases,
    r.Unit_Price,
    (r.Number_of_Purchases * r.Unit_Price) AS total_revenue
FROM games_revenue r
JOIN games_description d
    ON r.game_id = d.game_id
    ORDER BY total_revenue DESC
LIMIT 5;

SELECT * FROM games_description;

-- Top 3 genres by total revenue
SELECT 
    d.genre,
    SUM(r.Number_of_Purchases * r.Unit_Price) AS total_genre_revenue
FROM games_revenue r
JOIN games_description d
    ON r.game_id = d.game_id
GROUP BY d.genre
ORDER BY total_genre_revenue DESC
LIMIT 3;


-- year which generates the most revenue
SELECT 
    d.year_released,
    SUM(r.Number_of_Purchases * r.Unit_Price) AS total_year_revenue
FROM games_revenue r
JOIN games_description d
    ON r.game_id = d.game_id
GROUP BY d.year_released
ORDER BY total_year_revenue DESC
LIMIT 1;

SELECT * FROM games_reviews;


-- Calculate the percentage of customers who left reviews out of the total purchase
SELECT game_id, COUNT(*)
FROM games_revenue
GROUP BY game_id
HAVING COUNT(*) >1;

SELECT game_id, COUNT(*)
FROM games_reviews
GROUP BY game_id
HAVING COUNT(*) >1; 

SELECT
  SUM(rv.number_of_reviews_from_purchased_people) AS total_reviews_from_purchasers,
  SUM(r.Number_of_Purchases) AS total_purchases,
  ROUND(
    (SUM(rv.number_of_reviews_from_purchased_people) * 100.0) 
    / SUM(r.Number_of_Purchases),
  2) AS percentage_of_customers_left_reviews
FROM games_reviews rv
JOIN games_revenue r
  ON rv.game_id = r.game_id;
  
  -- Calculate the %age of reviews rittenin English for each game
  SELECT * FROM games_reviews;
  
  SELECT
    game_name,
    game_id,
	number_of_english_reviews,
    number_of_reviews_from_purchased_people,
    ROUND(
        (number_of_english_reviews * 100.0) 
        / number_of_reviews_from_purchased_people,
    2) AS percentage_of_reviews_written_in_English
FROM games_reviews;

-- Top 5 publishers by total revenue
SELECT
    d.publisher,
    SUM(r.Number_of_Purchases * r.Unit_Price) AS total_publisher_revenue
FROM games_revenue r
JOIN games_description d
    ON r.game_id = d.game_id
GROUP BY d.publisher
ORDER BY total_publisher_revenue DESC
LIMIT 5;

SELECT * FROM games_reviews;
-- Calculate the % age of Helful and Funny tags to total revenue. Which games and genres have the highest and lowest percentages

-- Calculate Helpful% and Funny% per game
SELECT 
    d.game_name,
    d.genre,
    rv.number_of_reviews_from_purchased_people AS total_reviews,
    rv.Helpful AS number_of_helpful_tags,
    rv.Funny AS number_of_funny_tags,
    
    
    ROUND((rv.Helpful * 100.0) 
          / rv.number_of_reviews_from_purchased_people, 2) 
          AS helpful_percentage,
    
    ROUND((rv.Funny * 100.0) 
          / rv.number_of_reviews_from_purchased_people, 2) 
          AS funny_percentage

FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people > 0;

-- Highest Helpful %age
SELECT 
    d.game_name,
    rv.number_of_reviews_from_purchased_people AS total_reviews,
	rv.Helpful AS number_of_helpful_tags,
    rv.Funny AS number_of_funny_tags,
    ROUND((rv.Helpful * 100.0) 
          / rv.number_of_reviews_from_purchased_people, 2) 
          AS helpful_percentage
FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
ORDER BY helpful_percentage DESC
LIMIT 5;

-- Lowest Helpful %age
SELECT 
    d.game_name,
    rv.number_of_reviews_from_purchased_people AS total_reviews,
	rv.Helpful AS number_of_helpful_tags,
    rv.Funny AS number_of_funny_tags,
    ROUND((rv.Helpful * 100.0) 
          / rv.number_of_reviews_from_purchased_people, 2) 
          AS helpful_percentage
FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
ORDER BY helpful_percentage ASC
LIMIT 5;

-- Highest Funny%age
SELECT 
    d.game_name,
    rv.number_of_reviews_from_purchased_people AS total_reviews,
	rv.Helpful AS number_of_helpful_tags,
    rv.Funny AS number_of_funny_tags,
    ROUND((rv.Funny * 100.0) 
          / rv.number_of_reviews_from_purchased_people, 2) 
          AS funny_percentage
FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
ORDER BY funny_percentage DESC;

-- Lowest Funny %age
SELECT 
    d.game_name,
	rv.number_of_reviews_from_purchased_people AS total_reviews,
	rv.Helpful AS number_of_helpful_tags,
    rv.Funny AS number_of_funny_tags,
    ROUND((rv.Funny * 100.0) 
          / rv.number_of_reviews_from_purchased_people, 2) 
          AS funny_percentage
FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
ORDER BY funny_percentage ASC
LIMIT 5;


-- Helpful% and Funny% by Genre
-- Helpful Highest% by Genre
SELECT 
    d.genre,
    SUM(rv.Helpful) AS total_number_of_helpful_reviews,
    SUM(rv.Funny) AS total_number_of_funny_reviews,
    SUM(rv.number_of_reviews_from_purchased_people) AS total_no_of_reviews_from_purchased_people,
    
    
    ROUND(
        (SUM(rv.Helpful) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_helpful_percentage,
    
    ROUND(
        (SUM(rv.Funny) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_funny_percentage

FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
    
WHERE rv.number_of_reviews_from_purchased_people >0
GROUP BY d.genre
ORDER BY genre_helpful_percentage DESC;

-- Helful Lowest%age by genre
SELECT 
    d.genre,
    SUM(rv.Helpful) AS total_number_of_helpful_reviews,
    SUM(rv.Funny) AS total_number_of_funny_reviews,
    SUM(rv.number_of_reviews_from_purchased_people) AS total_no_of_reviews_from_purchased_people,
    
    
    ROUND(
        (SUM(rv.Helpful) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_helpful_percentage,
    
    ROUND(
        (SUM(rv.Funny) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_funny_percentage

FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
GROUP BY d.genre
ORDER BY genre_helpful_percentage;

-- Funny Highest%age by genre
SELECT 
    d.genre,
    SUM(rv.Helpful) AS total_number_of_helpful_reviews,
    SUM(rv.Funny) AS total_number_of_funny_reviews,
    SUM(rv.number_of_reviews_from_purchased_people) AS total_no_of_reviews_from_purchased_people,
    
    
    ROUND(
        (SUM(rv.Helpful) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_helpful_percentage,
    
    ROUND(
        (SUM(rv.Funny) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_funny_percentage

FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
GROUP BY d.genre
ORDER BY genre_funny_percentage DESC;

-- Funny Lowest %age by genre
SELECT 
    d.genre,
    SUM(rv.Helpful) AS total_number_of_helpful_reviews,
    SUM(rv.Funny) AS total_number_of_funny_reviews,
    SUM(rv.number_of_reviews_from_purchased_people) AS total_no_of_reviews_from_purchased_people,
    
    
    ROUND(
        (SUM(rv.Helpful) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_helpful_percentage,
    
    ROUND(
        (SUM(rv.Funny) * 100.0) 
        / SUM(rv.number_of_reviews_from_purchased_people), 
    2) AS genre_funny_percentage

FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id
WHERE rv.number_of_reviews_from_purchased_people >0
GROUP BY d.genre
ORDER BY genre_funny_percentage;


-- Task 4
-- Rank games by total revenue within each genre

SELECT 
    d.genre,
    d.game_name,
    (r.Number_of_Purchases * r.Unit_Price) AS total_revenue,
    
    RANK() OVER (
        PARTITION BY d.genre
        ORDER BY (r.Number_of_Purchases * r.Unit_Price) DESC
    ) AS rank_by_revenue_within_genre

FROM games_revenue r
JOIN games_description d
    ON r.game_id = d.game_id;


-- Rank games by total reviews within each genre

SELECT 
    d.genre,
    d.game_name,
    rv.number_of_reviews_from_purchased_people AS total_reviews,
    
    RANK() OVER (
        PARTITION BY d.genre
        ORDER BY rv.number_of_reviews_from_purchased_people DESC
    ) AS rank_by_reviews_within_genre

FROM games_reviews rv
JOIN games_description d
    ON rv.game_id = d.game_id;
 