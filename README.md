# Sales & Profitability Dashboard

Four-page interactive retail BI report, authored as a Power BI Project (PBIP) using the fictional Tableau Sample Superstore Sales workbook. Includes a dimensional semantic model, Power Query transformations, 25 DAX measures and report definitions.

## Report pages

| Page | Business question |
| --- | --- |
| Executive Overview | How do sales, profit, orders and margin change over time and across regions and categories? |
| Profitability Analysis | Which sub-categories and discount bands warrant investigation for low margins and losses? |
| Customer Analysis | How do customer segments differ in sales, observed repeat purchase and average order value? |
| Regional Performance | Where do sales, profitability and order-to-ship lag differ? |

Each page includes four KPI cards, three local dropdown slicers, three charts and one detail table. The customer table is sorted by sales (not a Top 15 filter). The report uses the standard page tabs for navigation; cross-page slicer synchronization is not configured.

## Report preview

Screenshots from Power BI Desktop after opening and loading the project with the 2023–2026 sample workbook. No filters are applied in these previews.

### Executive Overview
![Executive Overview](reports/executive-overview.png)

### Profitability Analysis
![Profitability Analysis](reports/profitability-analysis.png)

### Customer Analysis
![Customer Analysis](reports/customer-analysis.png)

### Regional Performance
![Regional Performance](reports/regional-performance.png)

## Open and refresh

1. Download the **Superstore Sales** Excel workbook from [Tableau Public Sample Data](https://public.tableau.com/app/learn/sample-data). Use the same `Orders` worksheet and workbook version for comparable results. Convert legacy `.xls` to `.xlsx` using Excel if needed.
2. Extract the entire project to a short local path. Close any open copy of the report.
3. On Windows, run `Start-Report.cmd` (inspect the accompanying PowerShell script if desired). It locates the existing workbook or lets you select it, sets the local `SourceFile` parameter and opens `Sales.pbip`. It changes only the local M source path; it does not download anything. Alternatively, open `Sales.pbip` and use Home > Transform data > Edit parameters to set `SourceFile` manually.
4. If necessary, enable Power BI Project / enhanced report format (PBIR) in File > Options and settings > Options > Preview features and restart.
5. Select Home > Refresh; approve the local Excel source if prompted. On the first open, the report has no imported data cache.
6. Verify all four pages and slicers and run `dax/validation.dax` in DAX Query View. Save. Optionally Save As `.pbix` for private local use.

## Data model

Order-line fact `FactSales` and four dimensions (`DimDate`, `DimCustomer`, `DimProduct`, `DimGeography`), with active single-direction one-to-many relationships from dimensions to fact. `StgOrders` and `SourceFile` are shared Power Query expressions. Product, geography and customer composite keys preserve source attribute variants. The date dimension spans complete calendar years in the source.

## Reference results

The following were observed in the earlier Desktop model with the 2023–2026 workbook and filters cleared. The sales, profit, margin, orders, customers, AOV and repeat customer share reconcile with the displayed values in the current Desktop report (subject to visual rounding). The order-line count is a reference value from the earlier validation query.

| Metric | Reference |
| --- | ---: |
| Order lines | 10,194 |
| Sales | $2,326,534.35 |
| Profit | $292,296.81 |
| Margin | 12.56% |
| Orders | 5,111 |
| Customers | 804 |
| Average order value | $455.20 |
| Repeat customer share | 98.51% |

Versions of the sample vary. The source includes fictional dates, including dates beyond the date on which this example was prepared. No live business results are implied.

## Validation and publishing status

Report and model definitions are generated offline with AI assistance. JSON syntax, visual field references, page bounds and layout overlap were checked programmatically; The project was opened in Power BI Desktop and all four report pages rendered with loaded data on 15 December 2026; actual screenshots are included above. A PBIX copy was saved locally. Filter interactions, repeat refresh and the full DAX validation suite have not been independently verified for this version. See [docs/QA.md](docs/QA.md) for the remaining checks.

For GitHub, commit the PBIP definitions and documentation. The source definitions distributed here retain the portable placeholder path. If you save a locally configured PBIP, restore the placeholder in `Sales.SemanticModel/definition/expressions.tmdl` before committing to avoid exposing your Windows profile path. Do not commit local caches or raw data. Check Tableau's redistribution terms before sharing a PBIX containing imported sample data.

## Repository structure

- `Sales.pbip`: project entry point
- `Sales.Report/`: report page and visual definitions
- `Sales.SemanticModel/`: TMDL model, measures, relationships and M partitions
- `Start-Report.cmd` / `Start-Report.ps1`: optional local setup launcher
- `power-query/`, `dax/`, `theme/`: reference implementation files
- `tools/audit_source.py`: independent source audit
- `docs/`: metric notes and QA checklist

## Limitations

Source sales and profit are order-line metrics, not independently verified accounting measures. Implied costs are an arithmetic residual. Discount patterns are descriptive, not causal. Returns are not separately adjusted. Repeat customer share refers to the current filter context, not lifetime retention or churn. Ship lag is order-to-ship time, not delivery duration. Distinct customers and orders are non-additive across segments or dates.

Source: [Tableau Public Sample Data](https://public.tableau.com/app/learn/sample-data).
