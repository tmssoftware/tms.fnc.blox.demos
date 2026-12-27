# Handoff: blox-9-demos-b

Branch `fix/blox-9-demos-b` (from `fix/blox-8-demos` d79d279). Three demos, cut to one group of features each.

| Demo | Frameworks | Shows |
|---|---|---|
| Applications/Network Monitor | FMX, VCL, WEB | layers, own painting (`DrawBlock` and `OnElementPainted`), live status, select and scroll to a shape |
| Applications/Floor Planner | FMX, VCL | own shapes in centimetres, restrictions, overlap check, PDF at 1:50 / 1:25 / 1:20 |
| Engineering/Circuit Editor | FMX, VCL, WEB | link point rules, wires with both ends, orthogonal routes, rotation, open-ends check |

## Outside the three demos

- `Shared Code/Business Logic/Demo Frame/UDemoFrame.pas`: one new method, `ColorList` (theme colours of a list box in a
  card), used by two of the demos. Additive; another lane that edits this unit gets a small merge.
- `README.md`: the lines of the three demos and the family Engineering. The line under Applications still says
  "Complete applications built on Blox", which no longer fits the cut of the demos: for the coordinator.

## Checks

In progress: builds are green; the click pass and the pictures follow.

## Findings for others (Blox, not changed here)

1. VCL above 96 DPI: `TTMSFNCBloxControl.ChangeDPIScale` sets `Presenter.BloxPI` to 144 at 150 %, but the diagram itself
   is not scaled (a unit stays a pixel). The rulers and the snap grid then no longer match the diagram: a shape of
   96 units (one inch in an export) measures 0.67 inch on the ruler. Seen with a plan of 12 m that read 8 m on the ruler at
   150 %. The Floor Planner sets `Presenter.BloxPI := 96` in `DoShow`, with a comment; after a move to a monitor with
   another DPI the ruler is off again.
2. A line with `Routing = lrOrthogonal` whose ends are anchored before `Blox.Add` is drawn diagonally until an end moves:
   the route is only made in a diagram, and `Add` does not route. The Circuit Editor calls `UpdateRoute` after `Add`.
   Reproduction: `l := TTMSFNCBloxSideLine.Create; l.Routing := lrOrthogonal;` anchor both ends to two blocks, then
   `Blox.Blox.Add(l)`.
3. `Presenter.ZoomToFit` in `DoShow` (before the first paint): the zoom is right, the scroll position stays 0, so a
   diagram that does not start at the top left is cut off at the right and the bottom. The plan starts at the top left.
4. `OnModified` does not fire on undo and redo (a move undone); the demos also use `OnAfterUndo` and `OnAfterRedo`.

## Lessons (candidates)

- In `OnElementPainted`, `Info.Canvas` draws in diagram coordinates (`LinkPoint.BloxPoint`, `Line.Points` as they are);
  `ClientToCanvas` there counts the scroll position and the zoom twice. It only shows after scrolling.
- `LinkConstraint` is not saved with a diagram: set it in `OnElementInsert`, which also runs on load, paste and undo.
