WITH customer_totals AS (
    SELECT
        Customer.CustomerId,
        Customer.FirstName || ' ' || Customer.LastName AS customer,
        SUM(Invoice.Total) AS total_spent
    FROM Customer
    JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
    GROUP BY Customer.CustomerId
)
SELECT
    customer,
    ROUND(total_spent, 2) AS total_spent
FROM customer_totals
WHERE total_spent > (SELECT AVG(total_spent) FROM customer_totals)
ORDER BY total_spent DESC;
