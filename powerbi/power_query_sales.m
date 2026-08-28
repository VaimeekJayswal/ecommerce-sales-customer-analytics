let
 Source = Oracle.Database("localhost", [Service="FREEPDB1", Port=1521]),
 SalesRow = Table.SelectRows(Source, each ([Item] = "VW_PBI_SALES_FACT")),
 Sales = if Table.RowCount(SalesRow) > 0 then SalesRow{0}[Data] else error "VW_PBI_SALES_FACT not found"
in
 Sales