
use retail_sales;
show tables;

select * from sales;

select count(*) from sales;

select * from sales
where transactions_id is null
	or
    sale_date is null
    or
    sale_time is null
    or
    customer_id is null
    or
    gender is null
    or
    category is null
    or
    cogs is null
    or
    total_sale is null;

#DATA CLEANING
SET SQL_SAFE_UPDATES = 1;  
delete from sales 
where transactions_id is null
	or
    sale_date is null
    or
    sale_time is null
    or
    customer_id is null
    or
    gender is null
    or
    category is null
    or
    cogs is null
    or
    total_sale is null;
    
#DATA EXPLORATION
# How many sales we have?
select count(*) as total_sale from sales;

#How many customers we have
select count(distinct(customer_id))  from sales;

# query to retrieve columns for sales made on '2022-11-05'
select * from sales
where sale_date='2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
SELECT *
FROM sales
WHERE category = 'Clothing'
  AND DATE_FORMAT(sale_date, '%b-%Y') = 'Nov-2022'
  and quantiy >=4;
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select 
 category,sum(total_sale) as net_sale,
 count(*) as total_orders
 from sales
 group by category;
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select  round(AVG(age),2) as avg_age
from sales
where category='Beauty'

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from sales
where total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category,gender,
 count(*) as total_trans
 from sales
 group by category,gender
 order by category;


-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
    year,
    month,
    avg_sales
FROM (
    SELECT 
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        AVG(total_sale) AS avg_sales,
        RANK() OVER (
            PARTITION BY YEAR(sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS rnk
    FROM sales
    GROUP BY 
        YEAR(sale_date),
        MONTH(sale_date)
) AS t1
WHERE rnk = 1
ORDER BY year;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select 
 customer_id,sum(total_sale) as total_sale
 from sales
 group by customer_id
 order by total_sale desc
 limit 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select 
 category, 
 count(distinct customer_id) as unique_cust
 from sales
 group by category

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

WITH hourly_sale AS (
    SELECT
        *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM sales
)
SELECT *
FROM hourly_sale;






