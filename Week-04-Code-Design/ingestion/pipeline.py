"""Coordinate the reusable data ingestion pipeline."""

import logging
from pathlib import Path

import pandas as pd

from ingestion.cleaner import clean_data
from ingestion.reader import read_csv
from ingestion.validator import validate_data
from ingestion.writer import write_parquet

logger = logging.getLogger(__name__)


def run_pipeline(
    input_path: Path,
    output_path: Path,
    id_column: str,
) -> pd.DataFrame:
    """Execute reading, cleaning, validation and writing."""
    try:
        logger.info("Starting pipeline for %s", input_path.name)

        raw_data = read_csv(input_path)

        cleaned_data = clean_data(raw_data, id_column)

        validate_data(cleaned_data, id_column)

        write_parquet(cleaned_data, output_path)

        logger.info(
            "Pipeline completed successfully: %s rows",
            len(cleaned_data),
        )

        return cleaned_data

    except Exception:
        logger.exception("Pipeline execution failed.")
        raise
