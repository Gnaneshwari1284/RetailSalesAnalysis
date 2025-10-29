# 🛒 Retail Sales Data Cleaning & Analysis using MySQL

## 📊 Project Overview
This project focuses on **data cleaning**, **transformation**, and **sales performance analysis** using **MySQL**.  
The dataset (from Kaggle) represents retail transactions including regions, managers, and product-level sales.  
The goal is to uncover actionable business insights such as top-performing regions, products, and profit trends.

---

## 🧠 Dataset Source
**Dataset:** [Retail Sales Dataset (Kaggle)](https://www.kaggle.com/datasets/ankurzing/salesdata)

**Columns Used:**
- `Date` — Transaction date  
- `Region` — Geographic sales region  
- `Manager` — Regional sales manager  
- `Product` — Product category or item  
- `Quantity` — Number of units sold  
- `UnitCost` — Cost per unit  
- `UnitPrice` — Selling price per unit  

---

## ⚙️ Workflow Overview

### 🧹 Step 1 — Data Cleaning
- Removed duplicate and null records  
- Replaced blank region/manager fields with `"Unknown"`  
- Removed records with invalid (zero or negative) quantity or price values  

### 🧮 Step 2 — Feature Engineering
- Added **TotalRevenue = Quantity × UnitPrice**  
- Added **Profit = Quantity × (UnitPrice − UnitCost)**  

### 📈 Step 3 — Analysis Performed
Used MySQL aggregate and date functions to derive:
- **Total Revenue**
- **Monthly Sales Trends**
- **Region-wise Performance**
- **Top 5 Products by Revenue**
- **Manager-wise Profit**

---

## 💻 Tools & Technologies
| Component | Tool |
|------------|------|
| Database | MySQL 8.0 |
| Interface | MySQL Command Line / Workbench |
| Dataset | Kaggle CSV |
| Language | SQL |

---

## 🧩 Example Queries

```sql
-- Total Revenue
SELECT ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue FROM retail_sales;

-- Monthly Sales Trend
SELECT DATE_FORMAT(Date, '%Y-%m') AS Month,
       ROUND(SUM(Quantity * UnitPrice), 2) AS Monthly_Sales
FROM retail_sales
GROUP BY Month
ORDER BY Month;

-- Region-wise Revenue
SELECT Region, ROUND(SUM(Quantity * UnitPrice), 2) AS Revenue
FROM retail_sales
GROUP BY Region
ORDER BY Revenue DESC;

-- Top 5 Products by Revenue
SELECT Product, ROUND(SUM(Quantity * UnitPrice), 2) AS Product_Revenue
FROM retail_sales
GROUP BY Product
ORDER BY Product_Revenue DESC
LIMIT 5;

-- Manager-wise Profit
SELECT Manager, ROUND(SUM(Quantity * (UnitPrice - UnitCost)), 2) AS Total_Profit
FROM retail_sales
GROUP BY Manager
ORDER BY Total_Profit DESC;
