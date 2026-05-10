USE bikeshare_dw;
GO

CREATE OR ALTER VIEW dbo.fact_payment AS
SELECT
    CAST(p.payment_id AS INT) AS payment_id,
    CAST(p.rider_id AS INT) AS rider_id,

    CONVERT(INT, FORMAT(CAST(p.date AS DATE), 'yyyyMMdd')) AS payment_date_key,
    CAST(p.date AS DATE) AS payment_date,

    CAST(p.amount AS DECIMAL(10,2)) AS amount,

    DATEDIFF(
        YEAR,
        CAST(r.birthday AS DATE),
        CAST(r.account_start_date AS DATE)
    ) AS rider_age_at_account_start
FROM ext.payment p
LEFT JOIN ext.rider r
    ON CAST(p.rider_id AS INT) = CAST(r.rider_id AS INT)
WHERE p.date IS NOT NULL;
GO

SELECT TOP 100 *
FROM dbo.fact_payment;
GO