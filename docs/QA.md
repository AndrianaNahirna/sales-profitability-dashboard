# Desktop acceptance checks (not yet executed)

- Open `Sales.pbip` in current Power BI Desktop. Verify all four named tabs appear.
- Set SourceFile to the existing `.xlsx` with an Orders sheet; refresh and resolve any data source prompt.
- Check Model view: five loaded tables, four active dimension-to-fact relationships, single-direction filtering.
- Verify `DimDate[Date]` is the date key and the date table is marked if necessary.
- Run `dax/validation.dax`. Compare the earlier workbook reference metrics in README (a different workbook version can legitimately differ).
- Clear filters; test each slicer on each page and compare card totals with table results.
- Confirm month chronology, discount band order, percent/currency formats, card display units and no clipped labels. Adjust visual formatting only if needed.
- Check that repeat customer share reflects filtered context and ship lag is not described as delivery time.
- Save the project; optionally save a private PBIX copy.
- Capture four genuine report screenshots and add them to `reports/` before publishing.
- Restore the placeholder source path before committing; keep raw workbook and local caches out of Git.

Offline checks performed: parse all JSON, validate generated visual fields against model definitions,
check page references, visual positions and overlapping rectangles. This is not Microsoft schema validation
or a successful Desktop runtime test.
