"""Entry point for the CLE Week 4 ingestion project."""

import logging
from pathlib import Path

from ingestion.config import load_config
from ingestion.pipeline import run_pipeline

BASE_DIR = Path(__file__).resolve().parent


def main() -> None:
    """Load configuration and process all datasets."""
    config = load_config(BASE_DIR / "config.json")

    logging.basicConfig(
        level=config.get("logging_level", "INFO"),
        format="%(asctime)s | %(levelname)s | %(message)s",
    )

    print("=" * 55)
    print("CLE WEEK 4 - MODULAR DATA INGESTION PIPELINE")
    print("=" * 55)

    for dataset in config["datasets"]:
        result = run_pipeline(
            input_path=BASE_DIR / dataset["input"],
            output_path=BASE_DIR / dataset["output"],
            id_column=dataset["id_column"],
        )

        print(f"\nDataset: {dataset['name']}")
        print(f"Cleaned records: {len(result)}")
        print(f"Output: {dataset['output']}")

    print("\nAll ingestion tasks completed successfully!")


if __name__ == "__main__":
    main()
