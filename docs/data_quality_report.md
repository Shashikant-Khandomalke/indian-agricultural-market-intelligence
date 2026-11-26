### Data Quality Investigation – Low Price Records

**Objective:** Investigate unusually low mandi prices and identify potential data quality issues.

**Findings:**

1. Eight records were initially identified with prices below ₹100 per quintal.
2. Seven records belonged to Jeerapur (F&V) APMC, Rajgarh, Madhya Pradesh.
3. One record belonged to Seoni APMC, Madhya Pradesh, for Maize.
4. Six Jeerapur commodities showed modal prices approximately 98–100% below their respective dataset medians.
5. Chilly Capsicum showed 0% deviation from its dataset median, but its absolute price remains unusually low.
6. Seoni Maize showed a minimum price of ₹24 against a modal price of ₹2,500.

**Conclusion:**

These records are flagged as potential data quality anomalies. No records have been deleted or modified. Further source-level verification is required before making data-cleaning decisions.

**Price Unit:** INR per Quintal (subject to source metadata verification).


# Data Quality Assessment Report
## Indian Agricultural Market Intelligence System (IAMIS)

### 1. Dataset Overview

| Attribute | Details |
|---|---|
| Dataset | Mandi Price Dataset |
| Source | data.gov.in |
| Raw File | `mandi_price_raw.csv` |
| Cleaned File | `mandi_price_cleaned.csv` |
| Total Records | 5,477 |
| Total Columns | 10 |
| Unique States | 11 |
| Unique Districts | 73 |
| Unique Markets | 197 |
| Unique Commodities | 99 |
| Date Coverage | 22 November 2026 |

### 2. Data Quality Checks Performed

The following data quality checks were performed:

| Validation | Result |
|---|---:|
| Missing Values | 0 |
| Exact Duplicate Records | 0 |
| Business-key Duplicate Records | 0 |
| Invalid Date Values | 0 |
| Minimum Price Greater Than Maximum Price | 0 |
| Modal Price Outside Min-Max Range | 0 |
| Zero or Negative Price Records | 0 |
| Inconsistent Market Name Mappings | 0 |
| Commodity Case Variations | 0 |
| Blank String Records | 0 |

### 3. Data Cleaning Performed

**Whitespace Cleaning**

During text quality analysis, trailing whitespace was identified in:

- Commodity: 40 records
- Variety: 40 records

The affected unique value was `Sweet Corn `.

The `strip()` method was applied to the text columns to remove leading and trailing whitespace.

No records were deleted during this operation.

### 4. Post-Cleaning Validation

After whitespace cleaning:

- Whitespace issues: 0
- Exact duplicate records: 0
- Business-key duplicate records: 0
- Blank string records: 0

The cleaned dataset retained all 5,477 records and 10 columns.

### 5. Potential Price Anomalies

Eight records with prices below ₹100 per quintal were identified during the initial investigation.

Key observations:

- Seven records belonged to Jeerapur (F&V) APMC, Rajgarh, Madhya Pradesh.
- One record belonged to Seoni APMC, Seoni, Madhya Pradesh.
- Six Jeerapur commodity prices were approximately 98–100% below their respective dataset-level commodity median benchmarks.
- Chilly Capsicum had a modal price of ₹20.
- Seoni Maize had a minimum price of ₹24 and a modal price of ₹2,500.

These records were classified as potential anomalies requiring further investigation. No prices were modified or deleted.

### 6. Dataset Limitations

**Single-Day Data Coverage**

All 5,477 records belong to 22 November 2026.

Therefore, the current dataset is suitable for cross-market price comparison and snapshot-based market analysis, but it is insufficient for:

- Historical price trend analysis
- Seasonal analysis
- Monthly or yearly price comparisons
- Time-series forecasting

**Missing Arrival Quantity**

The dataset does not contain actual mandi arrival quantity. A separate arrivals dataset will be required for supply-side analysis.

### 7. Final Output

Cleaned dataset saved at:

`data/processed/mandi_price_cleaned.csv`

Final dataset dimensions:

- Rows: 5,477
- Columns: 10

### 8. Conclusion

The dataset underwent structural, logical, categorical, and text-quality validation.

A whitespace formatting issue affecting Commodity and Variety values was identified and corrected.

No missing values, duplicate records, blank strings, or price logic violations were detected.

However, potential price anomalies and limited date coverage remain important considerations for future analysis.

The cleaned dataset is ready for the next stage of exploratory data analysis, subject to the documented limitations.