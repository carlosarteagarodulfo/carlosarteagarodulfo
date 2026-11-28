SELECT
    COUNT(*) AS Total_Registros,
    COUNT(*) - COUNT(CustomerKey) AS Clientes_Nulos,
    COUNT(*) - COUNT(ProductKey) AS Productos_Nulos,
    COUNT(*) - COUNT(SalesAmount) AS Ingresos_Nulos,
    COUNT(*) - COUNT(TotalProductCost) AS Costos_Nulos,
    COUNT(*) - COUNT(OrderDate) AS Fechas_Nulas,
    SUM(CASE WHEN SalesAmount < 0 THEN 1 ELSE 0 END)
        AS Ventas_Negativas,
    SUM(CASE WHEN TotalProductCost < 0 THEN 1 ELSE 0 END)
        AS Costos_Negativos
FROM dbo.FactInternetSales;