
import pandas as pd
import matplotlib.pyplot as plt

# Load Dataset
df = pd.read_csv("ecommerce_sales_dataset.csv")

# Basic Data Analysis
print("DATASET OVERVIEW")
print(df.head())

print("\nDATASET INFORMATION")
print(df.info())

# Key Performance Indicators
total_sales = df["sales"].sum()
total_profit = df["profit"].sum()
total_orders = df["order_id"].nunique()
avg_order_value = total_sales / total_orders

print("\nBUSINESS KPI")
print("Total Sales:", round(total_sales, 2))
print("Total Profit:", round(total_profit, 2))
print("Total Orders:", total_orders)
print("Average Order Value:", round(avg_order_value, 2))

# Category Analysis
category_sales = df.groupby("category")["sales"].sum().sort_values(ascending=False)

print("\nCATEGORY SALES")
print(category_sales)

# Region Analysis
region_sales = df.groupby("region")["sales"].sum().sort_values(ascending=False)

print("\nREGION SALES")
print(region_sales)

# Monthly Sales Analysis
df["order_date"] = pd.to_datetime(df["order_date"], dayfirst=True)
monthly_sales = df.groupby(df["order_date"].dt.to_period("M"))["sales"].sum()

# Monthly Sales Chart
plt.figure(figsize=(12,5))
monthly_sales.plot(kind="line", marker="o")
plt.title("Monthly E-Commerce Sales Trend")
plt.xlabel("Month")
plt.ylabel("Sales")
plt.grid(True)
plt.tight_layout()
plt.show()

# Category Chart
plt.figure(figsize=(9,5))
category_sales.plot(kind="bar")
plt.title("Category-wise Sales")
plt.xlabel("Category")
plt.ylabel("Sales")
plt.tight_layout()
plt.show()
