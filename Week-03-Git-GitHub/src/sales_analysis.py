
import pandas as pd
from pathlib import Path

# Locate the project directory
BASE_DIR = Path(__file__).resolve().parent.parent
DATA_PATH = BASE_DIR / "data" / "sales.csv"

# Load sales dataset
df = pd.read_csv(DATA_PATH)

# Calculate revenue
df["revenue"] = df["quantity"] * df["price"]

print("=" * 50)
print("SALES DATA ANALYSIS SYSTEM")
print("=" * 50)

print("\nSales Records:")
print(df.to_string(index=False))

# Basic statistics
print("\nTotal Orders:", len(df))
print("Total Products:", df["product"].nunique())
print("Total Regions:", df["region"].nunique())

# New feature: Sales Summary
print("\n===== SALES SUMMARY =====")

print("Total Quantity Sold:", df["quantity"].sum())
print(f"Total Revenue: INR {df['revenue'].sum():,.2f}")
print(f"Average Order Value: INR {df['revenue'].mean():,.2f}")

# Category-wise revenue
print("\nRevenue by Category:")
print(df.groupby("category")["revenue"].sum())

# Region-wise revenue
print("\nRevenue by Region:")
print(df.groupby("region")["revenue"].sum())

# Best-selling product by revenue
product_sales = df.groupby("product")["revenue"].sum()

print("\nTop Product by Revenue:")
print(product_sales.idxmax())

print("\nSales analysis completed successfully!")
