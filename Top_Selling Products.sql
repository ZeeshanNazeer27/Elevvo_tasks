SELECT 
    t.TrackId,
    t.Name AS TrackName,
    a.Name AS ArtistName,
    al.Title AS AlbumTitle,
    t.UnitPrice AS EachPricePerUnit,
    SUM(il.Quantity) AS TotalUnitSold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS TotalRevenue
FROM
    InvoiceLine il
        JOIN
    Track t ON t.TrackId = il.TrackId
        JOIN
    Album al ON t.AlbumId = al.AlbumId
        JOIN
    Artist a ON a.ArtistId = al.ArtistId
GROUP BY t.TrackId , t.Name , al.Title , a.Name , t.UnitPrice
ORDER BY TotalRevenue DESC
LIMIT 10;