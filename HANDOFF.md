# Blox 4.0 phase 8 step 1: demos (lane blox-8-demos, branch fix/blox-8-demos)

Agent "Blox demos [Opus/high]" (Claude Opus 5.5). Base: fix/blox-5-ide ee40194 (Blox Studio). Built against the Blox
sources of `E:/Delphi/tms.fnc.blox-4-features/Source` (fix/blox-4-features 4da9466; from round 3 eb4b536, read only) and Core
`E:/Delphi/tms.fnc.core-blox-gate` (read only). Scratch: `<scratchpad>/phase8/demos`.

## Plan (written before the first demo change)

Model: the Core 5.0 demos (`tms.fnc.core.demos-theming-rev`): `<framework>/<family>/<demo>`, one shared form unit per
demo in `Shared Code/Form Unit/<family>/<demo>` (`UDemo.fmx` for FMX, `UDemo.dfm` for VCL and WEB), the shared frame
`Shared Code/Business Logic/Demo Frame/UDemoFrame` (a copy of Core's: header with crumb, title, description, theme
family and Light / Dark / Auto, "About this demo" with the README, settings panel on the left with the last action,
content on the right, `ThemeManager` 'Fluent Light' following the system), a README per demo folder (what it shows,
the controls, the family) and a root README with the families. Core-demo variant: Delphi, FNC Core and FNC Blox only,
native chrome that follows the theme in code, every form designer-built (inherited from the frame), code only for
events and data.

| Family | Demo | FMX | VCL | WEB | LCL | Was |
|---|---|---|---|---|---|---|
| Start here | Blox Showcase | yes | yes | yes | - | new |
| Diagrams | Flowchart | yes | yes | - | layout only | Sample 2 |
| Diagrams | Navigator | yes | yes | yes | - | Navigator / Navigator Demo |
| Custom shapes | Draw Custom Block | yes | yes | yes | - | Draw Custom Block / Custom Draw Block |
| Custom shapes | SVG Custom Block | yes | yes | yes | - | SVG Custom Block / Custom SVG Block |
| Applications | Blox Studio | yes | - | - | - | FMX/BloxStudio (kept, moved, README) |

Blox Showcase (the flagship): the diagram (Modern look, themed) with the shape library on its left and the overview
(navigator) under it; the settings panel in sections:
- Diagram: an order flow (live), an org chart from a dataset (TTMSFNCBloxDatabaseAdapter on a TClientDataSet, follows
  record changes: "Add an employee"), 5,000 shapes (built in code, the time in the last action); the look (Modern /
  Classic).
- Live flowchart: TTMSFNCBloxFlowRunner, Run / Step / Reset, the answer at the decision (built as a run bar over the
  diagram, not in the settings: the settings then fit the panel at 100 % without scrolling).
- Arrange and layout: align / distribute / same size on the selection (Arrange), automatic layout (Layout kind,
  ApplyLayout), one undo step each.
- Edit and export: the diagram editor window (TTMSFNCBloxEditor.Execute: edits a copy, OK writes back); export to
  PNG / SVG / PDF (FMX, VCL; WEB: PDF as a download).
- Ask AI (FMX and VCL only, no key, no model): a TTMSFNCBloxAI companion made in code under `{$IFNDEF WEBLIB}` (as
  the Chart Sales Dashboard), linked to the editor (Ask AI button and pane in the editor window); "Explain this
  diagram" (structure read locally) and "Tidy the layout" work without a model.

Every demo: designer-built form, light and dark, no clipped text at 100 / 150 / 200 %, README.

## Decisions

- LCL: the released LCL demo (Sample 2) becomes Diagrams / Flowchart in the showcase layout (header, settings,
  content), without theme manager or 4.0 features (LCL has none); it stands for "LCL layout only" of the showcase
  (one LCL demo, not two copies of the same diagram).
- The order flow of the showcase is built in code (one routine, as the templates do): the runner needs an end step
  the Flowchart template does not have, and a diagram in code is what a customer reads to learn the API.
- The AI companion is made in code on FMX and VCL: the VCL and WEB form file is shared and WEB has no AI.

- Draw Custom Block: AND / OR / NOT gates (one TGateBlock base sets the link points; each gate draws its outline),
  replacing the single AND port of the old demo, with a small circuit built in code.
- SVG Custom Block: the SVG files sit next to each project; the frame's DemoFile finds them from the folder of the
  executable up (FMX, VCL), on WEB they are deployed next to the page (`<None Include>` in the .dproj) and loaded
  with LoadFromURL. The photo background of the old FMX demo (an unsplash JPG) is dropped. The panel power is fixed
  per panel (no Random), so the sum is the same every run.
- Settings scroll box only in the showcase (its settings are 544 px high); the other demos fit the panel.
- The cable colour (orange) of the SVG demo and the own colours of the Flowchart are demo colours (the subject),
  next to a "Theme colours" choice.

## Status

