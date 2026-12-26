# Sales Data Analysis: Internship Project

Sales analysis using Excel, SQL, Python and Power BI.

## Structure

```
Internship-Project/
├── dataset/global_superstore_2016.xlsx           # Source data
├── excel/global_superstore_2016_analysis.xlsx    # Excel analysis
├── sql/sales_data_analysis.sql                   # SQL queries
├── python/
│   ├── analysis.py                               # Cleaning and basic analysis
│   └── sales_eda_regression.ipynb                # EDA and regression models
└── powerBI/
    ├── dashboard_key_insights.pbix               # Dashboard
    └── findings_and_recommendations.md           # Summary
```

## Datasets

- **Global Superstore 2016** (about 51,000 order rows, plus Returns and People sheets): used in Excel and `analysis.py`.
- **Microsoft Financial Sample** (700 rows, Sep 2013 to Dec 2014): used in the notebook, Power BI dashboard and findings summary.
- **SQL:** uses its own `sales` table. The script creates the table but doesn't load data into it.

## Components

**Excel:** data cleaning log, region pivot, descriptive statistics, top 10 sales and category revenue chart.

**SQL (MySQL):** aggregations, `GROUP BY` / `HAVING`, `CASE`, subqueries and a join with a `customer` table.

**Python:** `analysis.py` removes duplicates, fills missing values, totals sales by category, sorts by region and sales, and checks correlations. The notebook compares linear, log-linear and random forest regression.

**Power BI:** dashboard for sales, profit, margin and units. Findings are in [`findings_and_recommendations.md`](powerBI/findings_and_recommendations.md).

## How to run

Install the Python libraries:

```bash
pip install pandas openpyxl numpy matplotlib scikit-learn jupyter
```

- **Script:** `analysis.py` reads `global_superstore_2016.xlsx` from the current folder, so run `cd dataset` and then `python ../python/analysis.py`.
- **Notebook:** place `financial_data.csv` in `python/`, then open the notebook with `jupyter notebook`.
- **SQL:** run the table setup in MySQL, load your data into `sales`, then run the queries.
- **Excel and Power BI:** open the files in Microsoft Excel and Power BI Desktop.
