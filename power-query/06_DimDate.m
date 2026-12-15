let
    Start = Date.StartOfYear(List.Min(StgOrders[Order Date])),
    Finish = Date.EndOfYear(List.Max(StgOrders[Order Date])),
    Dates = Table.FromList(List.Dates(Start, Duration.Days(Finish-Start)+1, #duration(1,0,0,0)), Splitter.SplitByNothing(), {"Date"}),
    Typed = Table.TransformColumnTypes(Dates,{{"Date",type date}}),
    Year = Table.AddColumn(Typed,"Year",each Date.Year([Date]),Int64.Type),
    Quarter = Table.AddColumn(Year,"Quarter",each "Q" & Text.From(Date.QuarterOfYear([Date])),type text),
    MonthNo = Table.AddColumn(Quarter,"Month Number",each Date.Month([Date]),Int64.Type),
    Month = Table.AddColumn(MonthNo,"Month",each Date.ToText([Date],"MMM","en-US"),type text),
    YearMonth = Table.AddColumn(Month,"Year Month",each Date.ToText([Date],"yyyy-MM","en-US"),type text),
    MonthStart = Table.AddColumn(YearMonth,"Month Start",each Date.StartOfMonth([Date]),type date)
in
    MonthStart
