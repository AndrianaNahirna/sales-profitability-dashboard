let
    Source = StgOrders,
    Dimension = Table.Distinct(Table.SelectColumns(Source, {"ProductKey", "Product ID", "Product Name", "Category", "Sub-Category"}))
in
    Dimension
