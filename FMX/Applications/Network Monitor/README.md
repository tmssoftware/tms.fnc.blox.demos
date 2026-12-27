# TMS FNC Blox - Network Monitor

[Blox demos](../../../README.md) / [Applications](../../../README.md#applications) / Network Monitor

Three features of a diagram that shows live data. **Layers**: each site of the network is a layer, shown or hidden with one property (`Layer.Visible`). **Own painting**: `TDeviceBlock` draws the picture of a device in `DrawBlock`, so it is the same in the editor and in an export; the live marks, a status dot on a device and the load colour on a line, are painted over the diagram in `OnElementPainted`. **Select and scroll**: a click on an alarm selects the device and brings it into view, also when its layer was hidden. A timer makes up the values; "Next change" makes one change. "Edit the diagram" opens the diagram editor.

## Controls

`TTMSFNCBloxControl`, `TTMSFNCBloxEditor`

## Same family: Applications

- [Blox Studio](../Blox%20Studio/README.md)
- [Floor Planner](../Floor%20Planner/README.md)

Frameworks: FMX, VCL, WEB
