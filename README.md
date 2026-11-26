# Indian Agricultural Market Intelligence System (IAMIS)

## 1. Project Overview

The **Indian Agricultural Market Intelligence System (IAMIS)** is a data analytics project focused on understanding agricultural commodity prices and market competitiveness across Indian agricultural markets.

The project analyzes mandi-level modal prices, compares prices across markets for the same commodity, variety and grade, and identifies markets showing relatively competitive prices.

The objective is to transform raw mandi price data into meaningful business insights that can support agricultural market research and purchasing decisions.

## 2. Business Objectives

- Analyze agricultural commodity prices across states, districts and markets.
- Understand market coverage across different commodities.
- Compare prices for the same commodity, variety and grade across markets.
- Identify markets offering relatively competitive prices.
- Measure price dispersion and differences between markets.
- Build an interactive Power BI dashboard for exploring market information.

## 3. Dataset Overview

The project uses a cleaned mandi price dataset containing the following fields:

- State
- District
- Market
- Commodity
- Variety
- Grade
- Arrival Date
- Minimum Price
- Maximum Price
- Modal Price

### Dataset Statistics

| Metric | Value |
|---|---:|
| Total Records | 5,477 |
| States | 11 |
| Districts | 73 |
| Markets | 197 |
| Commodities | 99 |
| Dataset Date | 22 November 2026 |

**Important:** The dataset represents a single-day snapshot. It is suitable for cross-sectional market comparison, but not for historical price trends, seasonality analysis or time-series forecasting.

## 4. Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- MySQL
- Power BI
- Git and GitHub

## 5. Project Workflow

### Phase 1 – Data Understanding
- Loaded and inspected the raw mandi dataset.
- Examined dataset dimensions, columns, data types and unique values.
- Reviewed commodity, state and market coverage.

### Phase 2 – Data Quality Analysis
- Checked missing values and duplicate records.
- Validated date and price fields.
- Identified unusual price observations.
- Examined text inconsistencies.

### Phase 3 – Data Cleaning
- Standardized text fields.
- Converted date and price columns to appropriate data types.
- Validated minimum, maximum and modal price relationships.
- Exported the cleaned dataset.

### Phase 4 – Exploratory Data Analysis
- Commodity-wise price analysis.
- Market-level price comparison.
- Price distribution and dispersion analysis.
- Coefficient of Variation (CV) and robust variation analysis.
- State-wise and commodity-wise price comparisons.
- Market competitiveness analysis.
- Statistical analysis and visualizations.

### Phase 5 – SQL Business Analysis
- State-wise market coverage.
- Commodity-wise market coverage.
- Commodity and product-level price spread.
- Exact product comparison using Commodity, Variety and Grade.
- Market-level price competitiveness.
- Competitive market coverage analysis.

### Phase 6 – Power BI Dashboard
Created an interactive dashboard containing:

- Total Records
- Total Commodities
- Total Markets
- Total States
- State-wise Market Coverage
- Commodity-wise Average Modal Price
- Top 10 Commodities by Market Coverage
- State and Commodity slicers
- Dataset information and limitations

## 6. Key Analytical Findings

- Tamil Nadu contributes approximately 97.7% of the dataset records, indicating significant geographical imbalance.
- Tomato and Brinjal have the highest market coverage, with 143 markets each.
- Price differences vary considerably across commodities and markets.
- Exact product-level comparisons provide a more meaningful benchmark than comparing different varieties or grades together.
- Tiruppur South showed 85.71% competitive coverage among 35 comparable product observations in the analyzed sample.
- Vedaranyam showed a 27.93% average competitive discount, despite having lower competitive coverage than some other markets.

These are findings from a single-day dataset and should not be interpreted as confirmed procurement opportunities.

## 7. Important Methodological Considerations

- Market competitiveness is evaluated through relative price comparisons.
- Products are compared using Commodity, Variety and Grade.
- Competitive coverage and average discount are treated as separate measures.
- A suspicious Raddish observation from Bhikhiwind APMC was excluded from a sensitivity analysis, not silently deleted from the original cleaned dataset.
- Price differences alone do not establish actual purchasing opportunities. Quality, arrival quantity, transportation costs and other market conditions must also be considered.

## 8. Project Limitations

- Only one date of mandi price data is available.
- The dataset is geographically imbalanced, with Tamil Nadu dominating the observations.
- Arrival quantity data is not available.
- Transportation and logistics costs are not included.
- Product quality and other local market conditions are not fully represented.
- Historical trends, seasonality and forecasting cannot be reliably performed using this snapshot.

## 9. Future Scope

- Collect historical daily mandi price data.
- Integrate mandi arrival quantity data.
- Add production and weather information.
- Include market distance and transportation costs.
- Develop time-series price forecasting models when sufficient historical data becomes available.
- Develop a more comprehensive Market Purchase Opportunity Score.

## 10. Project Structure

```text
indian-agricultural-market-intelligence/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_quality_analysis.ipynb
│   ├── 03_data_cleaning.ipynb
│   └── 04_exploratory_analysis.ipynb
│
├── sql/
│   ├── 01_market_coverage.sql
│   ├── 02_commodity_price_analysis.sql
│   ├── 03_market_price_spread.sql
│   └── 04_market_price_competitiveness.sql
│
├── dashboards/
│   └── IAMIS_Dashboard.pbix
│
├── docs/
│   ├── analysis_findings.md
│   └── data_quality_report.md
│
├── README.md
└── requirements.txt
```

## 11. How to Run the Project

1. Clone or download the repository.
2. Install the required Python libraries.
3. Open the project in VS Code.
4. Open the notebooks using Jupyter Notebook.
5. Run the notebooks in sequence.
6. Import the cleaned CSV into MySQL Workbench to execute the SQL analysis.
7. Open the Power BI file from the `dashboards` folder.

## 12. Data Source

The project uses agricultural mandi price data obtained from the Government of India's data.gov.in platform.

Source: https://data.gov.in/resource/current-daily-price-various-commodities-various-markets-mandi

## 13. Conclusion

IAMIS demonstrates an end-to-end data analytics workflow, starting from raw agricultural market data and progressing through data quality checks, cleaning, exploratory analysis, SQL-based business analysis and interactive Power BI reporting.

The project highlights how structured market data can be used to identify price differences and understand market competitiveness while recognizing the limitations of the available dataset.

---

**Project:** Indian Agricultural Market Intelligence System (IAMIS)  
**Category:** Data Analytics / Business Intelligence