SELECT
    Employee.FirstName || ' ' || Employee.LastName AS sales_rep,
    COUNT(DISTINCT Customer.CustomerId) AS number_of_customers,
    ROUND(SUM(Invoice.Total), 2) AS total_sales
FROM Employee
JOIN Customer ON Employee.EmployeeId = Customer.SupportRepId
JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Employee.EmployeeId
ORDER BY total_sales DESC;
