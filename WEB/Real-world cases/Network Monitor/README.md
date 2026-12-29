# TMS FNC Blox - Network Monitor

[Blox demos](../../../README.md) / [Real-world cases](../../../README.md#real-world-cases) / Network Monitor

Three features of a diagram that shows live data. **Layers**: each site of the network is a layer, shown or hidden with one property (`Layer.Visible`). **Own painting**: `TDeviceBlock` draws the picture of a device in `DrawBlock`, so it is the same in the editor and in an export; the live marks, a status dot on a device and the load colour on a line, are painted over the diagram in `OnElementPainted`. **Select and scroll**: a click on an alarm selects the device and brings it into view, also when its layer was hidden. A timer makes up the values; "Next change" makes one change. "Edit the diagram" opens the diagram editor.

## Controls

`TTMSFNCBloxControl`, `TTMSFNCBloxEditor`

## Same family: Real-world cases

- [Floor Planner](../../../FMX/Real-world%20cases/Floor%20Planner/README.md)
- [Blox Studio](../../../FMX/Real-world%20cases/Blox%20Studio/README.md)

Frameworks: FMX, VCL, WEB
