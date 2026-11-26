-- Market Price Competitiveness Analysis
-- Benchmark: Exact Commodity + Variety + Grade
-- Comparison: Market Modal Price vs Product Average Price
-- Note: Preliminary price comparison, not confirmed procurement opportunity

WITH product_benchmark AS (
    SELECT Commodity, Variety, Grade,
        AVG(Modal_x0020_Price) AS Average_Product_Price
    FROM mandi_price
    GROUP BY Commodity, Variety, Grade
),
market_prices AS (
    SELECT State, District, Market, Commodity, Variety, Grade,
        AVG(Modal_x0020_Price) AS Market_Modal_Price
    FROM mandi_price
    GROUP BY State, District, Market, Commodity, Variety, Grade
)
SELECT m.Commodity, m.Variety, m.Grade, m.State, m.District, m.Market,
    ROUND(m.Market_Modal_Price, 2) AS Market_Price,
    ROUND(b.Average_Product_Price, 2) AS Benchmark_Price,
    ROUND(
        (b.Average_Product_Price - m.Market_Modal_Price)
        / b.Average_Product_Price * 100,
        2
    ) AS Discount_Percent
FROM market_prices m
JOIN product_benchmark b
    ON m.Commodity = b.Commodity
    AND m.Variety = b.Variety
    AND m.Grade = b.Grade
WHERE m.Market_Modal_Price < b.Average_Product_Price
ORDER BY Discount_Percent DESC
LIMIT 20;



WITH market_prices AS (
    SELECT Commodity, Variety, Grade, State, District, Market,
        AVG(Modal_x0020_Price) AS Market_Price
    FROM mandi_price
    GROUP BY
        Commodity, Variety, Grade, State, District, Market
),

product_benchmark AS (
    SELECT Commodity, Variety, Grade,
        AVG(Market_Price) AS Benchmark_Price,
        COUNT(*) AS Number_of_Markets
    FROM market_prices
    GROUP BY Commodity, Variety, Grade
)

SELECT m.Commodity,
    m.Variety, m.Grade, m.State, m.District, m.Market,
    ROUND(m.Market_Price, 2) AS Market_Price,
    ROUND(b.Benchmark_Price, 2) AS Benchmark_Price,
    b.Number_of_Markets,
    ROUND(
        (b.Benchmark_Price - m.Market_Price)
        / b.Benchmark_Price * 100,
        2
    ) AS Discount_Percent
FROM market_prices m
JOIN product_benchmark b
    ON m.Commodity = b.Commodity
    AND m.Variety = b.Variety
    AND m.Grade = b.Grade
WHERE m.Market_Price < b.Benchmark_Price
  AND b.Number_of_Markets >= 3
ORDER BY Discount_Percent DESC
LIMIT 20;


WITH market_prices AS (
    SELECT Commodity, Variety, Grade, State, District, Market,
        AVG(Modal_x0020_Price) AS Market_Price
    FROM mandi_price
    GROUP BY
        Commodity, Variety, Grade, State, District, Market
),

product_benchmark AS (
    SELECT Commodity, Variety, Grade,
        AVG(Market_Price) AS Benchmark_Price,
        COUNT(*) AS Number_of_Markets
    FROM market_prices
    GROUP BY Commodity, Variety, Grade
)

SELECT m.Commodity,
    m.Variety, m.Grade, m.State, m.District, m.Market,
    ROUND(m.Market_Price, 2) AS Market_Price,
    ROUND(b.Benchmark_Price, 2) AS Benchmark_Price,
    b.Number_of_Markets,
    ROUND(
        (b.Benchmark_Price - m.Market_Price)
        / b.Benchmark_Price * 100,
        2
    ) AS Discount_Percent
FROM market_prices m
JOIN product_benchmark b
    ON m.Commodity = b.Commodity
    AND m.Variety = b.Variety
    AND m.Grade = b.Grade
WHERE m.Market_Price < b.Benchmark_Price
  AND b.Number_of_Markets >= 3
ORDER BY Discount_Percent DESC
LIMIT 20;



-- Market-wise Competitive Coverage
-- Excludes suspicious Bhikhiwind Raddish record for sensitivity analysis

WITH market_prices AS (
    SELECT
        Commodity,
        Variety,
        Grade,
        State,
        District,
        Market,
        AVG(Modal_x0020_Price) AS Market_Price
    FROM mandi_price
    WHERE NOT (
        Commodity = 'Raddish'
        AND Variety = 'Raddish'
        AND Grade = 'Local'
        AND State = 'Punjab'
        AND District = 'Tarntaran'
        AND Market = 'Bhikhiwind APMC'
    )
    GROUP BY
        Commodity, Variety, Grade,
        State, District, Market
),

product_benchmark AS (
    SELECT
        Commodity,
        Variety,
        Grade,
        AVG(Market_Price) AS Benchmark_Price,
        COUNT(*) AS Number_of_Markets
    FROM market_prices
    GROUP BY Commodity, Variety, Grade
),

product_comparison AS (
    SELECT
        m.State,
        m.District,
        m.Market,
        m.Commodity,
        m.Variety,
        m.Grade,
        m.Market_Price,
        b.Benchmark_Price,
        CASE
            WHEN m.Market_Price < b.Benchmark_Price
            THEN 1 ELSE 0
        END AS Is_Competitive,
        CASE
            WHEN m.Market_Price < b.Benchmark_Price
            THEN (b.Benchmark_Price - m.Market_Price)
                 / b.Benchmark_Price * 100
            ELSE NULL
        END AS Discount_Percent
    FROM market_prices m
    JOIN product_benchmark b
        ON m.Commodity = b.Commodity
        AND m.Variety = b.Variety
        AND m.Grade = b.Grade
    WHERE b.Number_of_Markets >= 3
)

SELECT
    State,
    District,
    Market,
    COUNT(*) AS Total_Comparable_Products,
    SUM(Is_Competitive) AS Competitive_Products,
    ROUND(
        SUM(Is_Competitive) * 100.0 / COUNT(*), 2
    ) AS Competitive_Coverage_Percent,
    ROUND(AVG(Discount_Percent), 2)
        AS Avg_Competitive_Discount
FROM product_comparison
GROUP BY State, District, Market
HAVING COUNT(*) >= 20
ORDER BY Competitive_Coverage_Percent DESC,
         Total_Comparable_Products DESC;

