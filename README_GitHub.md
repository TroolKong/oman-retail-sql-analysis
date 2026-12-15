# Oman Retail Sales Analysis (SQL)

A SQL analysis of 120 retail orders (September-November 2026) across four
Omani regions: Muscat, Sohar, Salalah, and Nizwa. Revenue per order is
`quantity * unit_price_omr`.

## Questions and findings

1. **Which region brings in the most revenue?**
   Salalah leads with 736.40 OMR, ahead of Sohar (636.10), Nizwa (588.00),
   and Muscat (536.30).

2. **Is revenue growing month to month?**
   No - it slips slightly each month: 851.90 OMR in September, 825.90 in
   October, and 819.00 in November.

3. **What are the top 5 products by revenue?**
   Detergent (576.30 OMR), Rice 5kg (540.00), Cooking Oil 1L (313.60),
   Tea 500g (313.20), and Dates 1kg (224.00). Rice sells more units than
   detergent (120 vs 113) but earns less - price beats volume.

4. **What is the average order value in each region?**
   Salalah customers spend the most per order (27.27 OMR), then Muscat
   (23.32), Sohar (18.71), and Nizwa (16.33). Nizwa has the most orders
   (36) but the smallest baskets, so Salalah's lead comes from bigger
   orders, not more of them.

5. **Which customers are repeat customers?**
   29 of 34 customers ordered more than once. The most frequent customer
   placed 9 orders.

6. **What share of revenue does each category bring in?**
   Grocery 43.2%, Household 31.2%, Beverages 20.4%, Stationery 5.2%.

## SQL skills used

- Aggregations: `SUM`, `AVG`, `COUNT`
- `GROUP BY` with `ORDER BY` and `LIMIT`
- `HAVING` to filter groups after aggregation (vs `WHERE` for rows)
- `substr` to extract year-month from dates
- A subquery to compute each category's share of the grand total

## Files

- `sales.csv` - the dataset
- `queries.sql` - the six queries
