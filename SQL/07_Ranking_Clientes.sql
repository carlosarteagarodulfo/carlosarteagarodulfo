SELECT TOP 10
    c.CustomerKey AS ID_Cliente,
    CONCAT(c.FirstName, ' ', c.LastName) AS Cliente,
    COUNT(DISTINCT v.SalesOrderNumber) AS Pedidos,
    SUM(v.SalesAmount) AS Ingresos,
    SUM(v.SalesAmount - v.TotalProductCost) AS Beneficio_Bruto
FROM dbo.FactInternetSales AS v
INNER JOIN dbo.DimCustomer AS c
    ON v.CustomerKey = c.CustomerKey
GROUP BY
    c.CustomerKey,
    c.FirstName,
    c.LastName
ORDER BY Ingresos DESC;