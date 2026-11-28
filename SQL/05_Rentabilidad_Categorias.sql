SELECT
    c.EnglishProductCategoryName AS Categoria,
    SUM(v.OrderQuantity) AS Unidades_Vendidas,
    SUM(v.SalesAmount) AS Ingresos,
    SUM(v.TotalProductCost) AS Costos,
    SUM(v.SalesAmount - v.TotalProductCost) AS Beneficio_Bruto,
    ROUND(
        SUM(v.SalesAmount - v.TotalProductCost) * 100.0
        / NULLIF(SUM(v.SalesAmount), 0), 2
    ) AS Margen_Porcentaje
FROM dbo.FactInternetSales AS v
INNER JOIN dbo.DimProduct AS p
    ON v.ProductKey = p.ProductKey
INNER JOIN dbo.DimProductSubcategory AS s
    ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
INNER JOIN dbo.DimProductCategory AS c
    ON s.ProductCategoryKey = c.ProductCategoryKey
GROUP BY c.EnglishProductCategoryName
ORDER BY Ingresos DESC;