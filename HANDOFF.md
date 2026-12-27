# HANDOFF: blox-9-demos-a

Branch `fix/blox-9-demos-a`, from `fix/blox-8-demos` d79d279. Not pushed.

## Done
- Approval Workflow (FMX, VCL, WEB): the flow runner; data answers two decisions, a button the two of a person.
- Org Explorer (FMX, VCL, WEB): a chart from records through the database adapter; a dragged line writes ManagerId.
- Class Designer (FMX, VCL): UML classes filled from RTTI, members edited in a panel, lines drawn by hand.
- READMEs, root README lines (Approval Workflow; new sections Data and Engineering).

## Results
- Delphi 13 Win32 FMX and VCL, WEB (compile only, not run in a browser): no errors, hints or warnings.
- Driver on the hidden desktop: every button, theme switch, 1000 x 700, editor closed with OK: no exceptions.
- Pictures (scratch): `demos-a/shots/<FMX|VCL>-<A|O|C>/{light,dark,small,...}.png`.

## Findings for others (Blox, not worked around)
1. FMX, Modern look: a UML class block is too small, its text runs over the border and into the next compartment.
   `TTMSFNCBloxUMLBaseClassBlock.BuildBlock` measures on a canvas without the theme's font mapping (`MapFont` does
   nothing there), but the block is painted in the theme font. Reproduction: a class block with a few members on FMX
   with Fluent Light: 169 x 78 with the plain font (Arial 10), 226 x 107 once the cells have Segoe UI 14.
   VCL fits only because its plain font is larger. Visible in Class Designer on FMX.
2. FMX: a word-wrapping text cell wraps "Louis Hermans" (bold) in a cell that is wide enough. Org Explorer sets
   `WordWrap := False`, which its one-line cells need anyway.
3. `ZoomMoveToFit` counts the blocks, not the lines: a line routed left of the blocks of an org chart lies on the
   edge of the control.
4. FMX: right of the vertical scroll bar a strip of the diagram stays visible.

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
