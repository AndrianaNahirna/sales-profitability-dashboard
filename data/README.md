# Data source

Download **Superstore Sales** from https://public.tableau.com/app/learn/sample-data (Business section).
Save the workbook under `data/raw/`; use its actual path in the `SourceFile` Power Query.
The script expects an `Orders` worksheet in the original Excel workbook (`.xls` or `.xlsx`),
with English headers. Do not use a Global Superstore variant or a pre-aggregated CSV.

The sample represents a fictitious company; results are illustrative business analysis,
not verified operational results. Source date ranges may differ by workbook version.
Customer names and postal codes are deliberately not loaded. Check source terms before
publishing a PBIX that embeds the workbook data; do not commit the raw workbook.
