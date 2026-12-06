SELECT
    Genre.Name AS genre,
    SUM(InvoiceLine.Quantity) AS tracks_sold,
    ROUND(SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity), 2) AS total_sales
FROM InvoiceLine
JOIN Track ON InvoiceLine.TrackId = Track.TrackId
JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Genre.Name
ORDER BY total_sales DESC
LIMIT 10;
