-- Loan default / credit risk KPI queries
-- Dataset: Kaggle Credit Risk Dataset (laotse/credit-risk-dataset)
-- Load the CSV into a table named credit_risk. loan_status: 1 = default, 0 = repaid.

-- 1. Overall default rate and amount at risk
SELECT COUNT(*) AS total_loans,
       SUM(loan_status) AS defaulted_loans,
       ROUND(100.0 * AVG(loan_status), 2) AS default_rate_pct,
       SUM(CASE WHEN loan_status = 1 THEN loan_amnt ELSE 0 END) AS amount_at_risk
FROM credit_risk;

-- 2. Default rate by loan grade
SELECT loan_grade, COUNT(*) AS loans,
       ROUND(100.0 * AVG(loan_status), 2) AS default_rate_pct,
       ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate
FROM credit_risk GROUP BY loan_grade ORDER BY loan_grade;

-- 3. Default rate by loan intent
SELECT loan_intent, COUNT(*) AS loans,
       ROUND(100.0 * AVG(loan_status), 2) AS default_rate_pct
FROM credit_risk GROUP BY loan_intent ORDER BY default_rate_pct DESC;

-- 4. Default rate by past default on file
SELECT cb_person_default_on_file, COUNT(*) AS loans,
       ROUND(100.0 * AVG(loan_status), 2) AS default_rate_pct
FROM credit_risk GROUP BY cb_person_default_on_file;

-- 5. Defaulted vs repaid profile
SELECT loan_status, COUNT(*) AS loans,
       ROUND(AVG(person_income), 2) AS avg_income,
       ROUND(AVG(loan_amnt), 2) AS avg_loan_amount,
       ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate,
       ROUND(AVG(loan_percent_income), 3) AS avg_loan_pct_income
FROM credit_risk GROUP BY loan_status;
