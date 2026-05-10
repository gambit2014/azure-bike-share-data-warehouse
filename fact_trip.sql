USE bikeshare_dw;
GO

CREATE OR ALTER VIEW dbo.fact_trip AS
SELECT
    CAST(t.trip_id AS VARCHAR(100)) AS trip_id,
    CAST(t.rider_id AS INT) AS rider_id,
    CAST(t.start_station_id AS VARCHAR(50)) AS start_station_id,
    CAST(t.end_station_id AS VARCHAR(50)) AS end_station_id,

    CONVERT(INT, FORMAT(CAST(t.start_at AS DATE), 'yyyyMMdd')) AS start_date_key,
    CONVERT(INT, FORMAT(CAST(t.ended_at AS DATE), 'yyyyMMdd')) AS end_date_key,

    CAST(t.rideable_type AS VARCHAR(50)) AS rideable_type,
    CAST(t.start_at AS DATETIME2) AS started_at,
    CAST(t.ended_at AS DATETIME2) AS ended_at,

    DATEDIFF(
        MINUTE,
        CAST(t.start_at AS DATETIME2),
        CAST(t.ended_at AS DATETIME2)
    ) AS duration_minutes,

    DATEDIFF(
        YEAR,
        CAST(r.birthday AS DATE),
        CAST(t.start_at AS DATE)
    ) AS rider_age_at_ride,

    DATEPART(HOUR, CAST(t.start_at AS DATETIME2)) AS start_hour,

    CASE
        WHEN DATEPART(HOUR, CAST(t.start_at AS DATETIME2)) BETWEEN 5 AND 11 THEN 'Morning'
        WHEN DATEPART(HOUR, CAST(t.start_at AS DATETIME2)) BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN DATEPART(HOUR, CAST(t.start_at AS DATETIME2)) BETWEEN 17 AND 20 THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day
FROM ext.trip t
LEFT JOIN ext.rider r
    ON CAST(t.rider_id AS INT) = CAST(r.rider_id AS INT)
WHERE t.start_at IS NOT NULL
  AND t.ended_at IS NOT NULL;
GO

SELECT TOP 100 *
FROM dbo.fact_trip;
GO