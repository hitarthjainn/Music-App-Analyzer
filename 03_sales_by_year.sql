SELECT
    STRFTIME('%Y', InvoiceDate) AS year,
    COUNT(*) AS number_of_invoices,
    ROUND(SUM(Total), 2) AS total_sales
FROM Invoice
GROUP BY year
ORDER BY year;
