# Handoff: blox-9-demos-c [Opus/medium]

On hold: the coordinator stopped the demo work (27-12), the set is being planned again and a new mockup comes first. Nothing was deleted.

## Done
- Diagrams/Shape Gallery (FMX, VCL, WEB): the registered shapes, their look settings and the code of the shown shape.
- Diagrams/Layout and Export (FMX, VCL, WEB): layout kinds, direction, spacing and routing; the page before PDF, PNG, SVG and print.
- Editor/Ask AI (FMX, VCL): explain, tidy, three prepared changes as a proposal with preview, accept, skip and undo; no service, no key.
- Editor/Editor in Your App (FMX, VCL, WEB): pages and parts of the diagram editor, with the code of the choice.
- READMEs, the lines in the root README and the links of the Diagrams siblings.

## Checked
- Compile, Delphi 13 Win32: all four on FMX and VCL ok against Blox 9 commit 02c1641 (a `git archive` of it).
- Click-through on the hidden desktop, FMX and VCL, light, dark and smaller window (957 x 568), against Blox 4: Shape Gallery and
  Layout and Export 0 errors, pictures looked at (of VCL Layout and Export only the result, not the pictures).

## Not checked
- WEB does not compile against Blox 9 (finding 1). It was ok only against a scratch copy with that finding changed. Before that, Shape
  Gallery and Layout and Export compiled on WEB against Blox 4. No WEB demo was opened in a browser.
- Ask AI: the click run (0 errors) was before the last fixes: the third change now sets `Fill.Color` (`FillColor` was refused),
  `Enabled` is True, the answer pane is narrower. Those compile, they were not run.
- Editor in Your App: compiled only, never started; no picture.
- Shape Gallery, Layout and Export and Ask AI were not run against Blox 9.
- 125 to 200 % scaling was not checked for any of the four; exactly 1000 x 700 was not used.

## Findings for others
1. Blox 9, WEB: TMSFNCBloxEditor.pas does not compile (02c1641). pas2js refuses `BloxKindPages[AKind]` and `BloxCellPlaces[I][0]` on
   arrays declared with two dimensions ("Wrong number of parameters for array"), and the two-dimensional constant of an enumeration
   itself. In a scratch copy `array[TTMSFNCBloxEditorSelectionKind] of array[0..4] of ...` and `BloxCellPlaces[I, 0]` compiled.
2. Blox 9, FMX, uncommitted work seen at 12:30: TMSFNCBloxCoreElement.pas line 89 uses TTMSFNCBloxElement before its forward
   declaration (E2003 / E2004). Probably an edit in progress.
3. A TTMSFNCBloxSelector without BloxControl started empty on FMX and was filled later; on VCL it was filled at once. Reproduce: an
   aligned selector on an FMX form, BloxControl not set. The demo links BloxControl, which shows it at once. Cause not looked up.
4. TTMSFNCBloxAI, summary of a proposal: "1 lines to add", "1 shapes to add".
5. TTMSFNCBloxAI, set step: the path `FillColor` is refused (not published), `Fill.Color` is the published one.

## Pitfalls
- A VCL click run with --ppi 96 on a 150 % machine draws native fonts too small; `democheck.py shoot` shows them right.
- Blox 9 is being changed: compile against a commit of it, not the folder.

## Decisions
- WEB saves a PDF only: SaveToImage gives a bitmap without a download there, SVG export does not exist on WEB.
- The check boxes have a separate label: the text of a native VCL check box does not follow the theme colours.

## Next, when the new plan is approved
Keep, change or merge the four demos as the plan says; then run what "Not checked" lists.

## Lessons
None.
