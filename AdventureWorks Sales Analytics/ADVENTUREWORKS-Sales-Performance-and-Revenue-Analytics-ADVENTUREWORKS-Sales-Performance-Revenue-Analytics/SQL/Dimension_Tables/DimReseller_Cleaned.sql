
USE AdventureWorksDW2025;
GO

-- 03: Reseller Dimension Extraction

SELECT
    ResellerKey,
    GeographyKey,
    ResellerName,
    BusinessType,
    NumberEmployees,
    OrderFrequency,
    FirstOrderYear,
    LastOrderYear,
    ProductLine,
    AnnualSales,
    AnnualRevenue,
    YearOpened

FROM dbo.DimReseller

ORDER BY ResellerKey;
