
USE AdventureWorksDW2025;
GO

SELECT
    frs.ProductKey,
    frs.OrderDateKey,
    frs.ResellerKey,
    frs.EmployeeKey,
    frs.CurrencyKey,
    dc.CurrencyAlternateKey AS CurrencyCode,
    frs.SalesTerritoryKey,
    frs.SalesOrderNumber,
    frs.SalesOrderLineNumber,
    frs.OrderQuantity,
    frs.SalesAmount AS OriginalSalesAmount,

    CAST(
        ROUND(
            CASE
                WHEN dc.CurrencyAlternateKey = 'USD'
                    THEN frs.SalesAmount

                WHEN dc.CurrencyAlternateKey = 'EUR'
                    THEN frs.SalesAmount * usd_rate.UnitsPerEUR

                WHEN dc.CurrencyAlternateKey IN ('AUD', 'CAD', 'GBP')
                    THEN
                        (frs.SalesAmount / source_rate.UnitsPerEUR)
                        * usd_rate.UnitsPerEUR

                WHEN dc.CurrencyAlternateKey = 'DEM'
                    THEN
                        (frs.SalesAmount / 1.95583)
                        * usd_rate.UnitsPerEUR

                WHEN dc.CurrencyAlternateKey = 'FRF'
                    THEN
                        (frs.SalesAmount / 6.55957)
                        * usd_rate.UnitsPerEUR
            END,
        2) AS DECIMAL(18,2)
    ) AS SalesAmount_USD

FROM dbo.FactResellerSales AS frs

INNER JOIN dbo.DimCurrency AS dc
    ON frs.CurrencyKey = dc.CurrencyKey

CROSS APPLY
(
    SELECT CONVERT(
        DATE,
        CONVERT(CHAR(8), frs.OrderDateKey),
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
    frs.OrderDateKey,
    frs.SalesOrderNumber,
    frs.SalesOrderLineNumber;
