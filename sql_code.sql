use customer_shopping_trend
SHOW TABLES;
select* from shopping_trends_updated
-- Q1. how many unique customer have visited during the time period provided?
select 
count(*) as total_customers
from customer_shopping_trend.shopping_trends_updated
-- we have a total of 3900

-- Q2. should we stock more male or female clothing
with data as (
select  
Gender, 
count(*) as total_customers
from customer_shopping_trend.shopping_trends_updated
Group by 1)
select
sum(total_customers) as total_customers,
round(100*(sum(case when Gender='Female' then total_customers else 0 end)/sum(total_customers)),2) as pct_female,
round(100*(sum(case when Gender='Male' then total_customers else 0 end)/sum(total_customers)),2) as pct_male
from data;

-- 32% are female and 68 % are male

-- Q3. what season are represented in data 
  select distinct  Season from customer_shopping_trend.shopping_trends_updated
  
  -- winter 
  -- spring
  -- summer
  -- Fall
  
  -- Q4. what are the most purchased categories and items by season
  
  SELECT 
   `Item Purchased`,
   count(`Customer ID`) as count_of_items
   FROM customer_shopping_trend.shopping_trends_updated
   where Season='Fall'
   Group By 1
   Order By 2 desc;
   
   -- winter : sunglasses follwed by pants and shirts
    -- spring : sweater follwed by shorts and blouse
  -- summer : pants followed by dress and jewllery
  -- Fall   : jacket follwed by hat and handbag
  
  
    -- Q5. should stockings strategies vary by store location?
      SELECT 
   Location,
   count(`Customer ID`) as count_of_items
   FROM customer_shopping_trend.shopping_trends_updated
   Group By 1
  ;
   -- Kentucky(79),Rhode Island(63),Montana(96)
   SELECT 
   `Item Purchased`,
   count(`Customer ID`) as count_of_items
   FROM customer_shopping_trend.shopping_trends_updated
   where Season='Fall'
   and  Location='Montana'
   Group By 1
   Order By 2 desc;
   -- In fall in montana most popular items are handbags sweater and t shirt so yes every location have different stocking strategies
   
   
   -- Q6. which locations are top performing in terms of customer experience 
   
       SELECT 
   Location,
   round(avg(`Review Rating`),2) as avg_rating
   FROM customer_shopping_trend.shopping_trends_updated
   Group By 1
   Order by 2 desc
  ;
  -- location such as Texas,Wisconsin have rating above 3.88and hence other locations can learn from processes in those location
  
   
  -- Q7. does having 10 previous purchase correalte with higher total spend
  
       SELECT 
 case
   when `Previous Purchases` >= 10 then'more than ten'
   else 'less than ten'
 end as previous_purchase_status,
round(sum(`Purchase Amount (USD)`),2)as total_purchase_amount
   FROM customer_shopping_trend.shopping_trends_updated
   Group By 1
   Order by 2 desc
  ;
  
  -- yes customer who have higher number of purchases previously maintain the hhigher trend of purchase
  -- they would be a good segment of target with any campaign