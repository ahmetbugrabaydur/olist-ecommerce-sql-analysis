# Olist Brazilian E-Commerce — SQL Analysis & Power BI Dashboard

An end-to-end data analytics project exploring the **Olist Brazilian E-Commerce** dataset. This project covers relational data modeling, 11 analytical SQL queries (from basic aggregations to multi-table JOINs, CTEs, and Window Functions), and an executive Power BI dashboard.

## Tools & Technologies
* **Database & SQL:** SQLite, DBeaver
* **SQL Concepts Used:** Aggregations (`SUM`, `COUNT`, `AVG`), `GROUP BY`, `HAVING`, `CASE WHEN`, Multi-table `JOIN`s, Common Table Expressions (`WITH` / CTE), Window Functions (`LAG`)
* **BI & Visualization:** Power BI Desktop (Power Query, Data Modeling, Interactive Dashboard)
* **Version Control:** Git & GitHub

---

## Data Model
Six core tables (`orders`, `order_items`, `order_payments`, `products`, `customers`, `product_category_name_translation`) were cleaned in Power Query and connected via primary/foreign key relationships in Power BI:

![Data Model](images/data_model.png)

---

## Interactive Dashboard
An executive summary dashboard tracking KPIs, monthly order trends, top-performing categories, payment methods, and customer concentration:

![Power BI Dashboard](images/dashboard.png)

---

## Key Business Insights
* **Overall Scale:** The dataset covers **99,441 orders** generating **16.01M BRL** in total payment value, with an average payment of **154.10 BRL**.
* **Seasonality & Black Friday Peak:** Month-over-month `LAG` analysis reveals a sharp surge in **November 2017**, where order volume jumped from **4,631** (October) to **7,544** orders.
* **Top Revenue Categories:** `health_beauty`, `watches_gifts`, `bed_bath_table`, `sports_leisure`, and `computers_accessories` lead overall product revenue.
* **Payment Behavior:** `credit_card` dominates total payment value, followed by `boleto`.
* **Order Value Distribution:** Using a CTE, **29,272 orders** were found to have a total payment value above the overall average, showing that a smaller share of higher-value orders pulls the average up.
* **Geographic Concentration:** Customer volume is heavily concentrated in major metropolitan hubs, led by **São Paulo** and **Rio de Janeiro**, followed by Belo Horizonte, Brasília, and Curitiba.

---

## Repository Structure
* `analysis.sql` — 11 commented SQL queries answering key business questions
* `olist_dashboard.pbix` — Interactive Power BI report file
* `images/data_model.png` — Relational data model diagram
* `images/dashboard.png` — Power BI dashboard preview