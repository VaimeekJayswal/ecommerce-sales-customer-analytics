let
 Source = Oracle.Database("localhost", [Service="FREEPDB1", Port=1521]),
 FulfillmentRow = Table.SelectRows(Source, each ([Item] = "VW_PBI_FULFILLMENT_FACT")),
 Fulfillment = if Table.RowCount(FulfillmentRow) > 0 then FulfillmentRow{0}[Data] else error "VW_PBI_FULFILLMENT_FACT not found"
in
 Fulfillment