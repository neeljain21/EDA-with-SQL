# EDA with SQL

Exploratory data analysis on a sales dataset using T-SQL. Covers everything from basic database exploration to customer and product reporting views. Built on top of a gold-layer data warehouse schema with three tables: `dim_customers`, `dim_products`, and `fact_sales`.

## Dataset

Three gold-layer CSV files are included in `datasets/csv-files/`:

| File | Description |
|------|-------------|
| `gold.dim_customers.csv` | Customer demographics — country, gender, birthdate, etc. |
| `gold.dim_products.csv` | Product catalog — category, subcategory, cost, product line |
| `gold.fact_sales.csv` | Sales transactions — order dates, quantities, prices, amounts |

## Scripts

| Script | What it does |
|--------|-------------|
| `00_init_database.sql` | Creates the database, schema, tables, and bulk loads the CSVs |
| `01_database_exploration.sql` | Lists all tables and inspects column metadata |
| `02_dimensions_exploration.sql` | Unique countries, categories, subcategories, and products |
| `03_date_range_exploration.sql` | Order date range, total months of data, customer age range |
| `04_measures_exploration.sql` | High-level KPIs: total sales, orders, quantity, customers |
| `05_magnitude_analysis.sql` | Revenue and volume broken down by country, gender, category |
| `06_ranking_analysis.sql` | Top/bottom products and customers by revenue and order count |
| `07_change_over_time_analysis.sql` | Monthly sales trends using YEAR/MONTH, DATETRUNC, and FORMAT |
| `08_cumulative_analysis.sql` | Running total of sales and moving average price by year |
| `09_performance_analysis.sql` | Year-over-year product performance vs prior year and product average |
| `10_data_segmentation.sql` | Products by cost bucket; customers segmented as VIP/Regular/New |
| `11_part_to_whole_analysis.sql` | Revenue share (%) by product category |
| `12_report_customers.sql` | View: full customer profile with segment, recency, AOV, monthly spend |
| `13_report_products.sql` | View: full product profile with segment, recency, AOR, monthly revenue |
| `14_extra_analysis.sql` | Margin by subcategory, purchase frequency distribution, revenue by age group |

## Key Findings

- **Bikes dominate revenue** — account for the vast majority of total sales; Accessories and Clothing are a much smaller slice
- **Top 5 products** generate a disproportionate share of revenue, classic long-tail distribution
- **VIP customers** (12+ months, >$5k spend) are a small group but the highest-value segment
- **Purchase frequency** is mostly low — most customers place only a handful of orders, few are repeat heavy-buyers
- **Margin analysis** reveals which subcategories have the highest markup relative to cost
- **Revenue by age group** shows which demographic brackets are the most active buyers

## Setup

1. Update the file paths in `00_init_database.sql` to match where you cloned this repo
2. Run `00_init_database.sql` in SSMS against the master database
3. Run scripts 01–14 in order — each one is self-contained

> Requires SQL Server with BULK INSERT permissions for the initial load.

## Stack

T-SQL · SQL Server · SSMS
