DECLARE @Year INT = 2004

IF OBJECT_ID('tempdb..#Calendar') IS NOT NULL DROP TABLE #Calendar

CREATE TABLE #Calendar (
    [Date] DATE,
    DayOfYear INT,
    Week INT,
    DayOfWeek INT,
    Month INT,
    DayOfMonth INT
)

declare @StartDate DATE = datefromparts(@Year, 1, 1)
declare @EndDate DATE = datefromparts(@Year, 12, 31)

while @StartDate <= @EndDate
begin
    insert into #Calendar
    select
        @StartDate,
        datepart(dayofyear, @StartDate),
        datepart(week, @StartDate),
        datepart(weekday, @StartDate),
        datepart(month, @StartDate),
        datepart(day, @StartDate)

    SET @StartDate = dateadd(DAY, 1, @StartDate)
END

SELECT * FROM #Calendar ORDER BY [Date]
