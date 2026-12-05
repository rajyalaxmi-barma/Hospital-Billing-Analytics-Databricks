# Cleaning Rules

| Problem | Rule applied | Why |
|---|---|---|
| Duplicate bill rows (20) | SELECT DISTINCT | The same bill must be counted only once |
| Extra spaces / mixed case | INITCAP(TRIM(col)) | "  cardiology" and "PRIVATE INSURANCE" become "Cardiology" and "Private Insurance", so groups match |
| Blank department or payer type | COALESCE(NULLIF(INITCAP(TRIM(col)), ''), 'Unknown') | Keeps the row and its revenue instead of losing it |
| Blank total amount (15 rows) | COALESCE(total_amount, quantity x unit_price) | Can be calculated from quantity and price |
| Blank patient ID | Left as it is | The bill and its revenue are still valid |
| Zero or negative quantity (14 rows) | Rejected, with a reason | Impossible bill |
| Negative unit price (8 rows) | Rejected, with a reason | Impossible price |

## Reconciliation

Bronze rows 1,010 = Clean rows 968 + Rejected rows 22 + Duplicates removed 20
