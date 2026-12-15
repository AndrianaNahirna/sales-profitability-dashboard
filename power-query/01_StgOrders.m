let
    Workbook = Excel.Workbook(File.Contents(SourceFile), null, true),
    Sheet = Workbook{[Item="Orders", Kind="Sheet"]}[Data],
    Headers = Table.TransformColumnNames(Table.PromoteHeaders(Sheet, [PromoteAllScalars=true]), Text.Trim),
    Country = if Table.HasColumns(Headers, "Country/Region") and not Table.HasColumns(Headers, "Country")
        then Table.RenameColumns(Headers, {{"Country/Region","Country"}}) else Headers,
    Required = {"Row ID","Order ID","Order Date","Ship Date","Ship Mode","Customer ID","Segment",
        "Country","City","State","Region","Product ID","Category","Sub-Category","Product Name",
        "Sales","Quantity","Discount","Profit"},
    State = if Table.HasColumns(Country, "State/Province") and not Table.HasColumns(Country, "State") then Table.RenameColumns(Country, {{"State/Province","State"}}) else Country,
    Selected = Table.SelectColumns(State, Required),
    Typed = Table.TransformColumnTypes(Selected, {
        {"Row ID", Int64.Type}, {"Order ID", type text}, {"Order Date", type date}, {"Ship Date", type date},
        {"Ship Mode", type text}, {"Customer ID", type text}, {"Segment", type text},
        {"Country", type text}, {"City", type text}, {"State", type text}, {"Region", type text},
        {"Product ID", type text}, {"Category", type text}, {"Sub-Category", type text}, {"Product Name", type text},
        {"Sales", type number}, {"Quantity", Int64.Type}, {"Discount", type number}, {"Profit", type number}}, "en-US"),
    TextCols = {"Order ID","Ship Mode","Customer ID","Segment","Country","City","State","Region",
        "Product ID","Category","Sub-Category","Product Name"},
    Clean = Table.TransformColumns(Typed, List.Transform(TextCols, each {_, Text.Trim, type text})),
    Missing = Table.SelectRows(Clean, each List.Contains(Record.FieldValues(_), null) or
        List.AnyTrue(List.Transform(Record.FieldValues(Record.SelectFields(_, TextCols)), each _ = ""))),
    Invalid = Table.SelectRows(Clean, each [Quantity] <= 0 or [Sales] < 0 or [Discount] < 0 or
        [Discount] > 1 or [Ship Date] < [Order Date]),
    Checked = if Table.RowCount(Clean)=0 then error "Orders sheet is empty."
        else if Table.RowCount(Missing)>0 then error "Missing required fields; inspect source."
        else if Table.RowCount(Invalid)>0 then error "Invalid quantity, sales, discount or dates; inspect source."
        else if Table.RowCount(Clean) <> List.Count(List.Distinct(Clean[Row ID]))
            then error "Row ID is not unique; inspect source." else Clean,
    // JSON encoding avoids collisions from delimiters in product names or cities.
    Key = (parts as list) as text => Binary.ToText(Json.FromValue(parts), BinaryEncoding.Base64),
    CustomerKey = Table.AddColumn(Checked, "CustomerKey", each Key({[Customer ID],[Segment]}), type text),
    ProductKey = Table.AddColumn(CustomerKey, "ProductKey", each Key({[Product ID],[Category],[#"Sub-Category"],[Product Name]}), type text),
    GeographyKey = Table.AddColumn(ProductKey, "GeographyKey", each Key({[Country],[Region],[State],[City]}), type text),
    Band = Table.AddColumn(GeographyKey,"Discount Band", each if [Discount]=0 then "0%" else if [Discount]<=0.1 then "0–10%" else if [Discount]<=0.2 then "10–20%" else if [Discount]<=0.4 then "20–40%" else "40%+", type text),
    BandSort = Table.AddColumn(Band, "Discount Sort", each if [Discount]=0 then 0 else if [Discount]<=0.1 then 1 else if [Discount]<=0.2 then 2 else if [Discount]<=0.4 then 3 else 4, Int64.Type),
    ShipDays = Table.AddColumn(BandSort,"Ship Days",each Duration.Days([Ship Date]-[Order Date]),Int64.Type)
in
    ShipDays
