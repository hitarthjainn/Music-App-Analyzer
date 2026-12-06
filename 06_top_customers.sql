SELECT
    Customer.FirstName || ' ' || Customer.LastName AS customer,
    Customer.Country AS country,
    COUNT(Invoice.InvoiceId) AS number_of_invoices,
    ROUND(SUM(Invoice.Total), 2) AS total_spent
FROM Customer
JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.CustomerId
ORDER BY total_spent DESC
LIMIT 10;
