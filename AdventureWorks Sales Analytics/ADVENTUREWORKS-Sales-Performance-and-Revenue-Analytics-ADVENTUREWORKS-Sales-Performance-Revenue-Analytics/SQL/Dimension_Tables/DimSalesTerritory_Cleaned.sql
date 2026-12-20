USE AdventureWorksDW2025;
GO

SELECT
    SalesTerritoryKey,

    CASE
        WHEN SalesTerritoryRegion IS NULL
          OR LTRIM(RTRIM(SalesTerritoryRegion)) IN ('', 'NA')
        THEN 'Unknown'
        ELSE SalesTerritoryRegion
    END AS SalesTerritoryRegion,

    CASE
        WHEN SalesTerritoryCountry IS NULL
          OR LTRIM(RTRIM(SalesTerritoryCountry)) IN ('', 'NA')
        THEN 'Unknown'
        ELSE SalesTerritoryCountry
    END AS SalesTerritoryCountry,

    CASE
        WHEN SalesTerritoryGroup IS NULL
          OR LTRIM(RTRIM(SalesTerritoryGroup)) IN ('', 'NA')
        THEN 'Unknown'
        ELSE SalesTerritoryGroup
    END AS SalesTerritoryGroup

FROM dbo.DimSalesTerritory
ORDER BY SalesTerritoryKey;
