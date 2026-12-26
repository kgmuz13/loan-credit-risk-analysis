"""Loan / credit risk EDA.
Dataset: Kaggle Credit Risk Dataset
https://www.kaggle.com/datasets/laotse/credit-risk-dataset
Place the CSV at data/credit_risk.csv and run:
    python python/loan_risk_analysis.py
loan_status: 1 = default, 0 = repaid.
"""
import pandas as pd

DATA_PATH = "data/credit_risk.csv"


def default_rate(df, column):
    return (
        df.groupby(column)["loan_status"]
        .agg(loans="count", default_rate_pct=lambda s: round(100 * s.mean(), 2))
        .sort_values("default_rate_pct", ascending=False)
    )


def main():
    df = pd.read_csv(DATA_PATH)
    print(f"Rows: {len(df)}  Columns: {len(df.columns)}")
    print("Missing values:")
    print(df.isna().sum()[df.isna().sum() > 0])
    print(f"Overall default rate: {100 * df['loan_status'].mean():.2f}%")
    print(f"Amount at risk: {df.loc[df['loan_status'] == 1, 'loan_amnt'].sum():,.2f}")
    for column in ["loan_grade", "loan_intent", "person_home_ownership", "cb_person_default_on_file"]:
        print(f"\nDefault rate by {column}")
        print(default_rate(df, column))
    print("\nDefaulted vs repaid profile")
    cols = ["person_age", "person_income", "loan_amnt", "loan_int_rate", "loan_percent_income"]
    print(df.groupby("loan_status")[cols].mean().round(2))


if __name__ == "__main__":
    main()
