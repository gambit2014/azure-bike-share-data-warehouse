USE bikeshare_dw;
GO

CREATE OR ALTER VIEW dbo.dim_date AS
WITH all_dates AS (
    SELECT CAST(start_at AS DATE) AS full_date
    FROM ext.trip
    WHERE start_at IS NOT NULL

    UNION

    SELECT CAST(ended_at AS DATE) AS full_date
    FROM ext.trip
    WHERE ended_at IS NOT NULL

    UNION

    SELECT CAST(date AS DATE) AS full_date
    FROM ext.payment
    WHERE date IS NOT NULL
)
SELECT
    CONVERT(INT, FORMAT(full_date, 'yyyyMMdd')) AS date_key,
    full_date,
    DATEPART(YEAR, full_date) AS year,
    DATEPART(QUARTER, full_date) AS quarter,
    DATEPART(MONTH, full_date) AS month,
    DATENAME(MONTH, full_date) AS month_name,
    DATEPART(DAY, full_date) AS day,
    DATEPART(WEEKDAY, full_date) AS day_of_week,
    DATENAME(WEEKDAY, full_date) AS day_name,
    CASE
        WHEN DATENAME(WEEKDAY, full_date) IN ('Saturday', 'Sunday') THEN CAST(1 AS BIT)
        ELSE CAST(0 AS BIT)
    END AS is_weekend
FROM all_dates;
GO

SELECT TOP 100 *
FROM dbo.dim_date
ORDER BY full_date;
GO