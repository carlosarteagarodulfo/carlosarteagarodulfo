 USE AdventureWorksDW2025;
GO

SELECT
    ROUND(SUM(SalesAmount), 2) AS IngresosTotales,
    ROUND(SUM(TotalProductCost), 2) AS CostoTotal,
    ROUND(SUM(SalesAmount - TotalProductCost), 2) AS UtilidadBruta,
    ROUND(100.0 * SUM(SalesAmount - TotalProductCost) /
        NULLIF(SUM(SalesAmount), 0), 2) AS MargenBruto,
    COUNT(DISTINCT SalesOrderNumber) AS CantidadPedidos,
    SUM(OrderQuantity) AS UnidadesVendidas,
    COUNT(DISTINCT CustomerKey) AS CantidadClientes,
    ROUND(SUM(SalesAmount) /
        NULLIF(COUNT(DISTINCT SalesOrderNumber), 0), 2) AS TicketPromedio
FROM dbo.FactInternetSales;