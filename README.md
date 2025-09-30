\# 📊 **Task 6 — Sales Trend Analysis (MySQL Workbench)**



\## 🔍 **Objective:**



Analyze sales data stored in an `orders` table to calculate:-

1\. \*\*Monthly revenue\*\* (sum of order amounts, handling NULLs as 0)

2\. \*\*Monthly order volume\*\* (unique orders per month)

3\. \*\*Top 3 months by revenue\*\*



---



\## 🗂️ **Dataset:**

\- \*\*Source file\*\*: `data/orders.csv`

\- \*\*Columns\*\*:

&nbsp; - `order\_id` (INT)

&nbsp; - `order\_date` (DATE, format `YYYY-MM-DD`)

&nbsp; - `amount` (DECIMAL, order value; may contain NULLs)

&nbsp; - `product\_id` (INT)



---



\## ⚙️ **Setup Instructions (Step by Step)**



\### 1. **Create Database**

```sql



CREATE DATABASE IF NOT EXISTS sales\_analytics;

USE sales\_analytics;



\### 2. **Create Table**



CREATE TABLE IF NOT EXISTS orders (

&nbsp; order\_id INT,

&nbsp; order\_date DATE,

&nbsp; amount DECIMAL(12,2),

&nbsp; product\_id INT

);



\### 3. **Import Data :**



In MySQL Workbench:

* Right-click the sales\_analytics schema → Table Data Import Wizard
* Choose data/orders.csv
* Set destination table = orders
* Ensure columns match (order\_date → DATE, amount → DECIMAL(12,2))
* Finish import.



🧮 **Queries:** 



A) Monthly Revenue \& Order Volume :-



SELECT

&nbsp; DATE\_FORMAT(order\_date, '%Y') AS year,

&nbsp; DATE\_FORMAT(order\_date, '%m') AS month,

&nbsp; SUM(COALESCE(amount,0)) AS monthly\_revenue,

&nbsp; COUNT(DISTINCT order\_id) AS order\_volume

FROM orders

GROUP BY DATE\_FORMAT(order\_date, '%Y'), DATE\_FORMAT(order\_date, '%m')

ORDER BY year, month;



B) Top 3 Months by Revenue:-



SELECT

&nbsp; DATE\_FORMAT(order\_date, '%Y') AS year,

&nbsp; DATE\_FORMAT(order\_date, '%m') AS month,

&nbsp; SUM(COALESCE(amount,0)) AS monthly\_revenue

FROM orders

GROUP BY DATE\_FORMAT(order\_date, '%Y'), DATE\_FORMAT(order\_date, '%m')

ORDER BY monthly\_revenue DESC

LIMIT 3;



📤 **Export Results :-**



Run query in Workbench → Right-click Result Grid → Export Result set → CSV

Save as:

* outputs/monthly\_aggregates.csv
* outputs/top3\_months.csv



**📂 Repository Structure :-**



task6-sales-trend-analysis/

├─ data/

│  └─ orders.csv

├─ sql/

│  ├─ task6\_create\_table.sql

│  └─ task6\_aggregations\_mysql.sql

├─ outputs/

│  ├─ monthly\_aggregates.csv

│  └─ top3\_months.csv

└─ README.md



💡 **Key Learnings :-**



* COALESCE(amount,0) handles NULL values in revenue calculations.
* COUNT(DISTINCT order\_id) ensures unique order counts.
* DATE\_FORMAT(order\_date, '%Y-%m') is a clean way to group by year \& month.
* Using ORDER BY monthly\_revenue DESC LIMIT 3 extracts top performers.



✅ **Deliverables :-**



* **SQL scripts (sql/)**
* **Input dataset (data/orders.csv)**
* **Aggregated outputs (outputs/\*.csv)**
* **Documentation (README.md)**





