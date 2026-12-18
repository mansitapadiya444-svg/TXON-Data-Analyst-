# TXON_04 - Sales and operations dashboard

Week 4 of my TXON data analyst internship.

Open `Sales_Operations_Dashboard.xlsx` and stay on the Dashboard sheet. The slicers filter the KPI cards and all three charts together. The Pivot sheet holds the working pivot tables, and Sales Data is the cleaned file behind them.

`sales_data.csv` is the same cleaned data. `screenshots/dashboard.png` is the full dashboard.

## What is on the page

- KPI cards: Total Sales, Total Profit, Total Orders, Average Order Value
- Filters: Order Date, Region and Category
- Monthly sales line
- Sales by category
- Sales by region

Average order value is total sales divided by the number of orders, so it moves with the filters.

## Takeaways

- With no filter applied, sales are ₹23,25,720 across 888 orders. Profit is ₹8,17,811 and the average order is ₹2,619. Margin is 35.2%.
- West is the region to protect. East is where the store is lightest.
- Furniture carries the revenue number. A high order count in another category does not mean it is the main earner.
- Nov is the month that needs stock in place. Feb is the slow month.
- Clothing is the margin I would watch if someone pushes extra discount.

I built this in Excel with pivot tables and slicers so the filters actually change the numbers, and so the file opens without another tool.
