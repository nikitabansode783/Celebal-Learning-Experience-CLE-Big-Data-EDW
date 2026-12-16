"""Data quality validation functions."""

import logging

import pandas as pd

logger = logging.getLogger(__name__)


def validate_data(
    dataframe: pd.DataFrame,
    id_column: str,
) -> None:
    """Validate identifiers and order amounts."""
    if dataframe.empty:
        raise ValueError("Dataset is empty.")

    if id_column not in dataframe.columns:
        raise ValueError(f"Missing identifier: {id_column}")

    if dataframe[id_column].isna().any():
        raise ValueError("Missing identifier values detected.")

    if dataframe[id_column].duplicated().any():
        raise ValueError("Duplicate identifier values detected.")

    if "amount" in dataframe.columns:
        if dataframe["amount"].isna().any():
            raise ValueError("Missing amounts detected.")

        if (dataframe["amount"] < 0).any():
            raise ValueError("Negative amounts detected.")

    logger.info("Data validation successful.")
