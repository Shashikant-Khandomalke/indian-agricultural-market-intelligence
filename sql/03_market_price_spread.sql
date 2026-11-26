SELECT
    Commodity,
    COUNT(DISTINCT Market) AS Total_Markets,
    ROUND(MIN(Modal_x0020_Price), 2) AS Lowest_Market_Price,
    ROUND(MAX(Modal_x0020_Price), 2) AS Highest_Market_Price,
    ROUND(
        MAX(Modal_x0020_Price) - MIN(Modal_x0020_Price),
        2
    ) AS Price_Difference
FROM mandi_price
GROUP BY Commodity
HAVING COUNT(DISTINCT Market) >= 10
ORDER BY Price_Difference DESC
LIMIT 20;


SELECT
    Commodity,
    COUNT(DISTINCT Market) AS Total_Markets,
    ROUND(MIN(Modal_x0020_Price), 2) AS Lowest_Market_Price,
    ROUND(MAX(Modal_x0020_Price), 2) AS Highest_Market_Price,
    ROUND(
        MAX(Modal_x0020_Price) - MIN(Modal_x0020_Price),
        2
    ) AS Price_Difference
FROM mandi_price
GROUP BY Commodity
HAVING COUNT(DISTINCT Market) >= 10
ORDER BY Price_Difference DESC
LIMIT 20;


-- Exact Product-Level Price Spread Analysis
-- Comparing same Commodity, Variety and Grade across markets

SELECT Commodity, Variety, Grade,
	count(distinct Market) as Total_Markets,
    round(avg(Modal_x0020_Price),2) as Average_Price,
    MIN(Modal_x0020_Price) as Lowest_Price,
    MAX(Modal_x0020_Price) as Highest_Price,
    ROUND(MAX(Modal_x0020_Price) - MIN(Modal_x0020_Price),2) as Price_Spread
from mandi_price
group by Commodity, Variety,Grade
having COUNT(distinct Market)>=3
order by Price_Spread desc
Limit 20;

-- Market-Level Price Comparison
-- Product: Lime | Variety: Lime | Grade: Local

SELECT State, District, Market, Modal_x0020_Price
FROM mandi_price
WHERE Commodity = 'Lime' AND Variety = 'Lime' AND Grade = 'Local'
ORDER BY Modal_x0020_Price ASC;