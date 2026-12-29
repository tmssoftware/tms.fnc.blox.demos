# TMS FNC Blox - Draw Custom Block

[Blox demos](../../../../README.md) / [Custom shapes](../../../../README.md#custom-shapes) / Draw Custom Block

Three logic gates written for the demo (AND, OR, NOT). Each block draws its own outline in `GetBlockPath` and sets its own link points: the inputs on the left, the output on the right. The outline scales with the block and the theme colors it like every other shape. Add a gate, point at it to see its link points and drag from one to another gate to draw a wire. `RegisterElement` makes the blocks known, so that they can be copied, undone and loaded with a diagram.

## Controls

`TTMSFNCBloxControl`

## Same family: Custom shapes

- [SVG Custom Block](../SVG%20Custom%20Block/README.md)
- [Paint on Shapes](../Paint%20on%20Shapes/README.md)
- [Own Shape Library](../Own%20Shape%20Library/README.md)

Frameworks: FMX, VCL, WEB
