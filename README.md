# UK Retail Analytics

## 📊 Project Overview

UK Retail Analytics is an end-to-end data analytics project designed to analyse retail sales performance across customers, products, stores, regions, and sales representatives.

The project demonstrates how SQL and Power BI can be used together to transform transactional retail data into meaningful business insights and actionable recommendations.

The analysis covers revenue, orders, profit, customers, products, stores, sales representatives, and returns.

---

## 🎯 Business Objective

The objective of this project is to provide management with a clear view of overall retail performance and identify opportunities to improve revenue, profitability, customer retention, store performance, and operational efficiency.

The analysis focuses on questions such as:

- How is overall revenue performing?
- Which product categories generate the most revenue?
- Which products and customers contribute the most revenue?
- Which stores and regions perform best?
- How do sales representatives perform?
- Which customers place the most orders?
- Which customers have the highest average order value?
- How does revenue change over time?
- Where are there opportunities to reduce returns?
- What actions could improve business performance?

---

## 🛠️ Tools & Technologies

- MySQL — Data exploration, cleaning, analysis and business queries
- SQL — Joins, aggregations, CTEs, window functions and ranking
- Power BI — Data modelling, DAX, interactive dashboards and visualisation
- Git & GitHub — Project version control and portfolio presentation

---

## 🗂️ Dataset

The project uses a relational retail dataset consisting of multiple interconnected tables:

- `customers`
- `orders`
- `order_items`
- `products`
- `stores`
- `sales_reps`
- `returns`

The relational structure allows analysis across different areas of the business while maintaining a consistent analytical model.

---

## 🧮 Key Metrics

The Power BI dashboard tracks several key performance indicators:

| KPI                 | Description                         |
| ------------------- | ----------------------------------- |
| Total Revenue       | Total sales revenue generated       |
| Total Orders        | Number of unique orders             |
| Total Customers     | Number of unique customers          |
| Total Products      | Number of unique products           |
| Total Profit        | Total profit generated              |
| Profit Margin       | Profit as a percentage of revenue   |
| Average Order Value | Average revenue generated per order |

---

# 📈 Power BI Dashboards

The Power BI report contains four interactive dashboards.

## 1. Executive Dashboard

Provides a high-level overview of business performance.

### Key analysis

- Monthly Revenue Trend
- Revenue by Product Category
- Revenue by Payment Method
- Top 10 Products by Revenue
- Revenue by Region
- Overall Revenue, Orders, Customers, Profit and Profit Margin

### Filters

- Year
- Region
- Category

## 2. Sales Performance

Focuses on sales representative performance.

### Key analysis

- Revenue by Sales Representative
- Profit by Sales Representative
- Revenue vs Profit by Sales Representative
- Monthly Revenue Performance
- Orders by Sales Representative

### Filters

- Sales Representative
- Year
- Region

This dashboard helps identify high-performing sales representatives and compare revenue, profitability and order activity.

## 3. Product & Customer Analysis

Examines product performance and customer purchasing behaviour.

### Key analysis

- Top 10 Products by Revenue
- Revenue by Product Category
- Units Sold by Category
- Top 10 Products by Profit
- Top 10 Customers by Revenue
- Monthly Customer & Order Trend

### Filters

- Year
- Category
- Region

This dashboard provides insight into which products and customers contribute most to business performance.

## 4. Store Performance

Focuses on the performance of individual stores, store types and regions.

### Key analysis

- Revenue by Store
- Profit by Store
- Revenue by Store Type
- Orders by Store
- Revenue by Region
- Monthly Store Revenue Trend

### Filters

- Year
- Region
- Store Type

This dashboard helps management identify high-performing locations and compare store performance across regions and store types.

# 🔍 SQL Analysis

SQL was used to perform detailed analysis before building the Power BI dashboards.

Key analytical techniques included:

