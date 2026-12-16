
# Week 03 - Git & GitHub Fundamentals

## CLE - Big Data & Enterprise Data Warehousing

## Project: Sales Data Analysis

A Python-based sales analysis mini-project developed
to demonstrate practical version control, branching,
collaboration workflows and GitHub repository management.

## Objectives

- Understand distributed version control.
- Maintain meaningful Git commit history.
- Develop features using independent branches.
- Create and merge Pull Requests.
- Identify and resolve merge conflicts.
- Temporarily store changes using Git stash.
- Reverse commits using Git revert.
- Protect sensitive files using .gitignore.

## Technologies Used

- Python 3.13
- Pandas
- Git
- GitHub
- Visual Studio Code
- PowerShell

## Project Structure

    Week-03-Git-GitHub/
    |-- data/
    |   |-- sales.csv
    |-- src/
    |   |-- sales_analysis.py
    |   |-- sales_report.py
    |-- documentation/
    |   |-- Git_Commands.md
    |   |-- Merge_Conflict_Resolution.md
    |-- evidence/
    |-- requirements.txt
    |-- README.md

## Dataset

The project uses a synthetic sales dataset containing
10 order records, 5 unique products and 4 regions.

## Implementation

### 1. Repository Management

Initialized the Week 3 mini-project within the existing
CLE repository and maintained its version history.

### 2. Feature Development

Developed sales summary and revenue analysis functionality
on a separate feature branch.

### 3. Pull Requests

Created Pull Requests to review and integrate feature
changes into the main branch.

### 4. Merge Conflict Resolution

Created two independent branches and modified the same
line of the sales reporting application.

Resolved the resulting merge conflict by combining
the changes and committing the resolved implementation.

### 5. Git Stash

Temporarily stored uncommitted experimental changes
and restored them using git stash pop.

### 6. Git Revert

Created a temporary experimental commit and reversed
it using git revert while preserving commit history.

### 7. Repository Security

Verified .gitignore rules for environment files,
Python cache files and temporary files.

## Branches Demonstrated

| Branch | Purpose |
|---|---|
| main | Stable project |
| feature/sales-summary | Revenue analysis |
| feature/report-format | Report title modification |
| feature/report-title | Conflict resolution |
| practice/git-stash | Stash demonstration |
| practice/git-revert | Revert demonstration |
| docs/week-03-submission | Final documentation |

## How to Run

From the Week-03-Git-GitHub directory:

    python -m pip install -r requirements.txt
    python src/sales_analysis.py
    python src/sales_report.py

## Evidence

The evidence directory contains screenshots of Git
commands, feature development, Pull Requests, merge
conflicts, stash, revert and repository security checks.

## Collaboration Status

Independent branching, merging and self-review
practicals have been performed.

Peer Pull Request review: Pending external collaborator.

## Learning Outcomes

- Practical understanding of Git version control.
- Feature-based software development.
- Pull Request management.
- Merge conflict resolution.
- Safe reversal of unwanted changes.
- Professional repository documentation.
