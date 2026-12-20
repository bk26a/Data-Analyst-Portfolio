
USE AdventureWorksDW2025;
GO

-- 07: Date Dimension Extraction

SELECT
    DateKey,
    FullDateAlternateKey,
    EnglishDayNameOfWeek,
    DayNumberOfMonth,
    WeekNumberOfYear,
    EnglishMonthName,
    MonthNumberOfYear,
    CalendarQuarter,
    CalendarYear,
    CalendarSemester

FROM dbo.DimDate

ORDER BY DateKey;
