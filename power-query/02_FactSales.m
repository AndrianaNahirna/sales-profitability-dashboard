let
    Source = StgOrders,
    Fact = Table.SelectColumns(Source, {"Row ID","Order ID","Order Date","Ship Date","Ship Mode",
        "Customer ID","CustomerKey","ProductKey","GeographyKey","Sales","Quantity","Discount","Profit",
        "Discount Band","Discount Sort","Ship Days"})
in
    Fact
