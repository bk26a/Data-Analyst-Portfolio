
USE AdventureWorksDW2025;
GO

-- 05: Geography Dimension Extraction

SELECT
    GeographyKey,
    City,
    StateProvinceName,
    EnglishCountryRegionName,
    SalesTerritoryKey

FROM dbo.DimGeography

ORDER BY GeographyKey;
