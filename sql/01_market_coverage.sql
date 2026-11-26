USE iam_market_intelligence;

SELECT
    State,
    COUNT(DISTINCT Market) AS Total_Markets,
    COUNT(DISTINCT Commodity) AS Total_Commodities,
    COUNT(*) AS Total_Records
FROM mandi_price
GROUP BY State
ORDER BY Total_Markets DESC;