
import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

df = pd.read_csv(BASE_DIR / "data" / "sales.csv")
df["revenue"] = df["quantity"] * df["price"]

report_title = "Regional Sales Performance Report"

print(report_title)
print("=" * 40)
print(df.groupby("product")["revenue"].sum())
