 USE AdventureWorksDW2025;
GO

WITH Clientes AS (
    SELECT
        CustomerKey,
        COUNT(DISTINCT SalesOrderNumber) AS Pedidos
    FROM dbo.FactInternetSales
    GROUP BY CustomerKey
)
SELECT
    COUNT(*) AS ClientesTotales,
    SUM(CASE WHEN Pedidos > 1 THEN 1 ELSE 0 END)
        AS ClientesRecurrentes,
    ROUND(
        100.0 * SUM(CASE WHEN Pedidos > 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS TasaRecompra
FROM Clientes;e