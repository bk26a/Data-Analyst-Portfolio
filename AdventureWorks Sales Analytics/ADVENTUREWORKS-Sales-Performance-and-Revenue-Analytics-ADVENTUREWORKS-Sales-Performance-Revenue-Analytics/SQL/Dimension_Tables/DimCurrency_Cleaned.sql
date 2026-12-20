
USE AdventureWorksDW2025;
GO

SELECT
    p.ProductKey,
    p.ProductAlternateKey,
    p.EnglishProductName AS ProductName,

    -- Clean Product Color
    COALESCE(
        NULLIF(LTRIM(RTRIM(p.Color)), ''),
        'Not Available'
    ) AS ProductColor,

    -- Clean Product Size
    COALESCE(
        NULLIF(LTRIM(RTRIM(p.Size)), ''),
        'Not Available'
    ) AS ProductSize,

    -- Pricing Information
    p.StandardCost,
    p.ListPrice,
    p.DealerPrice,

    -- Clean Product Attributes
    COALESCE(
        NULLIF(LTRIM(RTRIM(p.ProductLine)), ''),
        'Not Available'
    ) AS ProductLine,

    COALESCE(
        NULLIF(LTRIM(RTRIM(p.Class)), ''),
        'Not Available'
    ) AS Class,

    COALESCE(
        NULLIF(LTRIM(RTRIM(p.Style)), ''),
        'Not Available'
    ) AS Style,

    COALESCE(
        NULLIF(LTRIM(RTRIM(p.ModelName)), ''),
        'Not Available'
    ) AS ModelName,

    -- Product Hierarchy
    COALESCE(
        sc.EnglishProductSubcategoryName,
        'Uncategorized'
    ) AS ProductSubcategory,

    COALESCE(
        pc.EnglishProductCategoryName,
        'Uncategorized'
    ) AS ProductCategory,

    -- Product Dates
    p.StartDate,
    p.EndDate,

    -- Product Status
    CASE
        WHEN p.Status IS NOT NULL
            THEN p.Status
        WHEN p.EndDate IS NULL
            THEN 'Current'
        ELSE 'Outdated'
    END AS ProductStatus

FROM dbo.DimProduct p

LEFT JOIN dbo.DimProductSubcategory sc
    ON p.ProductSubcategoryKey =
       sc.ProductSubcategoryKey

LEFT JOIN dbo.DimProductCategory pc
    ON sc.ProductCategoryKey =
       pc.ProductCategoryKey

ORDER BY
    p.ProductKey;
