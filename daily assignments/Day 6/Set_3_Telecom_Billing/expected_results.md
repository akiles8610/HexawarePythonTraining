
# Set 3 – Telecom Usage and Billing Reporting

## SQL Query Results

1. Total Call Minutes per Plan
   - Calculates total call duration for each plan.
   - Columns: plan_name, total_call_minutes.

2. Subscribers Exceeding Data Limit
   - Identifies subscribers whose total data usage exceeds their plan limit.
   - Columns: subscriber_id, subscriber_name, plan_name, data_limit_gb, total_data_used_gb.
   - Arun and Kumar are expected to exceed their limits.

3. Month-wise Revenue
   - Calculates monthly revenue from paid invoices.
   - Columns: revenue_month, monthly_revenue.

4. Invoices Overdue by More Than 15 Days
   - Returns unpaid invoices whose due dates are more than 15 days old.
   - Columns: invoice_id, subscriber_id, due_date, amount, payment_status.

5. Subscribers with No Usage
   - Finds subscribers without any call or data usage records.
   - Columns: subscriber_id, subscriber_name.
   - Ravi is expected to appear.

6. Average Revenue per User by Circle
   - Calculates average paid revenue per subscriber in each circle.
   - Columns: circle, average_revenue_per_user.

7. Plan Popularity
   - Counts subscribers using each plan.
   - Columns: plan_name, total_subscribers.

8. Top 10 Data Consumers
   - Returns the ten subscribers with the highest data consumption.
   - Columns: subscriber_id, subscriber_name, total_data_used_gb.

## Functions

- CONCAT(): Combines strings to format invoice numbers.
- RIGHT(): Extracts the last characters.
- FORMAT(): Formats invoice dates.
- DATEDIFF(): Calculates the difference between dates.
- DATEADD(): Calculates date boundaries.
- CASE: Determines invoice payment status.

## NULL Behaviour

- SUM() ignores NULL values.
- AVG() ignores NULL values.
- COUNT(*) counts every resulting row.
- COUNT(column) counts only non-NULL values.

Example:
A subscriber without usage records still appears because of LEFT JOIN.

For this subscriber:
- COUNT(*) = 1
- COUNT(data_used_mb) = 0
- SUM(data_used_mb) = NULL
- AVG(data_used_mb) = NULL

## MongoDB Pipelines

1. Hourly Usage: Groups data consumption by hour.
2. Average Session Length: Calculates average session duration.
3. Busiest Cell Tower: Identifies the tower with the highest number of usage events.
