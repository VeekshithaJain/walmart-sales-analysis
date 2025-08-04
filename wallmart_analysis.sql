-- Basic operations
desc walmart;
alter table walmart modify column date date;
alter table walmart modify column unit_price double;
select * from walmart;
update walmart set `unit_price`= replace(`unit_price`,'$','');
set sql_safe_updates=0;
alter table walmart modify column unit_price double;
select * from walmart;





-- What is the total revenue generated?
select round(sum(unit_price * quantity),2) as total_revenue from walmart;

-- Which city had the highest total sales?
select City,round(sum(unit_price*quantity),2) as City_revenue from walmart 
group by City order by City_revenue desc limit 5;

-- Which product line generated the most profit?
select category,round(sum(unit_price*quantity*profit_margin),2) as profit
 from walmart group by category order by profit desc limit 5;
 
 -- What is the average order value?
 select round(avg(unit_price*quantity),2) as avrg from walmart;
 
 -- Which payment method is most commonly used?
select payment_method,count(payment_method) as number_of_payment from walmart group by payment_method order by 
number_of_payment desc;

-- 	What is the average rating by product line or city?
select category,avg(rating) as avg_rating
from walmart group by category order by avg_rating desc;

-- 	What is the average rating by product line or city?
select City,avg(rating) as avg_rating
from walmart group by City order by avg_rating desc;

-- Do certain times of day (morning/afternoon/evening) have higher sales?
select 
  case
     when Hour(TIME(time)) between 6 and 11 then 'Morning'
     when Hour(TIME(time)) between 11 and 17 then 'Afternoon'
     when Hour(Time(time)) between 18 and 22 then 'Evening'
     else 'Night'
  end as time_of_day,round(sum(unit_price*quantity),2) as total_sales
  from walmart group by time_of_day order by total_sales desc;
  
--  What’s the average number of items per purchase per city?
  select City, round(avg(quantity),0) as avg_quantity from walmart group by City;
  
  --  Which product line has the highest average rating?
  select category,round(avg(rating),2) as rating from walmart group by category order by rating desc limit 1;
  
  -- Which product line is sold the most?
  select category,round(sum(quantity),2) as total_item_sold from walmart 
  group by category order by total_item_sold desc;
  
  -- What is the profit margin for each product line?
  select category, round(avg(profit_margin),2) as profit_margin from walmart  group by category;
  
  -- Are certain product lines preferred in specific cities?
  select City,category,count(*) as no_purchase from walmart group by category,City order by City,no_purchase desc;
  
  -- Which branch is the most profitable?
  select Branch,City,round(sum(profit_margin),2) as total_profit from walmart
  group by Branch,City order by total_profit desc limit 5;
  
  -- What is the gross income trend over time?
  select date_format(Datee, '%Y-%m') as month,round(sum(unit_price * quantity), 2) as gross_income from walmart
group by month order by month;

-- Are there any noticeable trends in gross income by payment method or customer type?
select date_format(Datee,'%Y') as years,payment_method,round(sum(unit_price * quantity), 2) as gross_income from walmart
group by years,payment_method order by years,payment_method;



  


