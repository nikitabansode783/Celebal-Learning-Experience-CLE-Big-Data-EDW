"""Configuration management for the ingestion pipeline."""

import json
from pathlib import Path
from typing import Any


def load_config(config_path: Path) -> dict[str, Any]:
    """Load configuration from a JSON file."""
    with config_path.open("r", encoding="utf-8") as file:
        config = json.load(file)

    if "datasets" not in config:
        raise ValueError("Configuration must contain datasets.")

    return config
