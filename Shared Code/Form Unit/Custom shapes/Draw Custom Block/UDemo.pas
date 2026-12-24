unit UDemo;

{ TMS FNC Blox - Draw Custom Block

  Three logic gates written for this demo: each is a TTMSFNCBloxBlock that draws its own outline in GetBlockPath (in
  the coordinates of OriginalRect, so the shape scales with the block) and puts its link points where the wires
  connect: two inputs on the left, one output on the right. RegisterElement in the control's OnRegisterElements puts
  them in the shape library under "Logic gates", from where they are dragged onto the diagram; the theme colours
  them like every other shape. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector,
  VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine,
  VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxUIRegistration, VCL.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxUIRegistration, FMX.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLinkPoint, WEBLib.TMSFNCBloxUIRegistration, WEBLib.TMSFNCBloxLayout,
  {$ENDIF}
  UDemoFrame;

type
  { an AND gate: two inputs, a flat back and a round front, one output }
  TAndGateBlock = class(TTMSFNCBloxBlock)
  public
    constructor Create; override;
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  { an OR gate: two inputs, a curved back and a pointed front, one output }
  TOrGateBlock = class(TTMSFNCBloxBlock)
  public
    constructor Create; override;
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  { a NOT gate: one input, a triangle with a bubble, one output }
  TNotGateBlock = class(TTMSFNCBloxBlock)
  public
    constructor Create; override;
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  TForm1 = class(TDemoFrameForm)
    GatesCaption: TDemoLabel;
    GatesRow: TDemoBox;
    AndButton: TDemoButton;
    OrButton: TDemoButton;
    NotButton: TDemoButton;
    GatesNote: TDemoLabel;
    DiagramCaption: TDemoLabel;
    DiagramRow: TDemoBox;
    LayoutButton: TDemoButton;
    ClearButton: TDemoButton;
    LibraryCard: TDemoCard;
    LibraryTitle: TDemoLabel;
    Selector: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure AndButtonClick(Sender: TObject);
    procedure OrButtonClick(Sender: TObject);
    procedure NotButtonClick(Sender: TObject);
    procedure LayoutButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
  private
    FAdded: Integer;
    function AddGate(AClass: TTMSFNCBloxElementClass; ALeft, ATop: Double): TTMSFNCBloxBlock;
    procedure AddWire(ASource, ATarget: TTMSFNCBloxBlock; AInput: Integer);
    procedure AddNewGate(AClass: TTMSFNCBloxElementClass; const AName: string);
    procedure BuildCircuit;
  protected
    procedure ThemeChanged(Sender: TObject); override;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFNDEF FMX}
{$R *.dfm}
{$ENDIF}

const
  GateCategory = 'Logic gates';
  { the link points of a gate: the inputs first, the output last }
  Input1 = 0;
  Input2 = 1;
  { a new gate goes in the free row under the circuit, four to a row }
  NewGateLeft = 60;
  NewGateTop = 300;
  NewGateStep = 150;
  NewGatesPerRow = 4;

resourcestring
  sAndGate = 'AND gate';
  sOrGate = 'OR gate';
  sNotGate = 'NOT gate';
  sAdded = '%s added under the circuit: connect it from its link points';
  sLaidOut = 'Laid out from left to right: one undo step (Ctrl+Z)';
  sCleared = 'The diagram is empty: drag gates from the shape library';
  sStart = 'Drag a gate from the shape library, or add one with the buttons.';

function GateSize(ABlock: TTMSFNCBloxBlock; out AWidth, AHeight: Double): Boolean;
begin
  AWidth := ABlock.OriginalRect.Right - ABlock.OriginalRect.Left;
  AHeight := ABlock.OriginalRect.Bottom - ABlock.OriginalRect.Top;
  Result := (AWidth > 0) and (AHeight > 0);
end;

{ TAndGateBlock }

constructor TAndGateBlock.Create;
var
  w, h: Double;
begin
  inherited;
  if not GateSize(Self, w, h) then
    Exit;
  LinkPoints.Clear;
  LinkPoints.AddLink(0, h / 4, aoLeft);
  LinkPoints.AddLink(0, 3 * h / 4, aoLeft);
  LinkPoints.AddLink(w, h / 2, aoRight);
end;

procedure TAndGateBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  w, h: Double;
begin
  inherited;
  APath.Reset;
  if not GateSize(Self, w, h) then
    Exit;
  APath.AddLine(0, h / 4, w / 4, h / 4);
  APath.CloseFigure(False);
  APath.AddLine(0, 3 * h / 4, w / 4, 3 * h / 4);
  APath.CloseFigure(False);
  APath.AddLine(w / 4, h, w / 4, 0);
  APath.AddLine(w / 4, 0, w / 2, 0);
  APath.AddArc(w / 4, 0, w / 2, h, 270, 180);
  APath.AddLine(w / 2, h, w / 4, h);
  APath.CloseFigure;
  APath.AddLine(3 * w / 4, h / 2, w, h / 2);
  APath.CloseFigure(False);
end;

{ TOrGateBlock }

constructor TOrGateBlock.Create;
var
  w, h: Double;
