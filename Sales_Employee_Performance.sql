SELECT 
    CONCAT(e.FirstName , ' ' , e.LastName) AS EmployeeName,
    ROUND(SUM(i.Total), 2) AS TotalRevenue
FROM Invoice i
JOIN Customer c ON i.CustomerId = c.CustomerId
JOIN Employee e ON c.SupportRepId = e.EmployeeId
GROUP BY e.EmployeeId, e.FirstName, e.LastName
ORDER BY TotalRevenue DESC;
