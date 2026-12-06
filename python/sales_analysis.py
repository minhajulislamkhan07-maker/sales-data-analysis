"""Sales Data Project - pandas analysis.
Run from the repo root: python python/sales_analysis.py
"""
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("data/Sales_Data_Tableau.csv")
print(df.shape)

# Data quality
print("Missing values :", df.isnull().sum().sum())
print("Duplicate rows :", df.duplicated().sum())
print("Unique Order IDs:", df["Order ID"].nunique())

# Feature engineering
df["Order Date"] = pd.to_datetime(df["Order Date"])
df["Ship Date"] = pd.to_datetime(df["Ship Date"])
df["Year"] = df["Order Date"].dt.year
df["Month"] = df["Order Date"].dt.month
df["Ship_Days"] = (df["Ship Date"] - df["Order Date"]).dt.days
df["Profit_Margin"] = df["Profit"] / df["Sales"]

# KPIs
print("Total Sales :", round(df["Sales"].sum(), 2))
print("Total Profit :", round(df["Profit"].sum(), 2))
print("Total Quantity :", df["Quantity"].sum())
print("Customers :", df["Customer ID"].nunique())
print("Profit Margin %:", round(100 * df["Profit"].sum() / df["Sales"].sum(), 2))

# Region-wise
reg = df.groupby("Region").agg(Sales=("Sales", "sum"), Profit=("Profit", "sum")).round(2)
reg["Margin_%"] = (100 * reg["Profit"] / reg["Sales"]).round(2)
print(reg.sort_values("Sales", ascending=False))

# Top 5 customers
top5 = (df.groupby(["Customer ID", "Customer Name"])["Sales"]
        .sum().round(2).sort_values(ascending=False).head(5))
print(top5)

# YoY growth
yearly = df.groupby("Year")["Sales"].sum().round(2).to_frame("Sales")
yearly["YoY_%"] = (yearly["Sales"].pct_change() * 100).round(2)
print(yearly)

# Category x Region profit pivot
pt = pd.pivot_table(df, values="Profit", index="Category", columns="Region", aggfunc="sum").round(0)
print(pt)

# Discount bands
bins = [-0.01, 0, 0.2, 0.4, 0.5]
labels = ["No discount", "Up to 20%", "20-40%", "Above 40%"]
df["Discount_Band"] = pd.cut(df["Discount"], bins=bins, labels=labels)
print(df.groupby("Discount_Band", observed=True)
      .agg(Orders=("Order ID", "count"), Sales=("Sales", "sum"), Profit=("Profit", "sum")).round(2))

# Outliers (IQR)
q1, q3 = df["Sales"].quantile([0.25, 0.75])
iqr = q3 - q1
low, high = q1 - 1.5 * iqr, q3 + 1.5 * iqr
out = df[(df["Sales"] < low) | (df["Sales"] > high)]
print("Upper limit:", round(high, 2))
print("Outlier rows:", len(out))
print(out["Sub-Category"].value_counts())

# Correlation
print(df[["Sales", "Quantity", "Discount", "Profit"]].corr().round(2))

# Charts
fig, ax = plt.subplots(1, 2, figsize=(11, 3.8))
cat = df.groupby("Category")["Profit"].sum().sort_values()
ax[0].barh(cat.index, cat.values, color=["#C0392B", "#2E86C1", "#1E8449"])
ax[0].set_title("Profit by Category")
m = df.groupby(df["Order Date"].dt.to_period("M"))["Sales"].sum()
ax[1].plot(m.index.astype(str), m.values, color="#2E86C1")
ax[1].set_title("Monthly Sales")
ax[1].set_xticks(range(0, len(m), 6))
ax[1].set_xticklabels(m.index.astype(str)[::6], rotation=45)
plt.tight_layout()
plt.savefig("python/charts.png", dpi=150)
plt.show()
