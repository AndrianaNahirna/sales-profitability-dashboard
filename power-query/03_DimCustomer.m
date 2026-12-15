let
    Source = StgOrders,
    Dimension = Table.Distinct(Table.SelectColumns(Source, {"CustomerKey", "Customer ID", "Segment"}))
in
    Dimension
