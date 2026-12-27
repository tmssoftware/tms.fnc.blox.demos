# TMS FNC Blox - Lines and Links

[Blox demos](../../../../README.md) / [Lines and layout](../../../../README.md#lines-and-layout) / Lines and Links

The rules of a connection. **Link points**: `LinkConstraint` makes the first link point of a part an input and the second an output, so a wire only starts at an output and only ends at an input; the rules are set in `OnElementInsert`, for new, loaded and pasted parts alike. **Wires**: `TWire` is an own line class with `RequiresConnections` (it cannot end in the open) and orthogonal routing; `ConnectionLineId` makes it the line a drag from a link point draws. **Open ends**: a link point without a wire is marked in the diagram and listed under it; click a line of the list to go to the part. Double-click a part to change its value, rotate it with the button or its handle. "Edit the circuit" opens the diagram editor.

## Controls

`TTMSFNCBloxControl`, `TTMSFNCBloxEditor`

## Same family: Lines and layout

- [Automatic Layout](../Automatic%20Layout/README.md)
- [Align and Snap](../Align%20and%20Snap/README.md)
- [Restrictions](../Restrictions/README.md)

Frameworks: FMX, VCL, WEB
