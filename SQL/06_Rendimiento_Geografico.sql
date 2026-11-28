SELECT
    t.SalesTerritoryCountry AS Pais,
    COUNT(DISTINCT v.CustomerKey) AS Clientes,
    COUNT(DISTINCT v.SalesOrderNumber) AS Pedidos,
    SUM(v.SalesAmount) AS Ingresos,
    SUM(v.TotalProductCost) AS Costos,
    SUM(v.SalesAmount - v.TotalProductCost) AS Beneficio_Bruto,
    ROUND(
        SUM(v.SalesAmount - v.TotalProductCost) * 100.0
        / NULLIF(SUM(v.SalesAmount), 0), 2
    ) AS Margen_Porcentaje
FROM dbo.FactInternetSales AS v
INNER JOIN dbo.DimSalesTerritory AS t
    ON v.SalesTerritoryKey = t.SalesTerritoryKey
GROUP BY t.SalesTerritoryCountry
ORDER BY Ingresos DESC;