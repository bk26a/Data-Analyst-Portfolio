
USE AdventureWorksDW2025;
GO

-- 02: Customer Dimension Cleaning

SELECT
    CustomerKey,
    GeographyKey,
    MaritalStatus,
    YearlyIncome,
    TotalChildren,
    NumberChildrenAtHome,
    EnglishEducation,
    EnglishOccupation,
    HouseOwnerFlag,
    NumberCarsOwned,
    DateFirstPurchase,
    CommuteDistance

FROM dbo.DimCustomer

ORDER BY CustomerKey;
