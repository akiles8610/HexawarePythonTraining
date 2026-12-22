
# Set 1 – Retail Sales Reporting

## SQL Query Results

1. Top 5 Products by Revenue
   - Returns the five products with the highest total revenue.
   - Columns: product_name, total_revenue.

2. Month-wise Sales
   - Returns total sales grouped by month.
   - Columns: sales_month, monthly_sales.

3. Customers with More Than Three Orders
   - Returns customers who placed more than three orders.
   - Columns: customer_id, customer_name, total_orders.
   - Arun has four orders.

4. Average Basket Value per City
   - Calculates the average order value for each city.
   - Columns: city, average_basket_value.

5. Orders Without Payment
   - Returns orders without matching payment records.
   - Columns: order_id, order_date, customer_name.

6. Customers with No Orders
   - Returns customers who have never placed an order.
   - Divya is the expected customer.

7. Product Category Revenue Share
   - Calculates category revenue and its percentage of total revenue.
   - Columns: category, category_revenue, revenue_percentage.

8. Day with Highest Sales
   - Returns the date with the highest daily sales.
   - Columns: order_date, daily_sales.

## Functions

- UPPER(): Converts customer names into uppercase.
- CONCAT(): Combines customer name and city.
- DATEDIFF(): Calculates customer age in days.
- FORMAT(): Formats the order date.
- ROUND(): Rounds order amounts to two decimal places.

## NULL Behaviour

- COUNT(*) counts every row.
- COUNT(payment_id) counts only non-NULL payment IDs.
- AVG(amount) ignores NULL values.

## MongoDB Pipelines

1. Month-wise Sales: Groups sales by month.
2. Top Products: Finds the five highest-revenue products.
3. Average Basket Value: Calculates average order value per city.
