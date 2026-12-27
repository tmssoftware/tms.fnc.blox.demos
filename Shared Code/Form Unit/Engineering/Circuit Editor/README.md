# TMS FNC Blox - Circuit Editor

[Blox demos](../../../../README.md) / [Engineering](../../../../README.md#engineering) / Circuit Editor

The rules of a connection. **Link points**: `LinkConstraint` makes the first link point of a part an input and the second an output, so a wire only starts at an output and only ends at an input; the rules are set in `OnElementInsert`, for new, loaded and pasted parts alike. **Wires**: `TWire` is an own line class with `RequiresConnections` (it cannot end in the open) and orthogonal routing; `ConnectionLineId` makes it the line a drag from a link point draws. **Open ends**: a link point without a wire is marked in the diagram and listed under it; click a line of the list to go to the part. Double-click a part to change its value, rotate it with the button or its handle. "Edit the circuit" opens the diagram editor.

## Controls

`TTMSFNCBloxControl`, `TTMSFNCBloxEditor`

## Same family: Engineering

- (the only demo of this family)

Frameworks: FMX, VCL, WEB
