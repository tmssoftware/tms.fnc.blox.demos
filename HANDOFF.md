# HANDOFF: blox-9-demos-a

Branch `fix/blox-9-demos-a`, from `fix/blox-8-demos` d79d279. Not pushed.

## Done
- Approval Workflow (FMX, VCL, WEB): the flow runner; data answers two decisions, a button the two of a person.
- Org Explorer (FMX, VCL, WEB): a chart from records through the database adapter; a dragged line writes ManagerId.
- Class Designer (FMX, VCL): UML classes filled from RTTI, members edited in a panel, lines drawn by hand.
- READMEs, root README lines (Approval Workflow; new sections Data and Engineering).

**On hold**: the user replans the demo set and approves a mockup first. Nothing new is started; no demo is deleted.

## Results
- Compiled against `tms.fnc.blox-4` (168519e) and `tms.fnc.blox-9/Source` (02c1641 plus uncommitted changes): Delphi 13
  Win32 FMX and VCL, and WEB, without errors, hints or warnings.
- Driver on the hidden desktop (every button, theme switch, 1000 x 700, editor closed with OK), no exceptions:
  Class Designer against blox-9; Approval Workflow and Org Explorer against blox-4 only.
- Pictures (scratch): `demos-a/shots/<FMX|VCL>-<A|O|C>/{light0,light,dark,small,...}.png`.

## Not checked
- WEB is compiled only, never run in a browser.
- Approval Workflow and Org Explorer were not run against blox-9.
- Approval Workflow: that the lanes are locked. In blox-4 the setter of `LayerName` does nothing, so there the lanes
  are not on the locked layer, although the comment and the README say so. blox-9 changes the setter; the check is
  written in the driver (`scenario.inc`), not run.
- Scaling: VCL was seen at 150 % and FMX at 100 % only, not 125 % or 200 %.

## Findings for others (Blox, not worked around)
1. FMX, Modern look: the text of a UML class block ran out of the block. **Fixed in blox-9**, seen in Class Designer on
   FMX and VCL, light and dark. The class texts are now Arial 10 on FMX, visibly smaller than the labels of the lines
   (theme font). Class Designer had no workaround to remove.
2. FMX: a word-wrapping text cell wraps "Louis Hermans" (bold) in a cell that looks wide enough; cause not looked for.
   Org Explorer sets `WordWrap := False`, which its one-line cells need anyway.
3. `ZoomMoveToFit` seems to leave out the lines: a line left of the blocks of an org chart lies on the edge of the
   control. Seen in the pictures, not traced in the source.
4. FMX: right of the vertical scroll bar a strip of the diagram stays visible.
5. Org Explorer after the editor closes with OK and no edit: some lines of the org chart have another route (a jog
   under "Olivia Maes"). Cause not looked for: the editor or the update of the adapter after it.

## Pitfalls
- The automatic layout skips a block with `crNoMove`: records drawn by the adapter then stay in one row.
- A move of the dataset cursor updates the diagram: read a dragged line before moving the cursor.

## Decisions
- VCL combo boxes, edits and buttons stay native (light) in the dark theme, as in the other demos.

## Left for the merge
- The "Same family" lists of Applications and Engineering name only the demos of this lane: Network Monitor and Floor
  Planner (Applications) and Circuit Editor (Engineering) of lane b are to be added, and lane b's section Engineering
  of the root README merged with this one.
- Remove this file before the release.

## Candidate lessons
- heavy.py: a driver that takes one run slot for all its short runs waits once, not once per demo.
