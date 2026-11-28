USE AdventureWorksDW2025;
GO

WITH VentasAnuales AS (
    SELECT
        YEAR(OrderDate) AS Anio,
        SUM(SalesAmount) AS Ingresos,
        SUM(TotalProductCost) AS Costos
    FROM dbo.FactInternetSales
    GROUP BY YEAR(OrderDate)
),
Comparacion AS (
    SELECT
        *,
        LAG(Ingresos) OVER (
            ORDER BY Anio
        ) AS IngresosAnioAnterior
    FROM VentasAnuales
)
SELECT
    Anio,
    ROUND(Ingresos, 2) AS Ingresos,
    ROUND(Costos, 2) AS Costos,
    ROUND(Ingresos - Costos, 2) AS UtilidadBruta,
    CASE
        WHEN Anio IN (2012, 2013)
        THEN ROUND(
            100.0 * (Ingresos - IngresosAnioAnterior)
            / NULLIF(IngresosAnioAnterior, 0), 2
        )
        ELSE NULL
    END AS CrecimientoComparable
FROM Comparacion
ORDER BY Anio;