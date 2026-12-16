"""Write processed datasets to Parquet."""

import logging
from pathlib import Path

import pandas as pd

logger = logging.getLogger(__name__)


def write_parquet(
    dataframe: pd.DataFrame,
    output_path: Path,
) -> None:
    """Save a DataFrame in Parquet format."""
    output_path.parent.mkdir(parents=True, exist_ok=True)

    dataframe.to_parquet(output_path, index=False)

    logger.info("Output saved to %s", output_path)