- `JOIN` operations across relational tables
- `GROUP BY` aggregations
- `COUNT(DISTINCT ...)`
- Revenue and profit calculations
- Average Order Value calculations
- Customer analysis
- Product ranking
- Store performance analysis
- Sales representative analysis
- Return analysis
- `CTEs`
- Window functions
- `RANK()`
- `ROW_NUMBER()`
- Filtering and ranking using `ORDER BY` and `LIMIT`

# 💡 Key Business Insights

The analysis identified several important areas of business performance.

### 1. Revenue performance

Revenue remained relatively stable, highlighting the importance of identifying additional opportunities for sustainable growth.

### 2. Product category performance

Some product categories make substantially stronger contributions to overall revenue than others, creating opportunities to prioritise high-performing categories while investigating weaker ones.

### 3. Product profitability

The products generating the most revenue are not necessarily the products generating the most profit. Analysing both metrics provides a better understanding of product-level performance.

### 4. Store performance

Store performance varies across locations, creating opportunities to investigate and replicate the practices of high-performing stores.

### 5. Customer value

Customers differ significantly in their purchasing behaviour. Revenue, order frequency and Average Order Value provide complementary measures of customer value.

### 6. Sales representative performance

Sales representatives show differences in revenue, order activity and profitability. Comparing multiple performance indicators provides a more balanced assessment than revenue alone.

### 7. Returns

Return patterns provide an opportunity to investigate operational issues such as incorrect items, product selection and fulfilment accuracy.

### 8. Seasonal performance

Monthly trends can be used to identify periods of stronger and weaker demand, supporting improved inventory and promotional planning.

# 🚀 Business Recommendations

Based on the analysis, the following recommendations were identified:

### 1. Invest in high-performing categories

Maintain strong inventory availability and targeted marketing for high-performing categories while investigating weaker categories to understand whether pricing, product selection, demand or marketing is limiting performance.

### 2. Improve seasonal planning

Use historical revenue patterns to improve inventory forecasting and promotional planning during high- and low-demand periods.

### 3. Replicate successful store practices

Investigate the factors behind high-performing stores and identify practices that could be applied to lower-performing locations.

### 4. Reduce avoidable returns

Investigate common return reasons and improve picking, packing, product information and fulfilment processes to reduce preventable returns.

### 5. Strengthen customer retention

Use customer purchasing behaviour to identify high-value and frequent customers and develop targeted retention, loyalty and cross-selling strategies.

### 6. Improve sales team performance

Identify successful sales practices among high-performing representatives and share those practices across the wider sales team.

# 📁 Project Structure

UK-Retail-Analytics/
│
├── data/
│ └── raw/
│ ├── customers.csv
│ ├── orders.csv
│ ├── order_items.csv
│ ├── products.csv
│ ├── returns.csv
│ ├── sales_reps.csv
│ └── stores.csv
│
├── sql/
│ ├── 01_data_quality.sql
│ ├── 02_sales_analysis.sql
│ ├── 03_product_analysis.sql
│ ├── 04_customer_analysis.sql
│ ├── 05_store_analysis.sql
│ ├── 06_sales_rep_analysis.sql
│ └── 07_returns_analysis.sql
│
├── powerbi/
│ └── UK_Retail_Analytics.pbix
│
├── insights/
│ └── business_insights.md
│
├── screenshots/
│ ├── executive_dashboard.png
│ ├── sales_performance.png
│ ├── product_customer_analysis.png
│ └── store_performance.png
│
└── README.md

# 📌 Project Outcome

This project demonstrates an end-to-end analytics workflow:

Raw Retail Data
↓
MySQL
↓
Data Exploration & SQL Analysis
↓
Data Modelling
↓
DAX
↓
Power BI
↓
Interactive Dashboards
↓
Business Insights
↓
Recommendations

The project demonstrates practical skills in SQL, relational data analysis, data modelling, DAX, Power BI visualisation and business intelligence.

## 👤 Author

Olumayokun Ogunfowora

Data Analyst | Business Intelligence | SQL | Power BI

## 📄 License

This project is intended for educational and portfolio purposes.
