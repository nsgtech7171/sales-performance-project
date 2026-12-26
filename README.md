# Sales Performance Analysis (Python, SQL, Power BI)

**Business question:** Where do sales and profit come from, and what is eroding margin?

**Data:** 5,000 synthetic orders (2024–2025). It is not real company data, and the patterns were partly built into the generator. The raw file has duplicates, inconsistent region names and missing cities.

## Findings
- Sales were ₹15.81 crore with ₹1.35 crore profit (8.5% margin).
- 2025 sales grew about 18.6% over 2024, with the same margin.
- Orders discounted 20% or more were 15.7% of orders and lost ₹23.2 lakh.
- October and November delivered 24% of sales.

## Recommendations
- Require approval for discounts of 20% or more.
- Plan stock and staffing ahead of October and November.

## Project structure
- `sales_analysis.ipynb`: full analysis from raw data to conclusion
- `generate_data.py`: creates the raw data
- `run.py`: runs the SQL cleaning and analysis
- `sql/`: cleaning and analysis queries
- `data/`: raw and clean data



