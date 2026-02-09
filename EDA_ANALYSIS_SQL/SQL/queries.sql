
SELECT * FROM customers;

-- business question: get all customers from Nigeria
SELECT * 
FROM customers
WHERE country = 'Nigeria';


-- business question: Get all customers that singup in (january,febuary,may)
SELECT * 
FROM customers 
WHERE MONTH(signup_date) IN (1,2,5);

-- business question: GET ANY CUSTOMER WHOSE NAME START WITH A
SELECT *
FROM customers
WHERE full_name like 'A%';

-- business question: HOW MANY CUSTOMERS ARE FROM NIGERIA
SELECT country,
COUNT(customer_id) AS customers_count
FROM customers
WHERE country = 'Nigeria'
GROUP BY country;

-- business question: GET THE NUMBER OF CUSTOMERS FROM NIGERIA OR UK
SELECT country,
COUNT(customer_id) AS customers_count
FROM customers
WHERE country = 'Nigeria' OR country = 'UK'
GROUP BY country;

-- business question: GET THE COUNTRY WITH HIGHEST NUMBER OF CUSTOMERS
SELECT country,
COUNT(customer_id) AS customers_count
FROM customers
GROUP BY country
ORDER BY customers_count DESC
LIMIT 1;

-- business question: GET THE NAME OF COUNTRIES THAT HAS CUSTOMERS LESS THAN 3 
SELECT *
FROM
(
SELECT country,
COUNT(customer_id) AS customers_count
FROM customers
GROUP BY country
ORDER BY customers_count DESC
) t
WHERE t.customers_count < 3;

-- business question: Get the names of customers that signup in sunday
select *
from customers
where dayname(signup_date) = 'Sunday';

-- business question: What is the total number of male and female customers are available
select gender,
count(*) as gender_count
from customers
group by gender;

-- business question: how many females customers we have in each country
select gender,country,
count(*) as gender_count
from customers
where gender = 'Female'
group by gender,country;

-- business question: What is the total number of customers we have?
select 
count(*) as total_customers
from customers;

-- business question: What is the total number of customers that signup in April
select 
count(*) as total_customers
from customers
where month(signup_date) = 4;

-- business question: Get customers that atleast have an order 
select distinct c.* 
from customers c
inner join orders o on c.customer_id = o.customer_id;

-- business question: Get the country with the most orders
select c.country,
count(o.customer_id) as orders_count
from customers c
inner join orders o on c.customer_id = o.customer_id
group by c.country
order by orders_count desc
limit 1;

-- business question: Get 3 countries with the most orders
select c.country,
count(o.customer_id) as orders_count
from customers c
inner join orders o on c.customer_id = o.customer_id
group by c.country
order by orders_count desc
limit 3;

-- business question: Get the top 3 customers with the most orders in April
select c.full_name,
count(o.customer_id) as orders_count
from customers c
inner join orders o on c.customer_id = o.customer_id
where month(o.order_date) = 4
group by c.full_name
order by orders_count desc
limit 3;

-- business question: Get the fullname of a customer with orders greater than 2
select c.full_name,
count(o.customer_id) as orders_count
from customers c
inner join orders o on c.customer_id = o.customer_id
group by c.full_name
having orders_count > 2
order by orders_count desc;

-- business question: Get All the orders made in May
select c.full_name,c.customer_id,c.gender,c.country,o.order_id,o.order_date
from customers c
inner join orders o on c.customer_id = o.customer_id
where monthname(o.order_date) = "May";

-- business question: What is the product with the highest buyers in MAY
select p.product_name,
count(o.order_id) as order_count
from products p 
join order_items od on p.product_id = od.product_id
join orders o on od.order_id = o.order_id
where monthname(o.order_date) = 'May'
group by p.product_name
order by order_count desc
limit 1; 


-- Business question: What is the Total revenue gerated per each product
select p.product_id,
sum(p.price * od.quantity) as revenuePerProduct
from products p
inner join order_items od 
      on p.product_id = od.product_id
group by p.product_id
order by revenuePerProduct desc;

-- Business question: Get the fullname,gender,country and last order date of a customer
with cte_last_order as  
(
select 
o.customer_id,
max(o.order_date) as last_order
from orders o
join order_items od on od.order_id = o.order_id
group by o.customer_id
)
select 
c.full_name,c.gender,c.country,cto.last_order
from customers c
left join cte_last_order cto on cto.customer_id = c.customer_id