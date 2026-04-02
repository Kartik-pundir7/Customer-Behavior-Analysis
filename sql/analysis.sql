-- =====================================================
-- Customer Behavior Analysis - SQL Queries
-- =====================================================

-- 1. Revenue by Gender
SELECT gender, SUM(purchase_amount) AS revenue
FROM cleaned_data
GROUP BY gender;

-- 2. High-Spending Discount Users
SELECT customer_id, purchase_amount
FROM cleaned_data
WHERE discount_applied = 'Yes'
AND purchase_amount > (
    SELECT AVG(purchase_amount) FROM cleaned_data
);

-- 3. Top 5 Products by Highest Average Rating
SELECT item_purchased, AVG(review_rating) AS avg_rating
FROM cleaned_data
GROUP BY item_purchased
ORDER BY avg_rating DESC
LIMIT 5;

-- 4. Compare Average Purchase Amount (Standard vs Express Shipping)
SELECT shipping_type, AVG(purchase_amount) AS avg_purchase
FROM cleaned_data
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;

-- 5. Subscribers vs Non-Subscribers (Avg Spend & Total Revenue)
SELECT subscription_status,
AVG(purchase_amount) AS avg_spend,
SUM(purchase_amount) AS total_revenue
FROM cleaned_data
GROUP BY subscription_status;

-- 6. Top 5 Products with Highest Discount Usage Percentage
SELECT item_purchased,
(COUNT(CASE WHEN discount_applied = 'Yes' THEN 1 END) * 100.0 / COUNT(*)) AS discount_percentage
FROM cleaned_data
GROUP BY item_purchased
ORDER BY discount_percentage DESC
LIMIT 5;

-- 7. Customer Segmentation (New, Returning, Loyal)
SELECT 
CASE 
    WHEN previous_purchases <= 10 THEN 'New'
    WHEN previous_purchases BETWEEN 11 AND 30 THEN 'Returning'
    ELSE 'Loyal'
END AS customer_segment,
COUNT(*) AS total_customers
FROM cleaned_data
GROUP BY customer_segment;

-- 8. Top 3 Most Purchased Products Within Each Category (Using CTE)
WITH ranked_data AS (
    SELECT 
        category,
        item_purchased,
        COUNT(*) AS purchase_count,
        ROW_NUMBER() OVER (
            PARTITION BY category 
            ORDER BY COUNT(*) DESC
        ) AS rn
    FROM cleaned_data
    GROUP BY category, item_purchased
)
SELECT category, item_purchased, purchase_count
FROM ranked_data
WHERE rn <= 3;

-- 9. Repeat Buyers (>5 purchases) vs Subscription Behavior
SELECT subscription_status, COUNT(*) AS total_customers
FROM cleaned_data
WHERE previous_purchases > 5
GROUP BY subscription_status;

-- 10. Revenue Contribution by Age Group
SELECT age_group, SUM(purchase_amount) AS total_revenue
FROM cleaned_data
GROUP BY age_group;