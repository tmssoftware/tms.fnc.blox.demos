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

## State

On hold: the user has the demo set replanned and approves a new mockup first. The demos compile and are kept as they are.
The branch needs the Blox source of `tms.fnc.blox-9` (findings 2 and 5 are fixed there): the Circuit Editor no longer calls
`UpdateRoute`, so with an older Blox its wires are diagonal.

## Checks

Done against `tms.fnc.blox-9/Source`, last code:
- Compile: FMX and VCL (Delphi 13 Win32) of the three demos, WEB of two: all ok.
- WEB, no scratch copy of a unit: both demos start and run without a script error; Ctrl+Z in the Circuit Editor takes the added
  part away and updates the list; the wires are orthogonal without `UpdateRoute`.

Done against the older `tms.fnc.blox-4/Source`, code of commit cbbeaff:
- Click pass at 96 ppi: 0 errors and 0 warnings for Floor Planner and Network Monitor (FMX, VCL) and Circuit Editor FMX.
  Circuit Editor VCL was stopped half-way; an earlier version of it passed.
- Real mouse messages, VCL: layers hide and show (also after save and load), an alarm selects its device; a wire goes from output
  to input only; the overlap check follows undo and redo; 1 / 4 / 9 PDF pages for 1:50 / 1:25 / 1:20.

Not checked:
- the native demos running on `blox-9` (compiled only), VCL at 192 ppi, light and dark pictures of the last version (an earlier
  version was looked at in both), the WEB Showcase on `blox-9`, undo in the WEB Network Monitor.
- WEB: a wire drawn with a drag of one single mouse move came out diagonal (seen with the older source). Natively a drag of
  ten moves is orthogonal; one move was not tried there, nor a normal drag on WEB.

## Findings for others (Blox, not changed here)

1. VCL above 96 DPI: `TTMSFNCBloxControl.ChangeDPIScale` sets `Presenter.BloxPI` to 144 at 150 %, but the diagram itself
   is not scaled (a unit stays a pixel). The rulers and the snap grid then no longer match the diagram: a shape of
   96 units (one inch in an export) measures 0.67 inch on the ruler. Seen with a plan of 12 m that read 8 m on the ruler at
   150 %. The Floor Planner sets `Presenter.BloxPI := 96` in `DoShow`, with a comment; after a move to a monitor with
   another DPI the ruler is off again.
2. (Fixed in blox-9; the call is removed here.) A line with `Routing = lrOrthogonal` whose ends are anchored before `Blox.Add` is drawn diagonally until an end moves:
   the route is only made in a diagram, and `Add` does not route.
   Reproduction: `l := TTMSFNCBloxSideLine.Create; l.Routing := lrOrthogonal;` anchor both ends to two blocks, then
   `Blox.Blox.Add(l)`.
3. `Presenter.ZoomToFit` in `DoShow` (before the first paint): the zoom is right, the scroll position stays 0, so a
   diagram that does not start at the top left is cut off at the right and the bottom. The plan starts at the top left.
4. `OnModified` does not fire on undo and redo (a move undone); the demos also use `OnAfterUndo` and `OnAfterRedo`.
5. (Fixed in blox-9, confirmed.) **WEB, blocking: a form with Blox does not start.** Blox calls `TStringStream.Create('')` without `TEncoding.UTF8` in
   `WEBLib.TMSFNCBloxUIUserPresenter.pas` (1991, 4180, 6559, 7162), `WEBLib.TMSFNCBloxControl.pas` (2774, 2807, 2998) and
   `WEBLib.TMSFNCBloxDatabaseAdapter.pas` (636); `TMSFNCPersistence` in Core does pass it. `ClearUndoStack` and undo then raise
   "RangeError: byte length of Uint16Array should be a multiple of 2". Reproduction: add a block, call
   `Blox.Presenter.ClearUndoStack` in a WEB form. The WEB Showcase of the base fails at start too (its first cause was not traced).
6. WEB: the `Text` of a block ends with a line break (`DefaultTextCell.Text := FStrings.Text` in `TMSFNCBloxCoreBlock`), seen as
   "Router : down" in the alarm list. Not worked around.
7. (Fixed in blox-9, not checked here; the demo keeps `LayerObj`.) **Writing `LayerName` of an element does nothing, in every framework**: `TTMSFNCBloxElement.SetLayerName` only clears
   `FLayerNameFix`, while its XMLDoc says "Gets or sets the layer". Reproduction: `Blox.Blox.Layers.Add('A');
   b.LayerName := 'A';` and `b.LayerObj` is still nil.
8. `Angle` set in code does not repaint (`TTMSFNCBloxElement.Redraw` is empty; seen on WEB): the part turns at the next paint.
   The Circuit Editor calls `Presenter.Redraw` after it.

## Lessons (candidates)

- In `OnElementPainted`, `Info.Canvas` draws in diagram coordinates (`LinkPoint.BloxPoint`, `Line.Points` as they are);
  `ClientToCanvas` there counts the scroll position and the zoom twice. It only shows after scrolling.
- `LinkConstraint` is not saved with a diagram: set it in `OnElementInsert`, which also runs on load, paste and undo.
