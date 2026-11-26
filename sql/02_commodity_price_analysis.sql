SELECT
    Commodity,
    COUNT(DISTINCT Market) AS Total_Markets,
    COUNT(DISTINCT State) AS Total_States,
    ROUND(AVG(Modal_x0020_Price), 2) AS Average_Modal_Price
FROM mandi_price
GROUP BY Commodity
ORDER BY Total_Markets DESC
LIMIT 20;


SELECT
    Commodity,
    State,
    COUNT(DISTINCT Market) AS Total_Markets,
    ROUND(AVG(Modal_x0020_Price), 2) AS Average_Modal_Price,
    MIN(Modal_x0020_Price) AS Minimum_Price,
    MAX(Modal_x0020_Price) AS Maximum_Price
FROM mandi_price
WHERE Commodity = 'Tomato'
GROUP BY Commodity, State
ORDER BY Average_Modal_Price;


SELECT
    Commodity,
    State,
    COUNT(DISTINCT Market) AS Total_Markets,
    COUNT(*) AS Total_Records,
    ROUND(AVG(Modal_x0020_Price), 2) AS Average_Modal_Price,
    MIN(Modal_x0020_Price) AS Minimum_Price,
    MAX(Modal_x0020_Price) AS Maximum_Price
FROM mandi_price
GROUP BY Commodity, State
ORDER BY Commodity, Average_Modal_Price;


WITH state_prices AS (
    SELECT
        Commodity,
        State,
        COUNT(DISTINCT Market) AS Total_Markets,
        ROUND(AVG(Modal_x0020_Price), 2) AS Average_Modal_Price
    FROM mandi_price
    GROUP BY Commodity, State
    HAVING COUNT(DISTINCT Market) >= 3
),
ranked_prices AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY Commodity
            ORDER BY Average_Modal_Price
        ) AS Price_Rank
    FROM state_prices
)
SELECT
    Commodity,
    State,
    Total_Markets,
    Average_Modal_Price
FROM ranked_prices
WHERE Price_Rank = 1
ORDER BY Average_Modal_Price;


WITH state_prices AS (
    SELECT
        Commodity,
        State,
        COUNT(DISTINCT Market) AS Total_Markets,
        AVG(Modal_x0020_Price) AS Average_Modal_Price
    FROM mandi_price
    GROUP BY Commodity, State
    HAVING COUNT(DISTINCT Market) >= 3
),
ranked_prices AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY Commodity
            ORDER BY Average_Modal_Price
        ) AS Price_Rank
    FROM state_prices
)
SELECT
    State,
    COUNT(DISTINCT Commodity) AS Lowest_Price_Commodities
FROM ranked_prices
WHERE Price_Rank = 1
GROUP BY State
ORDER BY Lowest_Price_Commodities DESC;


