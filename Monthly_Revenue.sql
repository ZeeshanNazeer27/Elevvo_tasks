SELECT 
    DATE_FORMAT(i.InvoiceDate, '%Y-%m') AS Month,
    ROUND(SUM(i.Total), 2) AS MonthlyRevenue
FROM
    Invoice i
GROUP BY Month
ORDER BY Month;
