USE bikeshare_dw;
GO

CREATE OR ALTER VIEW dbo.dim_station AS
SELECT
    CAST(station_id AS VARCHAR(50)) AS station_id,
    CAST(name AS VARCHAR(255)) AS name,
    CAST(latitude AS FLOAT) AS latitude,
    CAST(longitude AS FLOAT) AS longitude
FROM ext.station;
GO

SELECT TOP 100 *
FROM dbo.dim_station;
GO