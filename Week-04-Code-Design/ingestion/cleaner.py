"""Data cleaning and transformation functions."""

import logging

import pandas as pd

logger = logging.getLogger(__name__)


def clean_data(
    dataframe: pd.DataFrame,
    id_column: str,
) -> pd.DataFrame:
    """Clean column names, duplicates, nulls and data types."""
    df = dataframe.copy()
    original_count = len(df)

    # Standardize column names
    df.columns = df.columns.str.strip().str.lower().str.replace(r"\s+", "_", regex=True)

    if id_column not in df.columns:
        raise ValueError(f"Missing required column: {id_column}")

    # Remove duplicate records
    df = df.drop_duplicates()

    # Remove records with missing IDs
    df = df.dropna(subset=[id_column])

    # Convert ID columns
    for column in ["id", "customer_id"]:
        if column in df.columns:
            df[column] = pd.to_numeric(df[column], errors="raise").astype("Int64")

    # Clean numeric values
    if "amount" in df.columns:
        df["amount"] = pd.to_numeric(df["amount"], errors="raise")

        median_amount = df["amount"].median()

        if pd.isna(median_amount):
            raise ValueError("All amount values are missing.")

        df["amount"] = df["amount"].fillna(median_amount).astype("float64")

    # Convert date columns
    if "order_date" in df.columns:
        df["order_date"] = pd.to_datetime(df["order_date"], errors="raise")

    logger.info(
        "Cleaning completed: %s rows before, %s rows after",
        original_count,
        len(df),
    )

    return df
