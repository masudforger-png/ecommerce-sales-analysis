"""
HR Employee Attrition Analysis
Run: python analysis.py
Required: pandas, matplotlib
"""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

DATA_FILE = Path(__file__).with_name("hr_employee_attrition_dataset.csv")
df = pd.read_csv(DATA_FILE)

required = {
    "employee_id", "department", "monthly_income_usd",
    "overtime", "job_satisfaction", "attrition"
}
missing = required - set(df.columns)
if missing:
    raise ValueError(f"Missing required columns: {sorted(missing)}")

df["attrition_flag"] = df["attrition"].astype(str).str.lower().eq("yes")

total = len(df)
left = int(df["attrition_flag"].sum())
rate = (left / total * 100) if total else 0
avg_income = df["monthly_income_usd"].mean()

print("HR EMPLOYEE ATTRITION SUMMARY")
print("-----------------------------")
print(f"Total employees: {total}")
print(f"Employees left: {left}")
print(f"Attrition rate: {rate:.2f}%")
print(f"Average monthly income: ${avg_income:,.2f}")
print("\nDepartment summary:")
summary = df.groupby("department").agg(
    employees=("employee_id", "count"),
    employees_left=("attrition_flag", "sum"),
    avg_monthly_income=("monthly_income_usd", "mean"),
    avg_job_satisfaction=("job_satisfaction", "mean")
)
summary["attrition_rate_pct"] = (
    summary["employees_left"] / summary["employees"] * 100
)
print(summary.round(2).to_string())

# Save summary table
summary.to_csv(Path(__file__).with_name("department_summary.csv"))

# Save a department attrition chart
chart = df.groupby("department")["attrition_flag"].mean().mul(100).sort_values(ascending=False)
ax = chart.plot(kind="bar", figsize=(9, 5), title="Attrition Rate by Department")
ax.set_ylabel("Attrition rate (%)")
ax.set_xlabel("Department")
plt.tight_layout()
plt.savefig(Path(__file__).with_name("department_attrition.png"), dpi=150)
print("\nSaved department_summary.csv and department_attrition.png")
