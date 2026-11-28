SELECT
    COUNT(*) AS TotalRegistros,
    COUNT(DISTINCT f.ProductKey) AS Productos,
    COUNT(DISTINCT f.CurrencyKey) AS Monedas,
    SUM(CASE
        WHEN f.UnitPrice = p.ListPrice THEN 1
        ELSE 0
    END) AS PreciosCoincidentes,
    SUM(CASE
        WHEN f.UnitPrice <> p.ListPrice
             OR p.ListPrice IS NULL THEN 1
        ELSE 0
    END) AS PreciosDiferentes,
    SUM(CASE
        WHEN f.ProductStandardCost <> p.StandardCost
             OR p.StandardCost IS NULL THEN 1
        ELSE 0
    END) AS CostosDiferentes
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimProduct AS p
    ON f.ProductKey = p.ProductKey;

    GO

    SELECT
    p.EnglishProductName AS Producto,
    c.CurrencyAlternateKey AS Moneda,
    COUNT(*) AS Registros,
    MIN(f.UnitPrice) AS PrecioMinimo,
    MAX(f.UnitPrice) AS PrecioMaximo,
    AVG(f.UnitPrice) AS PrecioPromedio,
    p.ListPrice AS PrecioLista
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimCurrency AS c
    ON f.CurrencyKey = c.CurrencyKey
INNER JOIN dbo.DimProduct AS p
    ON f.ProductKey = p.ProductKey
WHERE p.EnglishProductName = 'Mountain-200 Black, 46'
GROUP BY
    p.EnglishProductName,
    c.CurrencyAlternateKey,
    p.ListPrice
ORDER BY Moneda;

GO

SELECT
    f.ProductKey,
    p.EnglishProductName AS Producto,
    COUNT(DISTINCT f.CurrencyKey) AS CantidadMonedas,
    COUNT(*) AS Registros,
    MIN(f.UnitPrice) AS PrecioMinimo,
    MAX(f.UnitPrice) AS PrecioMaximo,
    p.ListPrice AS PrecioLista,
    SUM(CASE
        WHEN f.UnitPrice <> p.ListPrice THEN 1
        ELSE 0
    END) AS PreciosDiferentes
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimProduct AS p
    ON f.ProductKey = p.ProductKey
GROUP BY
    f.ProductKey,
    p.EnglishProductName,
    p.ListPrice
HAVING COUNT(DISTINCT f.CurrencyKey) > 1
ORDER BY PreciosDiferentes DESC,
         CantidadMonedas DESC;

         GO

         GO

-- Distribución de ingresos y costos por moneda

SELECT
    c.CurrencyKey,
    c.CurrencyAlternateKey AS CodigoMoneda,
    c.CurrencyName AS Moneda,
    COUNT(*) AS Registros,
    SUM(f.SalesAmount) AS Ingresos,
    SUM(f.TotalProductCost) AS Costos
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimCurrency AS c
    ON f.CurrencyKey = c.CurrencyKey
GROUP BY
    c.CurrencyKey,
    c.CurrencyAlternateKey,
    c.CurrencyName
ORDER BY Ingresos DESC;
