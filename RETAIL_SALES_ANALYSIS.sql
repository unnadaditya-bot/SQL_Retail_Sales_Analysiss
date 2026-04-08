-- SQL RETAIL SALES ANALYSIS - P1

CREATE DATABASE SQL_P1; 

USE SQL_P1;

CREATE TABLE Retail_Sales(transactions_id INT PRIMARY KEY,sale_date DATE,
sale_time TIME ,customer_id INT ,gender VARCHAR(15),age INT,category VARCHAR(15) ,
quantiy INT ,price_per_unit FLOAT,cogs FLOAT,total_sale FLOAT );

SELECT * FROM Retail_Sales;

SELECT COUNT(*)  FROM Retail_Sales;

select * from Retail_Sales
where transactions_id is null
or sale_date is null 
or sale_time is null
or customer_id is null 
or gender is null 
or age is null 
or category is null 
or quantiy is null 
or price_per_unit is null 
or cogs is null 
or total_sale is null;

-- data exploration 
-- how many sale we have?

SELECT COUNT(*)  FROM Retail_Sales;

-- how many unique customer we have ?
SELECT COUNT(distinct customer_id)Customers FROM Retail_Sales;

-- how many unique category we have ?
SELECT category,count(distinct category)t FROM Retail_Sales
group by category;

-- Data Analysis & Business Key Problems & Answers
-- My Analysis & Findings

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the no. of unique customers who purchased items from each category
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1
SELECT * FROM Retail_Sales
WHERE SALE_DATE = '2022-11-05';
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4
SELECT * FROM RETAIL_SALES
WHERE CATEGORY = 'Clothing'
AND QUANTIY>=4;
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT CATEGORY,SUM(total_sale)SalesbyCategory FROM RETAIL_SALES
GROUP BY CATEGORY;
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT CATEGORY,AVG(AGE)AVG_AGEOFCUST
FROM RETAIL_SALES WHERE CATEGORY='Beauty';
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT TRANSACTIONS_ID,TOTAL_SALE FROM RETAIL_SALES
WHERE TOTAL_SALE > 1000
ORDER BY TOTAL_SALE DESC;
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT DISTINCT CATEGORY,GENDER,COUNT(*)TOTAL_T
FROM RETAIL_SALES
GROUP BY GENDER,CATEGORY
ORDER BY TOTAL_T DESC ;
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT * FROM(SELECT 
	YEAR(SALE_DATE) AS YEAR,
    MONTH(SALE_DATE) AS MONTH,
    ROUND(AVG(TOTAL_SALE),2)AVG_MONTHLY_SALE,
    RANK() OVER (PARTITION BY (YEAR(SALE_DATE))ORDER BY AVG(TOTAL_SALE) DESC)AS RNK
    FROM RETAIL_SALES
    GROUP BY YEAR(SALE_DATE),MONTH(SALE_DATE)
    ORDER BY YEAR,AVG_MONTHLY_SALE DESC)T1 
    WHERE RNK=1;
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT 
	CUSTOMER_ID,
    SUM(TOTAL_SALE)AS TOTAL_SALES
    FROM RETAIL_SALES
    GROUP BY 1 
    ORDER BY 2 DESC
    LIMIT 5;
   -- Q.9 Write a SQL query to find the no. of unique customers who purchased items from each category
select category,count(distinct(customer_id))tl_unique_customers
from retail_sales
group by category
order by 2 desc;
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
WITH HOURLY_SALES
AS(SELECT *,
CASE 
	WHEN HOUR(SALE_TIME)<12 THEN 'Morning'
    WHEN HOUR(SALE_TIME) BETWEEN 12 AND 17 THEN 'Afternoon'
    ELSE 'Evening'
END AS SHIFT
FROM retail_sales)
SELECT 
	SHIFT,
    COUNT(*)TOTAL_TRANSACTION
FROM HOURLY_SALES
GROUP BY SHIFT ;

-- END OF PROJECT 
