
# Merge Conflict Resolution

## Objective

Demonstrate how Git detects and resolves conflicting
changes between independent feature branches.

## Branches

- feature/report-format
- feature/report-title

## Conflict Scenario

Both branches originated from the same commit and
modified the report_title variable in sales_report.py.

### Branch 1

    report_title = "Regional Sales Performance Report"

### Branch 2

    report_title = "Product Revenue Analysis Report"

## Conflict Detection

The conflict was generated using:

    git merge feature/report-format

Git could not automatically combine the two changes
because they modified the same line.

## Resolution

The conflicting changes were manually combined:

    report_title = "Product and Regional Sales Performance Report"

Conflict markers were removed and the resolved file
was staged and committed.

    git add Week-03-Git-GitHub/src/sales_report.py
    git commit -m "Resolve merge conflict by combining report titles"

## Verification

The Python sales report application was executed
after conflict resolution.

The resolved branch was pushed to GitHub and
integrated into main through a Pull Request.

## Evidence

- 12_merge_conflict_detected.png
- 13_conflict_markers.png
- 14_merge_conflict_resolved.png
- 15_conflict_resolution_pr.png

## Conclusion

The practical demonstrates parallel development,
conflict detection, manual resolution and safe
integration of feature branches.

This was an independently simulated conflict,
not a conflict involving an external collaborator.
