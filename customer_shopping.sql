SELECT TOP 10 * FROM customer_shopping;

-- 1. Total revenue genrated by Male Vs. Female customers
SELECT gender, SUM(purchase_amount) AS revenue
FROM customer_shopping
GROUP BY gender;

--2. Customers used a discount but still spent more than the average purchase amount.
SELECT customer_id, purchase_amount
from customer_shopping
WHERE discount_applied = 'Yes' AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer_shopping);

--3. Top 10 products with the highest average review rating?
SELECT TOP 10 item_purchased, ROUND(AVG(CONVERT(NUMERIC(10, 2), review_rating)), 2) AS [average product rating]
FROM customer_shopping
GROUP BY item_purchased
ORDER BY [average product rating] DESC;

--4. Average Purchase Amounts between Standard and Express Shipping.
SELECT shipping_type, AVG(purchase_amount) AS [average purchase amount]
FROM customer_shopping
WHERE shipping_type IN ('Standard','Express')
GROUP BY shipping_type;

--5. Do subscribed customers spend more? Compare average spend and total revenue between subscribers and non-subscribers.
SELECT 
    subscription_status, 
    AVG(purchase_amount) AS [average spend], 
    COUNT(customer_id) AS [total customers],
    SUM(purchase_amount) AS [total revenue]
FROM customer_shopping
WHERE subscription_status IN ('Yes', 'No')
GROUP BY subscription_status
ORDER BY 
    [total revenue] DESC,
    [average spend] DESC;

--6. Which top 10 products have the highest percentage Of purchases with discounts applied?
SELECT TOP 10 item_purchased,
ROUND(100 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*), 2) AS [discount rate]
FROM customer_shopping
GROUP BY item_purchased
ORDER BY [discount rate] DESC;

--7. Segment customers into New, Returning, and Loyal based on their total number of previous purchases, and show the count of each sep.ment .
WITH customer_type AS(
SELECT customer_id, previous_purchases,
CASE WHEN previous_purchases = 1 THEN 'New'
WHEN previous_purchases BETWEEN  2 AND 10 THEN 'Returning'
ELSE 'Loyal'
END AS customer_segment
FROM customer_shopping
)
SELECT customer_segment, COUNT(*) AS [No. Of Customers]
FROM customer_type
GROUP BY customer_segment;

--8. What are the top 10 most purchased products within each category?
WITH item_counts AS(
SELECT category, item_purchased, COUNT(customer_id) AS [total orders],
ROW_NUMBER() OVER(PARTITION BY category ORDER BY COUNT(customer_id) DESC) AS [item rank]
FROM customer_shopping
GROUP BY category, item_purchased
)
SELECT [item rank], category, item_purchased, [total orders]
FROM item_counts
WHERE [item rank] <= 10;

--9. Are customers who are repeat buyers (more than 10 previous purchases) also likely to subscribe?
SELECT subscription_status,
COUNT(customer_id) AS [repeat_buyers]
FROM customer_shopping
WHERE previous_purchases >= 10
GROUP BY subscription_status;

--10. What is the revenue contribution of each age group? 
SELECT age_group, SUM(purchase_amount) AS [total revenue]
FROM customer_shopping
GROUP BY age_group
ORDER BY [total revenue] DESC;