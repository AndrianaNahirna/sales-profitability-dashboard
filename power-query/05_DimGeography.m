let
    Source = StgOrders,
    Dimension = Table.Distinct(Table.SelectColumns(Source, {"GeographyKey", "Country", "Region", "State", "City"}))
in
    Dimension
