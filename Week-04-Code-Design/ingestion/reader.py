"""Read source datasets."""

import logging
from pathlib import Path

import pandas as pd

logger = logging.getLogger(__name__)


def read_csv(input_path: Path) -> pd.DataFrame:
    """Read a CSV file into a Pandas DataFrame."""
    if not input_path.exists():
        raise FileNotFoundError(f"Input file not found: {input_path}")

    dataframe = pd.read_csv(input_path)

    logger.info("Loaded %s rows from %s", len(dataframe), input_path)

    return dataframe
