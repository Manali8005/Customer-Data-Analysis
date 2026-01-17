show databases;
use project_customer_segmentation;
show tables;
select* from customer;


##1.How is the shopping distribution according to gender?
SELECT gender, COUNT(*) AS total_shoppings
FROM customer
GROUP BY gender;

##2.Which gender did we sell more products to?
SELECT gender, SUM(quantity) AS total_products_sold
FROM customer
GROUP BY gender
ORDER BY total_products_sold DESC
LIMIT 1;

##3.Which gender generated more revenue?
SELECT gender,
       SUM(price * quantity) AS total_revenue
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC
LIMIT 1;

##4.Distribution of purchase categories relative to other columns?
SELECT category, COUNT(*) AS total_transactions
FROM customer
GROUP BY category
ORDER BY total_transactions DESC;

##5.How is the shopping distribution according to age?
SELECT age, COUNT(*) AS total_transactions
FROM customer
GROUP BY age
ORDER BY age;

##6.Which age cat did we sell more products to?
SELECT age_group, total_products
FROM (
    SELECT 
        CASE 
            WHEN age < 25 THEN '18-24'
            WHEN age BETWEEN 25 AND 40 THEN '25-40'
            WHEN age BETWEEN 41 AND 60 THEN '41-60'
            ELSE '60+'
        END AS age_group,
        SUM(quantity) AS total_products
    FROM customer
    GROUP BY age_group
) AS t
ORDER BY total_products DESC
LIMIT 1;

##7.Which age cat generated more revenue?
SELECT 
    CASE 
        WHEN age < 25 THEN '18-24'
        WHEN age BETWEEN 25 AND 40 THEN '25-40'
        WHEN age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '60+'
    END AS age_group,
    SUM(price * quantity) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;


##8.Distribution of purchase categories relative to other columns?
SELECT category, COUNT(*) AS total_transactions
FROM customer
GROUP BY category
ORDER BY total_transactions DESC;

##9.Does the payment method have a relation with other columns?
SELECT payment_method, gender, COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method, gender
ORDER BY payment_method, total_transactions DESC;

##10.How is the distribution of the payment method?
SELECT payment_method, COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method
ORDER BY total_transactions DESC;
