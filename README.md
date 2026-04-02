# 🛍️ Customer Behavior Analysis Dashboard

## 📊 Project Overview

This project analyzes customer shopping behavior using transactional data (~3,900 records). The goal is to extract meaningful insights about customer segments, spending patterns, product performance, and subscription behavior to support data-driven business decisions.

---

## 🛠️ Tools & Technologies Used

* Python (Pandas, NumPy)
* SQL (MySQL)
* Power BI

---

## 📂 Project Structure

* **data/** → Raw and cleaned datasets
* **notebooks/** → Data cleaning & preprocessing (Python)
* **sql/** → Business queries and analysis
* **dashboard/** → Power BI dashboard file
* **report/** → Project documentation (PDF)
* **images/** → Dashboard screenshots

---

## 🔍 Data Cleaning (Python)

* Loaded dataset using Pandas
* Handled missing values (Review Rating) using category-wise median
* Renamed columns to snake_case format
* Created new features:

  * `age_group`
  * `purchase_frequency_days`
* Removed redundant columns
* Prepared cleaned dataset for analysis

---

## 🧠 SQL Analysis (Business Questions)

* Revenue comparison by gender
* High-spending customers using discounts
* Top 5 products by average rating
* Shipping type vs purchase behavior
* Subscriber vs non-subscriber comparison
* Discount usage analysis
* Customer segmentation (New, Returning, Loyal)
* Top 3 products per category (using CTE & window functions)
* Repeat buyers vs subscription behavior
* Revenue contribution by age group

---

## 📊 Power BI Dashboard

The dashboard includes:

* KPI Cards (Total Customers, Avg Purchase, Avg Rating)
* Category-wise revenue visualization
* Subscription distribution
* Age group analysis
* Interactive slicers (Gender, Category, Shipping Type)

---

## 📈 Key Insights

* Clothing category generates the highest revenue
* Subscribers tend to spend more than non-subscribers
* Young adults contribute significantly to total revenue
* Discount usage influences product purchase behavior

---

## 💡 Business Recommendations

* Promote subscription benefits to increase revenue
* Focus on loyal and repeat customers
* Optimize discount strategies
* Highlight top-rated and best-selling products

---

## 📷 Dashboard Preview

![Dashboard](images/dashboard_screenshot.png)
