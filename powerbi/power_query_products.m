let
 Source = Oracle.Database("localhost", [Service="FREEPDB1", Port=1521]),
 ProductsRow = Table.SelectRows(Source, each ([Item] = "VW_PBI_PRODUCT_DIM")),
 Products = if Table.RowCount(ProductsRow) > 0 then ProductsRow{0}[Data] else error "VW_PBI_PRODUCT_DIM not found"
in
 Products