WITH Compras_Clientes AS (
    SELECT
        CustomerKey,
        COUNT(DISTINCT SalesOrderNumber) AS Pedidos
    FROM dbo.FactInternetSales
    GROUP BY CustomerKey
)

SELECT
    CASE
        WHEN Pedidos = 1 THEN 'Compra unica'
        ELSE 'Cliente recurrente'
    END AS Segmento,
    COUNT(*) AS Total_Clientes,
    SUM(Pedidos) AS Total_Pedidos
FROM Compras_Clientes
GROUP BY
    CASE
        WHEN Pedidos = 1 THEN 'Compra unica'
        ELSE 'Cliente recurrente'
    END;