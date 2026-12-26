# Loan & Credit Risk Analysis — Power BI, Excel, Python & SQL

Business Analyst portfolio project analysing loan defaults: which borrower and loan characteristics are linked to higher default risk.

## Business problem
Lenders must balance loan growth with default losses. This project profiles default rate by loan intent, grade, income, loan amount, interest rate and past default history to support risk-based approval and pricing discussions.

## Data source (real Kaggle dataset)
- Credit Risk Dataset — Kaggle: https://www.kaggle.com/datasets/laotse/credit-risk-dataset
- Download the CSV into a local `data/` folder as `credit_risk.csv` (raw data is not redistributed here; follow the dataset licence on Kaggle).
- Key fields: `person_age`, `person_income`, `loan_amnt`, `loan_int_rate`, `loan_status` (1 = default), `loan_intent`, `loan_grade`, `cb_person_default_on_file`, `cb_person_cred_hist_length`.

## Tools
- **Power BI** — dashboard with DAX default-rate measures, slicers by grade/intent (below)
- **Excel** — PivotTables and conditional formatting for default rate by grade and intent
- **Python (pandas)** — EDA (`python/loan_risk_analysis.py`)
- **SQL** — KPI queries (`sql/loan_risk_queries.sql`)

## KPIs
- Default rate % = defaulted loans / total loans
- Default rate by loan grade, intent, home ownership and past-default flag
- Average income, loan amount and interest rate, defaulted vs repaid
- Total loan amount at risk (defaulted loan amount)

## Power BI DAX
```DAX
Total Loans = COUNTROWS(credit_risk)
Defaulted Loans = CALCULATE([Total Loans], credit_risk[loan_status] = 1)
Default Rate % = DIVIDE([Defaulted Loans], [Total Loans])
Amount at Risk = CALCULATE(SUM(credit_risk[loan_amnt]), credit_risk[loan_status] = 1)
Avg Interest Rate = AVERAGE(credit_risk[loan_int_rate])
```

## Recommendations framework
- Tighten checks / pricing for segments with materially higher default rates.
- Review affordability where loan amount is high relative to income (`loan_percent_income`).
- Monitor default rate by grade monthly as the portfolio risk KPI.
- Note: analysis is descriptive; lending decisions need validated models and fair-lending review.

## Repository structure
- `python/loan_risk_analysis.py` — pandas EDA script
- `sql/loan_risk_queries.sql` — SQL KPI queries