begin
  inherited;
  if not GateSize(Self, w, h) then
    Exit;
  LinkPoints.Clear;
  LinkPoints.AddLink(0, h / 4, aoLeft);
  LinkPoints.AddLink(0, 3 * h / 4, aoLeft);
  LinkPoints.AddLink(w, h / 2, aoRight);
end;

procedure TOrGateBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  w, h: Double;
begin
  inherited;
  APath.Reset;
  if not GateSize(Self, w, h) then
    Exit;
  APath.AddLine(0, h / 4, 0.3 * w, h / 4);
  APath.CloseFigure(False);
  APath.AddLine(0, 3 * h / 4, 0.3 * w, 3 * h / 4);
  APath.CloseFigure(False);
  APath.AddBezier(w / 4, 0, 0.55 * w, 0, 0.7 * w, 0.2 * h, 3 * w / 4, h / 2);
  APath.AddBezier(3 * w / 4, h / 2, 0.7 * w, 0.8 * h, 0.55 * w, h, w / 4, h);
  APath.AddBezier(w / 4, h, 0.36 * w, 0.75 * h, 0.36 * w, 0.25 * h, w / 4, 0);
  APath.CloseFigure;
  APath.AddLine(3 * w / 4, h / 2, w, h / 2);
  APath.CloseFigure(False);
end;

{ TNotGateBlock }

constructor TNotGateBlock.Create;
var
  w, h: Double;
begin
  inherited;
  if not GateSize(Self, w, h) then
    Exit;
  LinkPoints.Clear;
  LinkPoints.AddLink(0, h / 2, aoLeft);
  LinkPoints.AddLink(w, h / 2, aoRight);
end;

procedure TNotGateBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  w, h, d: Double;
begin
  inherited;
  APath.Reset;
  if not GateSize(Self, w, h) then
    Exit;
  d := h / 6;
  APath.AddLine(0, h / 2, w / 4, h / 2);
  APath.CloseFigure(False);
  APath.AddLine(w / 4, 0, 0.66 * w, h / 2);
  APath.AddLine(0.66 * w, h / 2, w / 4, h);
  APath.CloseFigure;
  APath.AddEllipse(0.66 * w, (h - d) / 2, d, d);
  APath.AddLine(0.66 * w + d, h / 2, w, h / 2);
  APath.CloseFigure(False);
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildCircuit;
  ShowLastAction(sStart);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([GatesCaption, DiagramCaption, LibraryTitle]);
  ColorTexts([GatesNote], True);
  ColorCards([LibraryCard]);
end;

procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TAndGateBlock, '', sAndGate, GateCategory);
  RegisterElement(TOrGateBlock, '', sOrGate, GateCategory);
  RegisterElement(TNotGateBlock, '', sNotGate, GateCategory);
end;

function TForm1.AddGate(AClass: TTMSFNCBloxElementClass; ALeft, ATop: Double): TTMSFNCBloxBlock;
begin
  Result := AClass.Create as TTMSFNCBloxBlock;
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Width := 100;
  Result.Height := 64;
  Blox.Blox.Add(Result);
end;

{ a wire from the output of ASource (its last link point) to an input of ATarget }
procedure TForm1.AddWire(ASource, ATarget: TTMSFNCBloxBlock; AInput: Integer);
var
  l: TTMSFNCBloxSideLine;
begin
  l := TTMSFNCBloxSideLine.Create;
  l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASource.LinkPoints.Count - 1];
  l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[AInput];
  Blox.Blox.Add(l);
end;

{ (A AND B) OR (C AND D), inverted }
procedure TForm1.BuildCircuit;
var
  and1, and2, orGate, notGate: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    and1 := AddGate(TAndGateBlock, 60, 40);
    and2 := AddGate(TAndGateBlock, 60, 170);
    orGate := AddGate(TOrGateBlock, 260, 105);
    notGate := AddGate(TNotGateBlock, 460, 105);
    AddWire(and1, orGate, Input1);
    AddWire(and2, orGate, Input2);
    AddWire(orGate, notGate, Input1);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.AddNewGate(AClass: TTMSFNCBloxElementClass; const AName: string);
var
  b: TTMSFNCBloxBlock;
begin
  b := AddGate(AClass, NewGateLeft + (FAdded mod NewGatesPerRow) * NewGateStep,
    NewGateTop + (FAdded div NewGatesPerRow) * NewGateStep);
  Inc(FAdded);
  Blox.Arrange.ScrollIntoView(b);
  ShowLastAction(Format(sAdded, [AName]));
end;

procedure TForm1.AndButtonClick(Sender: TObject);
begin
  AddNewGate(TAndGateBlock, sAndGate);
end;

procedure TForm1.OrButtonClick(Sender: TObject);
begin
  AddNewGate(TOrGateBlock, sOrGate);
end;

procedure TForm1.NotButtonClick(Sender: TObject);
begin
  AddNewGate(TNotGateBlock, sNotGate);
end;

procedure TForm1.LayoutButtonClick(Sender: TObject);
begin
  Blox.Layout.Kind := lkLayered;
  Blox.Layout.Direction := ldRight;
  Blox.ApplyLayout;
  ShowLastAction(sLaidOut);
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  Blox.Blox.Clear;
  FAdded := 0;
  ShowLastAction(sCleared);
end;

end.
