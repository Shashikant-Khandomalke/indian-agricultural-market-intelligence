# IAMIS – Exploratory Data Analysis Findings

## 1. Analysis Objective

The objective of this analysis is to identify markets that show competitive modal prices across multiple agricultural products by comparing each market's price with the corresponding product's market-level median price.

## 2. Dataset Overview

- Total records: 5,477
- States: 11
- Districts: 73
- Markets: 197
- Commodities: 99
- Varieties: 119
- Date coverage: 22 November 2026

**Important limitation:** The dataset contains only one day's price observations. It cannot establish long-term price trends, seasonal patterns, or price stability.

## 3. Methodology

1. Grouped records by Commodity, Variety, Grade, State, District, and Market.
2. Calculated the median modal price for each exact product across markets.
3. Compared each market's modal price against its corresponding product median.
4. Identified products available in at least two markets for comparison.
5. Calculated market-level competitive coverage and average discount.
6. Restricted the final market ranking to markets with at least 20 comparable products.

### Key Metrics

- **Competitive Product:** A product whose market modal price is below its corresponding product median.
- **Competitive Coverage (%):** Competitive products divided by total comparable products, multiplied by 100.
- **Average Discount (%):** Average positive discount among competitive products.

## 4. Top 10 Market Findings

The top 10 markets by Competitive Coverage were all located in Tamil Nadu.

Key observations:

- Kambam Uzhavar Sandhai ranked first with 80.43% competitive coverage.
- Periyakulam Uzhavar Sandhai ranked second with 77.78%.
- Tiruppur South ranked third with 77.14%.
- Five of the top 10 markets were located in Theni district.
- Thalavadi recorded the highest average discount among these 10 markets at approximately 21.31%.

## 5. Business Interpretation

Kambam Uzhavar Sandhai showed the highest competitive coverage, with 37 out of 46 comparable products priced below their respective product medians.

Thalavadi showed a higher average discount than Kambam, despite having lower competitive coverage.

This demonstrates why market selection should consider multiple indicators rather than relying on a single metric.

## 6. Data Limitations

- The dataset represents only one day.
- Arrival quantity data is unavailable.
- Transportation and logistics costs are not included.
- Product quality differences beyond available Variety and Grade information are not fully evaluated.
- Low-price records require source-level verification.
- A sensitivity analysis temporarily excluded one suspicious Raddish price record. The original cleaned dataset was not modified.

## 7. Conclusion

The analysis identified several Tamil Nadu markets with strong same-day price competitiveness across multiple agricultural products.

These findings are preliminary market-screening indicators, not confirmed procurement recommendations.

Further analysis using historical prices, arrivals, logistics costs, and product quality information is required before developing a reliable Market Purchase Opportunity Score.

## 8. Commodity Price Distribution – Box Plot Findings

### Objective
To examine the distribution of modal prices across the top 15 commodities based on market coverage and identify potential outliers.

### Key Observations

**A. Largest Interquartile Ranges (IQR)**

- Green Avare(W) showed the largest IQR, approximately ₹2,000.
- Brinjal and Amaranthus showed IQRs of approximately ₹1,350.
- Coconut and Green Chilli also showed relatively wider distributions.

These observations indicate differences in cross-market price distribution.

**B. Outlier Observations**

- Potential outliers were observed in 13 out of 15 commodities.
- Bottle gourd and Green Avare(W) showed no visible outlier points.
- Very low observations appeared in Brinjal, Tomato, and Bhindi.
- Bitter gourd, Onion, and Brinjal showed notable high-price observations.

### Interpretation

The box plot highlights substantial differences in price distribution across commodities and markets. However, potential outliers are not automatically invalid records.

Since the dataset represents a single day's observations, these findings describe cross-market price differences and do not measure price volatility over time.


## 9. Commodity vs State Heatmap Findings

### Objective
To compare average modal prices of selected agricultural commodities across different states.

### Key Observations

**A. Highest Price Zones**

- Green Avare(W) recorded an average modal price of approximately ₹8,531 in Tamil Nadu.
- Brinjal recorded approximately ₹6,519 in Tamil Nadu.
- Onion recorded approximately ₹6,170 in Tamil Nadu.

**B. Cross-State Price Differences**

- Tomato: Tripura ₹5,800 vs Rajasthan ₹1,600.
- Brinjal: Tamil Nadu ₹6,519 vs Bihar ₹2,900.
- Green Chilli: Tamil Nadu ₹5,459 vs Rajasthan ₹2,300.
- Raddish: Tamil Nadu ₹3,780 vs Punjab ₹700.

These differences indicate potential cross-state price variation requiring further investigation.

**C. Data Quality Observations**

- Extremely low prices were observed for Bhindi, Brinjal, and Tomato in Madhya Pradesh.
- These records require source-level verification.
- Tamil Nadu had observations for all 15 selected commodities.
- Other states had incomplete commodity coverage.

### Business Interpretation

The heatmap highlights substantial differences in observed modal prices across states. However, differences in variety, grade, market coverage, and local conditions may influence these averages.

