# Handoff: blox-9-demos-c [Opus/medium]

Done: Diagrams/Shape Gallery, Diagrams/Layout and Export (FMX, VCL, WEB), Editor/Ask AI (FMX, VCL).
Compile: Delphi 13 Win32 FMX and VCL without hints or warnings, WEB ok (democheck.py compile, Blox E:/Delphi/tms.fnc.blox-4).
Next: last click-through of Ask AI and Layout and Export after the rework; review of the pictures.

Pitfalls
- A TTMSFNCBloxSelector without BloxControl starts empty on FMX until it is resized: link BloxControl in the form.
- A VCL click run with --ppi 96 on a 150 % machine shows native fonts too small; the pictures of `shoot` are right.

Decisions
- WEB saves PDF only: SaveToImage gives a bitmap there and the bitmap has no download, SVG does not exist on WEB.
- Ask AI holds no service and no key; the prepared changes are the JSON steps a model answers with.
