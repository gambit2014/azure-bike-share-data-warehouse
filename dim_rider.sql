USE bikeshare_dw;
GO

CREATE OR ALTER VIEW dbo.dim_rider AS
SELECT
    CAST(rider_id AS INT) AS rider_id,
    CAST(first AS VARCHAR(100)) AS first_name,
    CAST(last AS VARCHAR(100)) AS last_name,
    CAST(address AS VARCHAR(255)) AS address,
    CAST(birthday AS DATE) AS birthday,
    CAST(account_start_date AS DATE) AS account_start_date,
    CAST(account_end_date AS DATE) AS account_end_date,
    CAST(is_member AS BIT) AS is_member,
    DATEDIFF(YEAR, CAST(birthday AS DATE), CAST(account_start_date AS DATE)) AS age_at_account_start
FROM ext.rider;
GO

SELECT TOP 100 *
FROM dbo.dim_rider;
GO