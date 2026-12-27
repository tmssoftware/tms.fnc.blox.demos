# TMS FNC Blox - Diagram from Data

[Blox demos](../../../../README.md) / [Live and data](../../../../README.md#live-and-data) / Diagram from Data

A diagram from records. The database adapter, set up in the designer, draws a block for every record of a dataset, a line from the block of its manager (`DataOptions.ParentField`) and the colour of its department (`DataOptions.ColorField`); the control lays the blocks out as an org chart. Change, add or delete a record below the chart and the chart follows. Drag the upper end of a line to another person and the record gets the new manager. "Edit" opens the chart in the diagram editor.

## Controls

`TTMSFNCBloxControl`, `TTMSFNCBloxDatabaseAdapter`, `TTMSFNCBloxEditor`

## Same family: Live and data

- [Flow Runner](../Flow%20Runner/README.md)
- [Change Events](../Change%20Events/README.md)

Frameworks: FMX, VCL, WEB
