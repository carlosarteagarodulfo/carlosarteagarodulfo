 SELECT
    COUNT(*) AS Total_Registros,
    COUNT(DISTINCT SalesOrderNumber) AS Total_Pedidos,
    COUNT(DISTINCT CustomerKey) AS Total_Clientes,
    COUNT(DISTINCT ProductKey) AS Total_Productos,
    MIN(OrderDate) AS Fecha_Inicial,
    MAX(OrderDate) AS Fecha_Final
FROM dbo.FactInternetSales;