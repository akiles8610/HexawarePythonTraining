
# Set 2 – Insurance Policy Reporting

## SQL Query Results

1. Policies Expiring in Next 30 Days
   - Returns active policies expiring within the next 30 days.
   - Columns: policy_id, policy_number, customer_id, end_date.

2. Premium Collected per Product
   - Calculates total paid premium for each insurance product.
   - Columns: product_name, total_premium_collected.

3. Customers with More Than One Active Policy
   - Returns customers with multiple active policies.
   - Columns: customer_id, customer_name, active_policy_count.
   - Arun is expected to appear.

4. Claim Ratio per Product
   - Calculates claim amount as a percentage of collected premium.
   - Columns: product_name, total_claim_amount, total_premium, claim_ratio_percentage.

5. Policies Without Claims
   - Returns policies that have no matching claims.
   - Columns: policy_id, policy_number, status.

6. Average Premium by Age Band
   - Groups customers into age categories and calculates average premium.
   - Age bands: Below 30, 30-49, 50 and Above.

7. Monthly New Policies
   - Counts newly created policies by month.
   - Columns: policy_month, new_policies.

8. Top 5 Agents by Premium
   - Returns agents with the highest collected premiums.
   - Columns: agent_id, agent_name, total_premium.

## Functions

- DATEADD(): Adds days to a date.
- DATEDIFF(): Calculates the difference between dates.
- CASE: Creates age bands and policy statuses.
- CONCAT(): Masks policy numbers.
- RIGHT(): Extracts the last four policy-number characters.
- UPPER(): Converts customer names to uppercase.

## WHERE vs HAVING

- WHERE filters individual records before GROUP BY.
- HAVING filters grouped results after GROUP BY.

Example:
WHERE payment_status = 'Paid'
filters paid transactions.

HAVING SUM(amount) > 15000
filters policies whose grouped premium exceeds 15000.

## MongoDB Pipelines

1. Claims per Status: Counts claims in each status.
2. Average Settlement Time: Calculates average settlement days.
3. Top Three Damage Categories: Returns the three most common damage categories.
