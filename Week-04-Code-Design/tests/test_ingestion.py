"""Unit tests for the reusable ingestion pipeline."""

import pandas as pd
import pytest

from ingestion.cleaner import clean_data
from ingestion.validator import validate_data


def test_remove_duplicates() -> None:
    """Verify that duplicate records are removed."""
    dataframe = pd.DataFrame(
        {
            "id": [1, 1, 2],
            "amount": [100.0, 100.0, 200.0],
        }
    )

    result = clean_data(dataframe, "id")

    assert len(result) == 2
    assert result["id"].is_unique


def test_handle_missing_values() -> None:
    """Verify missing IDs and amounts are handled."""
    dataframe = pd.DataFrame(
        {
            "id": [1, 2, None, 3],
            "amount": [100.0, None, 400.0, 300.0],
        }
    )

    result = clean_data(dataframe, "id")

    assert len(result) == 3
    assert result["id"].isna().sum() == 0
    assert result["amount"].isna().sum() == 0
    assert result.loc[result["id"] == 2, "amount"].iloc[0] == 200.0


def test_reject_negative_amounts() -> None:
    """Verify that negative amounts raise an error."""
    dataframe = pd.DataFrame(
        {
            "id": [1, 2],
            "amount": [100.0, -50.0],
        }
    )

    with pytest.raises(ValueError, match="Negative amounts"):
        validate_data(dataframe, "id")
