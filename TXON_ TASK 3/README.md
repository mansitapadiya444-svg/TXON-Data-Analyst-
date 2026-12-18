# TXON_03 - Exploratory analysis in Python

Week 3 of my TXON data analyst internship.

Notebook: `retail_sales_eda.ipynb`
Data: `retail_sales.csv`
Charts are also saved in the `charts` folder.

## What I did

- Loaded the CSV and checked the shape, data types, `describe`, and missing values.
- Dropped 12 rows with a blank quantity. Filled 22 blank discounts with 0 and 15 blank customer names with Unknown.
- Rows go from 900 to 888.
- Added Revenue, Profit, Profit Ratio and Order Month.

## Charts

1. Bar chart, revenue by category.
2. Line chart, revenue by month.
3. Histogram of profit ratio.
4. Box plot of profit ratio by category.

The notes under each chart are in the notebook. Short version: Furniture leads revenue, Nov is the peak month, and Clothing has the weakest margin.
