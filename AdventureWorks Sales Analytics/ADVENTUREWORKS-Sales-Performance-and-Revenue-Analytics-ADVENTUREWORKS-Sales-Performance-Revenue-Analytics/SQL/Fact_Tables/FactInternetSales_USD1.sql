
USE AdventureWorksDW2025;
GO

SELECT
    fis.ProductKey,
    fis.OrderDateKey,
    fis.CustomerKey,
    fis.CurrencyKey,
    dc.CurrencyAlternateKey AS CurrencyCode,
    fis.SalesTerritoryKey,
    fis.SalesOrderNumber,
    fis.SalesOrderLineNumber,
    fis.OrderQuantity,
    fis.SalesAmount AS OriginalSalesAmount,

    CAST(
        ROUND(
            CASE
                WHEN dc.CurrencyAlternateKey = 'USD'
                    THEN fis.SalesAmount

                WHEN dc.CurrencyAlternateKey = 'EUR'
                    THEN fis.SalesAmount * usd_rate.UnitsPerEUR

                WHEN dc.CurrencyAlternateKey IN ('AUD', 'CAD', 'GBP')
                    THEN
                        (fis.SalesAmount / source_rate.UnitsPerEUR)
                        * usd_rate.UnitsPerEUR

                WHEN dc.CurrencyAlternateKey = 'DEM'
                    THEN
                        (fis.SalesAmount / 1.95583)
                        * usd_rate.UnitsPerEUR

                WHEN dc.CurrencyAlternateKey = 'FRF'
                    THEN
                        (fis.SalesAmount / 6.55957)
                        * usd_rate.UnitsPerEUR
            END,
        2) AS DECIMAL(18,2)
    ) AS SalesAmount_USD

FROM dbo.FactInternetSales AS fis

INNER JOIN dbo.DimCurrency AS dc
    ON fis.CurrencyKey = dc.CurrencyKey

CROSS APPLY
(
    SELECT CONVERT(
        DATE,
        CONVERT(CHAR(8), fis.OrderDateKey),
        112
    ) AS OrderDate
) AS od

OUTER APPLY
(
    SELECT TOP 1
        UnitsPerEUR
    FROM dbo.HistoricalExchangeRates
    WHERE CurrencyCode = dc.CurrencyAlternateKey
      AND RateDate <= od.OrderDate
      AND UnitsPerEUR IS NOT NULL
    ORDER BY RateDate DESC
) AS source_rate

OUTER APPLY
(
    SELECT TOP 1
        UnitsPerEUR
    FROM dbo.HistoricalExchangeRates
    WHERE CurrencyCode = 'USD'
      AND RateDate <= od.OrderDate
      AND UnitsPerEUR IS NOT NULL
    ORDER BY RateDate DESC
) AS usd_rate

ORDER BY
    fis.OrderDateKey,
    fis.SalesOrderNumber,
    fis.SalesOrderLineNumber;
