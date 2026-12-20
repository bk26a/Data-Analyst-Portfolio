
USE AdventureWorksDW2025;
GO

-- 04: Employee Dimension Extraction

SELECT
    EmployeeKey,
    SalesTerritoryKey,
    FirstName,
    LastName,
    Title,
    SalesPersonFlag,
    DepartmentName

FROM dbo.DimEmployee

ORDER BY EmployeeKey;
