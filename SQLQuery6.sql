create Database sales2;
use sales2;

CREATE TABLE online_sales (
    order_id    INT PRIMARY KEY,
    order_date  DATE,
    amount      DECIMAL(10,2),
    product_id  INT
);
;WITH seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM seq
    WHERE n < 1000      -- was 100
)
INSERT INTO online_sales (order_id, order_date, amount, product_id)
SELECT
    n AS order_id,
    DATEADD(DAY, (n - 1) % 365, CAST('2024-01-01' AS DATE)) AS order_date,
    CAST(100 + (n * 3 % 400) AS DECIMAL(10,2))              AS amount,      -- ~100–499
    100 + ((n - 1) % 20)                                    AS product_id   -- 100–119
FROM seq
OPTION (MAXRECURSION 1000);    -- was 100

SELECT *
FROM online_sales;

SELECT
    MONTH(order_date) AS order_month
FROM online_sales;

SELECT
    YEAR(order_date)              AS order_year,
    MONTH(order_date)             AS order_month,
    SUM(amount)                   AS monthly_revenue,
    COUNT(DISTINCT order_id)      AS monthly_order_volume
FROM online_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;


