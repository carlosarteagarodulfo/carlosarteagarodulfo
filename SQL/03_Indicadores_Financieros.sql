 SELECT
    SUM(SalesAmount) AS Ingresos_Totales,
    SUM(TotalProductCost) AS Costos_Totales,
    SUM(SalesAmount - TotalProductCost) AS Beneficio_Bruto,
    ROUND(
        SUM(SalesAmount - TotalProductCost) * 100.0
        / NULLIF(SUM(SalesAmount), 0), 2
    ) AS Margen_Bruto_Porcentaje,
    ROUND(
        SUM(SalesAmount)
        / COUNT(DISTINCT SalesOrderNumber), 2
    ) AS Ticket_Promedio
FROM dbo.FactInternetSales;