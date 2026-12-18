# TXON_02 - SQL extraction and aggregation

Week 2 of my TXON data analyst internship.

I used SQLite because it does not need a server install. The database is a small online store with four tables: customers, products, orders and order_items. Prices are in rupees. Order status is Delivered, Shipped, Cancelled or Returned.

## Files

- `schema.sql` builds the tables and loads the rows
- `queries.sql` has the queries I used
- `ecommerce.db` is the database after loading
- `outputs` has a text file and a screenshot for every query

To rebuild it, run `schema.sql` and then `queries.sql`.

## Queries

1. Filter customers in the West and sort them. Uses SELECT, WHERE, ORDER BY and LIMIT.
2. Products with unit price of 1000 or more.
3. Latest 10 delivered orders.
4. COUNT of orders by status, with GROUP BY.
5. Revenue and average quantity by category. Uses INNER JOIN, SUM, AVG, GROUP BY and HAVING (only categories over 50,000). Cancelled orders are excluded.
6. Top 8 buyers. Customers, orders and order items are joined with INNER JOIN.
7. LEFT JOIN to list customers who have never ordered.
8. Monthly revenue for delivered and shipped orders.

## What I found

- Customers in the West region. 10 rows. First row: customer_id=11, customer_name=Aarav Verma, city=Pune, signup_date=2025-09-08.
- Products priced at 1000 or more. 8 rows. First row: product_name=Office Chair, category=Furniture, unit_price=5499.
- Latest delivered orders. 10 rows. First row: order_id=1049, customer_id=36, order_date=2025-12-27, status=Delivered.
- How many orders in each status. 4 rows. First row: status=Delivered, order_count=127.
- Category revenue above 50000, cancelled orders left out. 3 rows. First row: category=Furniture, revenue=685009.4, avg_quantity=2.69.
- Top buyers using an inner join. 8 rows. First row: customer_name=Aarav Mehta, region=South, orders=7, total_spent=96874.7.
- Customers who never placed an order (left join). 6 rows. First row: customer_name=Amit Singh, city=Kochi, region=South.
- Monthly revenue for delivered and shipped orders. 12 rows. First row: month=2025-01, revenue=33212.15, orders=9.

Five customers have no orders at all, which is why the left join matters. An inner join would have hidden them. Cancelled orders are kept in the status count but I did not include them in revenue.
