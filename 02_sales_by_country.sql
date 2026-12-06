SELECT
    BillingCountry AS country,
    COUNT(*) AS number_of_invoices,
    ROUND(SUM(Total), 2) AS total_sales
FROM Invoice
GROUP BY BillingCountry
ORDER BY total_sales DESC
LIMIT 10;