The findings are preliminary and should not be interpreted as direct procurement recommendations.

### Limitations

- Single-day dataset.
- Missing state-commodity combinations.
- Variety and grade differences are not controlled in this broad comparison.
- Logistics costs and arrival quantities are unavailable.


## 10. State-wise Price Competitiveness Findings

### Objective
To compare state-level price competitiveness using exact product benchmarks based on Commodity, Variety, and Grade.

### Key Observations

- Punjab recorded 100% competitive coverage across 2 comparable records.
- Telangana recorded 100% across 1 comparable record.
- Rajasthan recorded 85.71% across 7 comparable records.
- Odisha recorded 77.78% across 9 comparable records.
- Tamil Nadu recorded 45.41% across 5,347 comparable records, with 2,428 competitive observations.
- Tamil Nadu was the only state meeting the exploratory minimum threshold of 30 comparable records.

### Business Interpretation

Small-sample states showed high competitive coverage percentages, but their results have limited data support.

Tamil Nadu had substantially greater data coverage, making its results more informative for this dataset.

### Limitations

- The dataset is heavily concentrated in Tamil Nadu.
- Other states have insufficient comparable observations for robust state-level conclusions.
- The 30-record threshold is exploratory, not a validated statistical standard.
- Findings represent one day's market-price observations and are not confirmed procurement recommendations.


## 11. Commodity Opportunity Matrix

### Objective
To identify commodities with relatively high competitive coverage and average price discounts using a scatter plot.

### Key Findings

- Guava recorded approximately 50% competitive coverage and 23.98% average discount.
- Amaranthus recorded approximately 46.9% coverage and 24.4% average discount, the highest average discount among the observed priority candidates.
- Drumstick, Beetroot and Cowpea (Veg) also showed a favourable combination of competitive coverage and average discount.
- Lemon and Mango (Raw-Ripe) showed approximately 50% competitive coverage, with comparatively lower average discounts.
- Eleven commodities were identified as priority research candidates from the chart.

### Business Interpretation

Guava and Amaranthus emerged as interesting candidates for further market-level investigation, but for different reasons: Guava had higher competitive coverage, while Amaranthus had a higher average discount.

The matrix helps prioritize commodities for deeper analysis. It does not establish actual procurement opportunities.

### Limitations

- Competitive coverage is influenced by median-based benchmarking and naturally tends to be around 50%.
- Average discount considers only positive discounts.
- Product quality, variety, grade, arrival quantities, logistics costs and market accessibility are not yet incorporated.
- The analysis uses a single-day dataset and cannot establish persistent price advantages.


## 12. All-Commodity Market Intelligence

### Objective
Identify markets offering comparatively competitive prices across multiple exact agricultural product combinations.

### Key Findings

- Kambam Uzhavar Sandhai, Theni, ranked first with 80.43% competitive coverage across 46 comparable products.
- Periyakulam Uzhavar Sandhai recorded 77.78% coverage across 36 products.
- Tiruppur South recorded 77.14% coverage across 35 products.
- Polur Uzhavar Sandhai recorded 74.42% coverage across 43 products.
- Multiple markets from Theni district appeared in the top 10.
- Vedaranyam recorded the highest average discount among the top 20 markets at 25.61%, with 68.97% competitive coverage.

### Business Interpretation

Kambam emerged as a strong multi-commodity market candidate based on competitive coverage.

The presence of multiple competitive markets in Theni district suggests that the district deserves further investigation.

Vedaranyam demonstrated a different strength: a relatively high average discount rather than the highest competitive coverage.

### Limitations

- Markets were filtered to at least 20 comparable product observations.
- Average discount considers only positive discounts.
- Every comparable product observation receives equal weight.
- Arrival quantities, quality verification, transport costs and logistics are not incorporated.
- Results represent a single-day market snapshot.


## 13. District-wise Market Intelligence

### Objective
Identify districts containing multiple competitive markets and evaluate their overall competitive price coverage.

### Key Findings

- Theni ranked first with 71.53% competitive coverage across 7 eligible markets and 281 comparable product-market observations.
- Thirupathur recorded 68.24% coverage across 2 eligible markets.
- Kancheepuram recorded 60.92% coverage across 3 eligible markets.
- Erode recorded 60.56% coverage across 5 eligible markets.
- Thiruvannamalai recorded 56.04% coverage across 7 eligible markets.
- Multiple markets in Theni district also appeared among the top-performing individual markets.

### Business Interpretation

Theni emerged as a strong district-level research candidate. Its high competitive coverage, combined with multiple competitive individual markets, suggests that its price competitiveness is not limited to a single market.

Erode and Kancheepuram also deserve further investigation.

### Limitations

- Only markets with at least 20 comparable product-market observations are included.
- Comparable product counts represent product-market observations, not unique products.
- District coverage is calculated using pooled observations.
- Average Market Discount is an unweighted average of market-level averages.
- The dataset is heavily concentrated in Tamil Nadu and represents a single day.
- Logistics, arrivals, quality verification and procurement costs are not included.


