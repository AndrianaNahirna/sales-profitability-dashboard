# Metric definitions and limitations

- Sales and Profit: sums of provided order-line values, in source currency (USD for the US sample).
- Implied Costs: Sales minus Profit, not audited cost of goods sold.
- Margin: sum(Profit) / sum(Sales), not average line margins.
- Orders: distinct Order ID; Customers: distinct Customer ID in filtered fact rows.
- AOV: Sales / distinct orders under the current filters. A category slice is the
  average category revenue per order containing that category, not full basket value.
- Repeat Customers: customers with at least two distinct orders within current filters;
  Repeat Customer % divides by observed customers in those filters. Not churn or lifetime retention.
- Average Line Discount: unweighted average of the provided line discount rates.
  Discount bands: 0%; (0,10%]; (10%,20%]; (20%,40%]; >40%.
- Loss Amount: positive magnitude of negative line profit only; not overall net loss.
- Loss-making Line %: negative-profit lines / all filtered lines.
- Avg Ship Days: average across observed orders of max order-line ship lag in context;
  dispatch lag, not delivery duration. Partial basket filters may change the max.
- Previous year: same calendar period last year; use contiguous date filters.
  YoY % is blank without prior observations; profit growth % is blank if prior profit <= 0.
  Use absolute profit change in that case. Check actual date coverage before comparisons.
- Region/Category Sales Share: share of selected regions/categories, intended for visuals
  grouped by that dimension, respecting other filters.
- Product key includes ID, name, category and subcategory to avoid collapsing inconsistent
  source identifiers. Customer key includes ID and segment; customer counts use original ID.
- Geographic key uses country, region, state and city (ship-to location); no customer residence claim.
- Source data are a fictitious sample, not a live business. No causal discount analysis,
  no verified delivery dates, no stock balances or independent COGS. Returns are not modelled;
  sales/profit reflect the Orders sheet as supplied, without a separate return adjustment.
