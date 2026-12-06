SELECT
    COUNT(*) AS number_of_invoices,
    ROUND(SUM(Total), 2) AS total_sales,
    ROUND(AVG(Total), 2) AS average_invoice
FROM Invoice;