### District-wise Market Concentration Analysis

**Objective:** Identify whether competitive market observations are concentrated in a few markets or distributed across multiple markets within a district.

**Methodology:**
- Calculated each eligible market's share of district-level competitive product observations.
- Calculated the Herfindahl-Hirschman Index (HHI) using squared market shares.
- Included markets having at least 20 comparable product observations.

**Key Findings:**

1. Dindigul recorded an HHI of 6,449.70. Palani Uzhavar Sandhai contributed 76.92% of district competitive observations, while Chinnalapatti contributed 23.08%.
2. Theni recorded an HHI of 1,477.44. Its competitive observations were distributed across seven eligible markets, with the largest share belonging to Kambam Uzhavar Sandhai at 18.41%.
3. Theni showed a more balanced distribution of competitive observations than Dindigul.
4. The findings suggest that district-level competitiveness can be influenced by how evenly competitive observations are distributed across eligible markets.

**Limitations:**
- The analysis includes only markets with at least 20 comparable product observations.
- Market shares represent competitive product observations, not actual trading volume or procurement share.
- The dataset represents a single date, so the results do not establish long-term market concentration.


### Commodity-wise Coefficient of Variation Analysis

**Objective:** Compare relative price dispersion across commodities and identify commodities with substantial market-to-market price differences.

**Methodology:**
- Calculated mean and standard deviation of market-level modal prices.
- Used Coefficient of Variation (CV) = (Standard Deviation / Mean) × 100.
- Included commodities with at least 30 markets for this exploratory comparison.

**Key Findings:**
1. Lime recorded the highest CV at 72.44% across 41 markets.
2. Amaranthus recorded 38.90%, followed by Coriander Leaves at 37.67%.
3. Cucumber and Ginger Green also showed relatively high dispersion at 37.03% and 33.49%.
4. Pumpkin recorded 23.38% among the 20 highest-CV commodities examined.

**Business Interpretation:**
Lime, Amaranthus, Coriander Leaves and Cucumber show substantial relative market-to-market price differences. These commodities may deserve further investigation for market comparison and sourcing intelligence.

**Limitations:**
- CV represents cross-market price dispersion on a single date, not price volatility over time.
- Extreme observations can influence standard deviation and CV.
- Variety and Grade differences are not fully controlled in this commodity-level comparison.


### CV vs Robust Price Variation Analysis

**Objective:** Compare standard deviation-based Coefficient of Variation (CV) with the robust P10–P90 price spread to understand cross-market price dispersion across commodities.

**Methodology:**
- CV = (Standard Deviation / Mean Price) × 100
- Robust Variation = ((P90 Price − P10 Price) / Median Price) × 100
- Analysis restricted to commodities with at least 30 markets.

**Key Findings:**
1. Lime recorded the highest CV (72.44%) and Robust Variation (356.25%), indicating substantial cross-market price dispersion.
2. Coriander Leaves showed 37.67% CV and 100% Robust Variation.
3. Amaranthus and Cucumber also showed considerable dispersion, with Robust Variation of 92% and 87.10%, respectively.
4. Pumpkin showed comparatively lower dispersion among the top 20 commodities, with 23.38% CV and 54.50% Robust Variation.

**Business Interpretation:**
Lime, Coriander Leaves, Amaranthus, and Cucumber are useful candidates for deeper market-level investigation because their prices differ considerably across markets.

**Limitations:**
- This analysis measures cross-market dispersion on a single date, not price volatility over time.
- CV is sensitive to extreme observations, while P10–P90 variation reduces the influence of extreme tails.
- Differences in variety, grade, quality, and transportation costs are not fully accounted for.
- Price dispersion alone does not establish a profitable procurement opportunity.


### Commodity-wise Price Distribution – Histogram Analysis

**Objective:** Understand the frequency distribution of modal prices across the six commodities with the highest market coverage.

**Key Findings:**

1. **Tomato:** Prices are concentrated mainly between ₹3,000 and ₹5,000, with a few low-price observations.
2. **Bhindi:** Distribution appears relatively symmetric, with most prices concentrated around ₹3,500–₹5,000.
3. **Banana - Green:** Shows a right-skewed distribution, with most observations around ₹2,500–₹3,000 and a longer upper tail.
4. **Bottle gourd:** Shows an irregular distribution with multiple visible peaks, indicating a spread across different price ranges.
5. **Green Chilli:** Prices are relatively concentrated around ₹4,500–₹6,500.
6. **Brinjal:** Shows a right-skewed distribution with some high-price observations extending towards ₹12,000.

**Business Interpretation:**

The histograms reveal that price distributions differ across commodities. Banana - Green and Brinjal show noticeable right tails, while Bottle gourd has a more irregular distribution. These patterns can help identify commodities that deserve deeper market-level investigation.

**Limitations:**
- The analysis represents a single-day cross-market snapshot.
- Histogram patterns do not establish temporal price volatility.
- Differences in variety, grade, quality, and market characteristics may influence the distributions.
- Visual observations are approximate and should not be treated as exact statistical measurements.


