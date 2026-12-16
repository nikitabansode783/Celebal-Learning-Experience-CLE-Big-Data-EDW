
import pandas as pd
from pathlib import Path

# Locate the project directory
BASE_DIR = Path(__file__).resolve().parent.parent
DATA_PATH = BASE_DIR / "data" / "sales.csv"

# Load sales dataset
df = pd.read_csv(DATA_PATH)

print("=" * 50)
print("SALES DATA ANALYSIS SYSTEM")
print("=" * 50)

print("\nSales Records:")
print(df.to_string(index=False))

print("\nTotal Orders:", len(df))
print("Total Products:", df["product"].nunique())
print("Total Regions:", df["region"].nunique())

print("\nData loaded successfully!")
