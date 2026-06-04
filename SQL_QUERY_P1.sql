--SQL retail sale anaylsis =P1

-- CREATE TABLE retail_hub
--    (
--        transactions_id	INT PRIMARY KEY,
--        sale_date DATE,	
--        sale_time TIME,	
--        customer_id	INT,
--        gender	VARCHAR(15),
--        age	INT,
--        category	VARCHAR(20),
--        quantiy	INT,
--        price_per_unit FLOAT,
--        cogs	FLOAT,
--        total_sale FLOAT
-- );

-- SELECT * FROM retail_hub
-- LIMIT 10

-- SELECT 
--   COUNT(*)
-- FROM retail_hub
                            --DATA CLEANING--
-- find the null value 
--  SELECT * FROM retail_hub
--  WHERE  
-- transactions_id IS NULL
-- OR
--  sale_date IS NULL
-- OR
--  sale_time IS NULL
-- OR
--  gender IS NULL
-- OR
--  age IS NULL
-- OR
--  category IS NULL
-- OR
--  quantiy IS NULL
-- OR
--  price_per_unit IS NULL
-- OR
--  cogs IS NULL
-- OR
--  total_sale IS NULL;

--delete the null value

-- DELETE FROM retail_hub
--  WHERE transactions_id IS NULL
--  OR
--  sale_date IS NULL
-- OR
--  sale_time IS NULL
-- OR
--  gender IS NULL
-- OR
--  age IS NULL
-- OR
--  category IS NULL
-- OR
--  quantiy IS NULL
-- OR
--  price_per_unit IS NULL
-- OR
--  cogs IS NULL
-- OR
--  total_sale IS NULL;

                             --DATA EXPLORATION--
--HOW MANY SALES WE HAVE
-- SELECT COUNT(*) AS total_sales FROM retail_hub;

--HOW MANY UNQIUE COUSTOMER WE HAVE
-- SELECT COUNT(DISTINCT customer_id) AS total_sales FROM retail_hub;

-- HOW MANY CATEGORY 
-- SELECT COUNT(DISTINCT category) AS total FROM retail_hub;
--WITHNAME CATEROGY
-- SELECT DISTINCT category FROM retail_hub;


                            --DATA ANALYSIS  & Businesskey problem--
--my analysis & finding
--Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- SELECT * FROM retail_hub
-- WHERE sale_date='05-11-2022'

--Q.2  Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- SELECT * FROM retail_hub
-- WHERE category='Clothing' 
-- AND
-- quantiy >=4 
-- AND
-- TO_CHAR(sale_date,'YYYY-MM')='2022-11'

--Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

-- SELECT 
--    category,
--    SUM(total_sale) AS net_sale,
--    COUNT(*) AS total_orders
-- FROM  retail_hub
-- GROUP BY 1

--Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

-- SELECT 
--  -- AVG(age)
--  --GIVE A ROUND FUNCTION TO CAL TOO AVG AGE 
 -- ROUND(AVG(age),2)
--  FROM  retail_hub
--  WHERE category='Beauty'

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- SELECT * FROM retail_hub
-- WHERE total_sale >=1000

--Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- SELECT 
--  category,
--  gender,
--  COUNT(*) AS traction
--  FROM retail_hub
--  GROUP BY 
--  category,
--  gender

 --Q.7  Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- SELECT * FROM
-- (
-- SELECT 
--  EXTRACT(YEAR FROM sale_date) AS year,
--  EXTRACT(MONTH FROM sale_date) AS month,
--  AVG(total_sale)  ,
--  RANK () OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC  ) AS rank
-- FROM  retail_hub
-- GROUP BY 1,2
-- -- ORDER BY 1,2,3
-- ) as t1
-- WHERE rank=1

--Q.8 Write a SQL query to find the top 5 customers based on the highest total sales
-- SELECT 
--   customer_id,
--   SUM(total_sale)
-- FROM retail_hub
-- GROUP BY 1
-- ORDER BY 1 
-- LIMIT 5

--Q.9  Write a SQL query to find the number of unique customers who purchased items from each category.

--  SELECT 
--   category,
--   COUNT(DISTINCT customer_id)
-- FROM retail_hub
-- GROUP BY 1

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

WITH hurly_sale
AS
(
SELECT * ,
  CASE
    WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'MORNING'
    WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'AFTERNOON'
    ELSE 'EVENING'
  END AS shift
FROM retail_hub
)
SELECT 
  shift,
  COUNT(*) AS total_order
from  hurly_sale
GROUP BY shift	

                              --END OF PROJECT--