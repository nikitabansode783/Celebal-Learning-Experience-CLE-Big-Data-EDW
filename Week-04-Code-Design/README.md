
# Week 04 - Code Design Principles

## CLE - Celebal Learning Engagement

**Track:** Big Data & Enterprise Data Warehousing

## Project: Modular Data Ingestion Pipeline

## Objective

Refactor the Week 2 Python ingestion script into a
modular, reusable, configurable and tested Python
application following professional code design principles.

## Assignment Requirements

| Requirement | Status |
|---|---|
| Refactor script into modules and functions | Completed |
| External configuration management | Completed |
| Three pytest unit tests | Completed |
| Ruff linting | Completed |
| Python type hints | Completed |
| Clean Parquet generation | Completed |

## Code Design Principles Applied

- Single Responsibility Principle (SRP)
- Separation of concerns
- Don't Repeat Yourself (DRY)
- Modular programming
- Reusable functions
- External configuration
- Type hints
- Exception handling
- Structured logging
- Automated unit testing

## Project Architecture

    CSV Source
        |
        v
    Reader Module
        |
        v
    Cleaner Module
        |
        v
    Validator Module
        |
        v
    Writer Module
        |
        v
    Clean Parquet Output

The pipeline module coordinates all processing steps,
while configuration is managed independently.

## Module Responsibilities

| Module | Responsibility |
|---|---|
| config.py | Load JSON configuration |
| reader.py | Read source CSV files |
| cleaner.py | Clean and transform data |
| validator.py | Perform data quality checks |
| writer.py | Save Parquet files |
| pipeline.py | Coordinate ingestion workflow |
| ingest.py | Main application entry point |

## Project Structure

    Week-04-Code-Design/
    |-- ingestion/
    |   |-- __init__.py
    |   |-- config.py
    |   |-- reader.py
    |   |-- cleaner.py
    |   |-- validator.py
    |   |-- writer.py
    |   |-- pipeline.py
    |-- tests/
    |   |-- test_ingestion.py
    |-- data/
    |   |-- raw/
    |   |-- cleaned/
    |-- evidence/
    |-- ingest.py
    |-- config.json
    |-- pyproject.toml
    |-- requirements.txt
    |-- README.md

## Technologies Used

- Python 3.13
- Pandas
- PyArrow
- Pytest
- Ruff
- JSON
- Git and GitHub
- Visual Studio Code

## Dataset

The datasets were originally extracted from Databricks
TPC-H sample tables during Week 2.

The existing datasets were reused for the refactored
ingestion pipeline.

## Installation

Run from the Week-04-Code-Design directory:

    python -m pip install -r requirements.txt

## Execute Pipeline

    python ingest.py

## Unit Testing

    python -m pytest -v

Tests implemented:

1. Duplicate record removal.
2. Missing value handling.
3. Negative amount validation.

Test result: 3 passed.

## Code Quality

    python -m ruff check .
    python -m ruff format --check .

Ruff is used to maintain code quality, consistent
formatting and organized imports.

## Output

| Dataset | Cleaned Rows | Output |
|---|---:|---|
| Orders | 4969 | orders_clean.parquet |
| Customers | 500 | customers_clean.parquet |

## Week 2 vs Week 4

| Week 2 | Week 4 |
|---|---|
| Single ingestion script | Modular package |
| Mixed responsibilities | Separate responsibilities |
| Dataset-specific ID logic | Configurable identifiers |
| Manual verification | Automated unit tests |
| Basic code organization | Ruff linting and type hints |
| Limited maintainability | Improved maintainability |

## Execution Evidence

The evidence directory contains screenshots of:

- Environment setup
- Pipeline execution
- Pytest results
- Ruff linting
- Parquet verification

## Supporting Resources

- CLE Week 4 roadmap
- Week 2 Python ingestion implementation
- Python documentation
- Pandas documentation
- Pytest documentation
- Ruff documentation

## Conclusion

The original ingestion script was refactored into
a modular data engineering pipeline with independent
components, external configuration, automated testing
and code quality verification.
