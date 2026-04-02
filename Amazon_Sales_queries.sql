create database amazon;
use amazon;

create table amazoncomm(product_name varchar(500),category varchar(500), discounted_price int,actual_price float,discount_percentage float,rating float,rating_count float,main_category varchar(500));
select *from amazoncomm limit 5;

#Total products per main category
select main_category,count(*) as tp #tp is total product 
from amazoncomm
group by main_category 
order by tp desc;

#Average discount % per main category
select main_category,avg(discount_percentage) as adp # adp is average discount%
from amazoncomm
group by main_category
order by adp desc;

#Top 10 most rated products
select product_name,rating,rating_count 
from amazoncomm
order by rating_count desc
limit 10;

# Products with highest discount
select product_name,actual_price,discounted_price,discount_percentage
from amazoncomm
order by discount_percentage desc
limit 10;

#Average rating per main category
select main_category,round(avg(rating),2) as avg_rating
from amazoncomm
group by main_category
order by avg_rating desc;

#Products with high rating but low reviews (hidden gems)
select main_category,rating,rating_count
from amazoncomm
where rating>=4.5 and rating_count<1000
order by rating desc,rating_count asc
limit 15;

#Total potential savings per category
select main_category,round(sum(actual_price - discounted_price),2) as total_saving
from amazoncomm
group by main_category
order by total_saving desc;

#Best value products 
select product_name,actual_price,discounted_price,rating,discount_percentage
from amazoncomm
where rating>=4.0 and discount_percentage>=50
order by discount_percentage desc
limit 15;

#Most expensive vs cheapest product per category
select main_category,max(actual_price) as expensive,min(actual_price) as cheapest,ROUND(AVG(actual_price), 2) as avg_price
from amazoncomm
group by main_category;


