CREATE OR REFRESH MATERIALIZED VIEW gold_data_quality AS
SELECT
    COUNT(*)                                                        AS bronze_rows,
    COUNT(*) - COUNT(DISTINCT bill_id)                              AS duplicate_rows,
    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END)                  AS invalid_quantity_rows,
    SUM(CASE WHEN unit_price < 0 THEN 1 ELSE 0 END)                 AS negative_price_rows,
    SUM(CASE WHEN department IS NULL OR TRIM(department) = '' THEN 1 ELSE 0 END) AS missing_department_rows,
    SUM(CASE WHEN payer_type IS NULL OR TRIM(payer_type) = '' THEN 1 ELSE 0 END) AS missing_payer_rows,
    SUM(CASE WHEN total_amount IS NULL THEN 1 ELSE 0 END)           AS missing_amount_rows,
    (SELECT COUNT(*) FROM silver_billing_clean)                     AS clean_rows,
    (SELECT COUNT(*) FROM silver_billing_rejected)                  AS rejected_rows
FROM bronze_hospital_billing;