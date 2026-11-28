 SELECT
    c.CurrencyName AS Moneda,
    c.CurrencyAlternateKey AS Codigo,
    COUNT(*) AS Total_Registros
FROM dbo.FactInternetSales AS v
INNER JOIN dbo.DimCurrency AS c
    ON v.CurrencyKey = c.CurrencyKey
GROUP BY
    c.CurrencyName,
    c.CurrencyAlternateKey
ORDER BY Total_Registros DESC;