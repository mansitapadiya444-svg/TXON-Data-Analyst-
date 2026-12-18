# TXON_01 - Retail sales cleaning and pivot summary

Week 1 of my TXON data analyst internship.

The workbook is `Retail_Sales_Analysis.xlsx`. Open the Summary sheet first if you only want the totals. The Notes sheet explains the cleaning.

## Raw file

The Raw Data sheet is the file as I received it.

- 220 real orders, plus 14 duplicate rows and 1 blank row (235 rows under the header)
- extra spaces and mixed capital letters in region, category, product and customer
- order dates in more than one format
- some prices saved as text with a ₹ sign

## Cleaning

On Clean Data I removed the duplicate and blank rows, trimmed the text, and made the dates and prices consistent. Revenue, cost, profit and profit margin are formulas:

- Revenue = Quantity x Unit Price x (1 - Discount)
- Cost = Quantity x Unit Cost
- Profit = Revenue - Cost
- Profit Margin = Profit / Revenue

## Formulas

The Summary sheet uses SUMIFS, COUNTIFS, AVERAGEIF and IF. The margin flag says Review when profit margin is under 25%, otherwise Healthy. There is also a two-condition SUMIFS (Electronics in West) and a two-condition COUNTIFS (Office Supplies in South).

## Pivot and charts

The Pivot sheet compares revenue and order count by region and month. The Charts sheet has:

- bar chart of revenue by region
- line chart of revenue by month
- pie chart of revenue by category

## What the numbers say

- Total revenue ₹5,76,468, profit ₹2,08,607, 220 orders. Average order value is ₹2,620. Overall margin is 36.2%.
- West is the top region (₹2,12,135). North is the lowest (₹94,822).
- Dec is the strongest month and Feb is the weakest.
- Furniture leads on revenue. Office Supplies has the most orders.
- Clothing has the weakest margin (28.0%), so that is the category I would review.
