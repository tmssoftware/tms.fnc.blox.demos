# TMS FNC Blox - Ask AI

[Blox demos](../../../../README.md) / [Editor](../../../../README.md#editor) / Ask AI

Shows the AI functions of a diagram, `TTMSFNCBloxAI`. Explain reads the steps, branches and dead ends of the diagram and Tidy up lays it out; both work without a model. A change is a proposal: the plan in words and a preview in the diagram, which you accept or skip, and one Undo takes it back. Two prepared changes show this without a model. To ask in your own words, put a `TTMSFNCAIService` on the form, link it to the Service property of the AI component and give the key in its OnGetAPIKey event; never store a key in the application.

## Controls

`TTMSFNCBloxAI`, `TTMSFNCBloxControl`

## Same family: Editor

- [Editor in a Panel](../Editor%20in%20a%20Panel/README.md)
- [Editor in Your App](../Editor%20in%20Your%20App/README.md)
- [Editor Parts](../Editor%20Parts/README.md)

Frameworks: FMX, VCL
