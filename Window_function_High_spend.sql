SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    c.Country,
    ROUND(SUM(i.Total), 2) AS TotalSpent,
    ROW_NUMBER() OVER (
        PARTITION BY c.Country
        ORDER BY SUM(i.Total) DESC
    ) AS CountryRank
FROM Invoice i
JOIN Customer c ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId, c.FirstName, c.LastName, c.Country
ORDER BY c.Country, CountryRank;
