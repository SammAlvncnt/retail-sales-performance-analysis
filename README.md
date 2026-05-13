# Retail Sales Performance Analysis using SQL, Python, and Power BI

## Project Overview

This project focuses on analyzing retail sales performance using SQL, Python, and Power BI.  
The objective of this project is to identify sales trends, customer purchasing behavior, payment preferences, and the impact of discounts on overall business performance.

The project demonstrates an end-to-end Data Analyst workflow, starting from raw data cleaning to dashboard visualization and business insight generation.

---

# Tools Used
- SQL Server
- Power BI
- Google Colab
- Python (Pandas)

---

# Project Workflow
Raw Dataset -> Python Data Cleaning ->  SQL Analysis -> Power BI Dashboard -> Business Insight Recommendation
---
# Data Cleaning Process
The dataset was cleaned and transformed using Python and Pandas.

Cleaning process included:
- handling missing values
- removing unnecessary columns
- creating revenue calculations
- fixing column formatting
- preparing data for SQL analysis and dashboard visualization

Example revenue calculation:
df["revenue"] = df["quantity"] * df["price_per_unit"]

---

# SQL Analysis
Business analysis was performed using SQL Server.
Analysis included:

- total revenue analysis
- category performance analysis
- payment method analysis
- revenue by location
- sales trend analysis
- discount impact analysis
- transaction percentage analysis

Example SQL query:

SELECT 
    category,
    SUM(revenue) AS total_revenue
FROM retail_store_clean
GROUP BY category
ORDER BY total_revenue DESC;

# Dashboard Preview

The dashboard was built using Power BI to visualize:

- total revenue
- transaction metrics
- category performance
- payment method distribution
- revenue trends
- discount impact
- location comparison

Dashboard Screenshot:
<img width="1034" height="770" alt="dashboard" src="https://github.com/user-attachments/assets/38dbaf43-f4e9-4add-828b-a488efeb21bf" />

# Business Insights
- Online transactions generated higher revenue compared to in-store purchases, indicating increasing customer preference for digital shopping channels.
- Essential product categories contributed the largest portion of revenue, showing consistent customer demand for daily products.
- Digital Wallet and Credit Card were the most commonly used payment methods, reflecting strong adoption of cashless transactions.
- Discounted transactions contributed significantly to total sales, suggesting that promotional strategies positively influenced customer purchasing behavior.
- Revenue trends fluctuated across different periods, indicating potential seasonal purchasing patterns.

# Recommendations
- Improve online shopping experience and digital marketing strategies.
- Maintain inventory availability for high-performing product categories.
- Expand digital payment promotions and cashback campaigns.
- Optimize discount strategies carefully to balance revenue growth and profitability.

# Conclusion

This project demonstrates the complete workflow of a Data Analyst project, including data cleaning,
SQL-based business analysis, dashboard development, and business insight generation. The project also highlights the
importance of transforming raw transactional data into meaningful business insights that can support data-driven decision making.