| Demo | FMX | VCL | WEB | LCL |
|---|---|---|---|---|
| Start here / Blox Showcase | win32 + win64 ok, smoke ok | win32 + win64 ok, smoke ok | ok | - |
| Diagrams / Flowchart | ok, smoke ok | ok, smoke ok | - | written, not compiled |
| Diagrams / Navigator | ok, smoke ok | ok, smoke ok | ok | - |
| Custom shapes / Draw Custom Block | ok, smoke ok | ok, smoke ok | ok | - |
| Custom shapes / SVG Custom Block | ok, smoke ok | ok, smoke ok | ok | - |
| Applications / Blox Studio | ok, smoke ok | - | - | - |

Verification (harness democheck, Delphi 13, Core `tms.fnc.core-blox-gate`, Blox `tms.fnc.blox-4-features/Source`):
compile FMX / VCL win32 and win64 and WEB with zero warnings and hints from the demo code; smoke (open, load, close
on the hidden desktop) of every FMX and VCL demo without an exception; shots in Fluent Light and Fluent Dark with no
low-contrast text in the showcase (pictures in `<harness results>/blox-4.0-handoffs/phase8-demos/`).

150 % and 200 %: every FMX and VCL demo opened at 144 and 192 DPI (`democheck click --ppi 144 192 --maxsteps 1`:
the open, theme and smaller-window checks, no walk): no errors, no warnings, no geometry issues after the fix below
(the showcase's row combos and the answer combo of the run bar now fill their row, so a narrower window no longer
pushes them under their button or out of the bar).

Not run: the LCL compile (the harness checks the LCL packages, not the LCL demos: `lcl_check.py`).
Note for the shots: `democheck shoot` runs the executable from its build folder, so a demo that reads a file next to
its project (SVG Custom Block) shows no pictures there unless the files are copied beside the build.

### G5 look fixes

- Blox Studio follows the theme: a theme manager on the start page (Fluent, light or dark as the system), and the
  page is built again in the new theme when the theme changes (the Core editor parts take their colours when they
  are built); the recent list takes the theme colours too. A diagram window opens in the theme in effect; a window
  that is already open should follow by itself since Blox eb4b536, but does not yet: see round 3.
- SVG Custom Block: the power is a caption under the converter (a picture block without a picture: its text alone,
  not selectable), no longer text over the picture.
- Pictures: `blox-studio-fmx-light/dark.png`, `svg-custom-block-fmx/vcl-light/dark.png` in phase8-demos.

### Round 3: Blox final (eb4b536)

- Renames: `lkLayered` / `lkTree` / `lkOrgChart` became `blkLayered` / `blkTree` / `blkOrgChart` (Showcase, Draw
  Custom Block). No `RouteLines` and no `UndoStack.Undo / Redo / Clear` in the demos; they keep
  `Presenter.ClearUndoStack` after building a diagram in code (still public: it takes the built diagram as the
  baseline, which `NewUndoHistory` does not, and the demos want Undo to stop at their own diagram).
- Blox Studio: no workaround for the diagram windows (there was none); only the comment of the start page changed.
  The start page is still built again on a theme change (the Core editor parts take their colours when built).
- Verification against eb4b536: compile FMX / VCL win32 + win64 and WEB, zero warnings and hints from the demo code;
  smoke of the 11 FMX / VCL demos ok; `click --ppi 144 192 --maxsteps 1` of the 11: errors 0, warnings 0, no
  geometry issues; showcase shots retaken (Fluent Light / Dark, low contrast 0): `blox-showcase-fmx/vcl-light/dark.png`.
- Found, for the Blox lane (not fixable in the demo): the Blox editor window does not follow a theme change made by a
  theme manager. `TTMSFNCBloxEditorWindow.DoThemeChanged` (FMX.TMSFNCBloxEditor.pas, about line 1658) takes the new
  theme from `TTMSFNCTheme.EffectiveThemeName(nil)`, which returns '' there, so it skips
  `SetEditorFormAppearance` and the window keeps its old colours (only some edits repaint grey). Measured in a scratch
  copy of Blox Studio on the hidden desktop: after the switch `TTMSFNCTheme.Current` = Fluent Dark and
  `TTMSFNCEditorTools.EditorThemeName(nil)` = Fluent Dark, `EffectiveThemeName(nil)` = '', the diagram form still
  Fluent Light. `EditorThemeName(nil)` (what the start page uses) gives the right name. Pictures:
  `blox-studio-live-theme-1-light.png` (start page and a Flowchart window, light) and
  `blox-studio-live-theme-2-dark.png` (after the switch: the start page is dark, the diagram window stays light).
  The harness `click` scenarios cannot show this (a shot only holds the windows its own step opened), so the
  pictures come from that scratch copy (a timer that opens the window, pictures both forms, switches the theme).

## Decisions for the user

- None. Blox Studio stays FMX only, as it was built (a VCL or WEB copy was not part of this step).

## Lessons

- A reflow script over `{$IFDEF}` blocks must be limited to the uses clause: it also caught a type block
  (fixed before the commit of the change).
- `democheck shoot` runs the exe from its build folder (no work copy): data files next to the project are not
  found there; `click` uses a work copy.
- A `click` scenario cannot picture a second window across steps (each shot holds only the windows its own step
  opened, and a window that opens slower than the settle time is missed): for such a picture a scratch copy of the
  demo with a timer unit, run through `democheck smoke --delay`, works on the hidden desktop.
