let
 Source = Oracle.Database("localhost", [Service="FREEPDB1", Port=1521]),
 CustomersRow = Table.SelectRows(Source, each ([Item] = "VW_PBI_CUSTOMER_DIM")),
 Customers = if Table.RowCount(CustomersRow) > 0 then CustomersRow{0}[Data] else error "VW_PBI_CUSTOMER_DIM not found"
in
 Customers