SELECT 
    (SELECT ROUND(SUM(Total), 2) FROM Invoice) AS TotalRevenue,
    (SELECT COUNT(CustomerId) FROM Customer) AS TotalCustomers,
    (SELECT ROUND(AVG(Total), 2) FROM Invoice) AS AvgOrderValue,
    (SELECT COUNT(InvoiceId) FROM Invoice) AS TotalInvoices;