 SELECT
    YEAR(OrderDate) AS Anio,
    COUNT(DISTINCT SalesOrderNumber) AS Pedidos,
    SUM(SalesAmount) AS Ingresos,
    SUM(TotalProductCost) AS Costos,
    SUM(SalesAmount - TotalProductCost) AS Beneficio_Bruto,
    ROUND(
        SUM(SalesAmount - TotalProductCost) * 100.0
        / NULLIF(SUM(SalesAmount), 0), 2
    ) AS Margen_Porcentaje
FROM dbo.FactInternetSales
GROUP BY YEAR(OrderDate)
ORDER BY Anio;