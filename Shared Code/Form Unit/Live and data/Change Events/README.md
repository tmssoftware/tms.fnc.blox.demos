# TMS FNC Blox - Change Events

[Blox demos](../../../../README.md) / [Live and data](../../../../README.md#live-and-data) / Change Events

Every shape and line that comes or goes is told to the application with the reason. `OnElementInsertReason` says new, paste, undo, redo or load; `OnElementRemoveReason` says delete, cut, ungroup, undo, redo or load. An application that keeps data with its shapes knows so when a shape is really gone and when it only comes back as another object. Copy and paste the selected shape, undo it, delete a shape or load the sample, and read the list. "Refuse to delete the start" gives the first shape the restriction `crNoDelete`.

## Controls

`TTMSFNCBloxControl`

## Same family: Live and data

- [Flow Runner](../Flow%20Runner/README.md)
- [Diagram from Data](../Diagram%20from%20Data/README.md)
- [Fields on Shapes](../Fields%20on%20Shapes/README.md)
- [Write Back](../Write%20Back/README.md)

Frameworks: FMX, VCL, WEB
