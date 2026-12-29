# TMS FNC Blox - Floor Planner

[Blox demos](../../../../README.md) / [Real-world cases](../../../../README.md#real-world-cases) / Floor Planner

Four features of a diagram that is drawn to scale. **Real units**: the furniture shapes are declared in centimetres; one metre of the floor is one centimetre of the diagram, so the rulers count metres and the snap grid follows them. **Restrictions**: a wall cannot be selected, moved or deleted, a desk can be moved and rotated but keeps its size. **Own check**: after each change the rotated outlines are compared, and `OnElementPainted` marks furniture that overlaps a wall or other furniture. **True scale**: `ExportOptions` saves a PDF at 1:50, 1:25 or 1:20 over as many A4 pages as the plan needs. "Edit the plan" opens the diagram editor.

## Controls

`TTMSFNCBloxControl`, `TTMSFNCBloxEditor`

## Same family: Real-world cases

- [Network Monitor](../Network%20Monitor/README.md)
- [Blox Studio](../../../../FMX/Real-world%20cases/Blox%20Studio/README.md)

Frameworks: FMX, VCL
