unit UDemo;

{ TMS FNC Blox - Draw Custom Block

  Three logic gates written for this demo: each is a TTMSFNCBloxBlock that draws its own outline in GetBlockPath (in
  the coordinates of OriginalRect, so the shape scales with the block) and puts its link points where the wires
  connect: the inputs on the left, the output on the right. The theme colours them like every other shape. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreTypes,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLinkPoint,
  VCL.TMSFNCBloxCoreTextCell, VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxCoreTextCell, FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCBloxCoreLinkPoint, WEBLib.TMSFNCBloxCoreTextCell, WEBLib.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  { a logic gate: its inputs on the left, its output on the right (the last link point) }
  TGateBlock = class(TTMSFNCBloxBlock)
  protected
    function GateSize(out AWidth, AHeight: Double): Boolean;
    procedure SetGateLinks(AInputs: Integer);
  end;

  { an AND gate: two inputs, a flat back and a round front, one output }
  TAndGateBlock = class(TGateBlock)
  public
    constructor Create; override;
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  { an OR gate: two inputs, a curved back and a pointed front, one output }
  TOrGateBlock = class(TGateBlock)
  public
    constructor Create; override;
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  { a NOT gate: one input, a triangle with a bubble, one output }
  TNotGateBlock = class(TGateBlock)
  public
    constructor Create; override;
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  TForm1 = class(TDemoFrameForm)
    GateCaption: TDemoLabel;
    AndButton: TDemoButton;
    OrButton: TDemoButton;
    NotButton: TDemoButton;
    LinkNote: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure GateButtonClick(Sender: TObject);
  private
    { the gates added with the buttons }
    FAdded: Integer;
    function AddGate(AClass: TTMSFNCBloxElementClass; ALeft, ATop: Double): TTMSFNCBloxBlock;
    procedure AddWire(ASource, ATarget: TTMSFNCBloxBlock; AInput: Integer);
    procedure BuildCircuit;
  protected
    procedure DoShow; override;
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
  { the added gates stand in rows under the circuit }
  AddedLeft = 15;
  AddedTop = 240;
  AddedStepX = 140;
  AddedStepY = 90;
  AddedPerRow = 4;

resourcestring
  sAdded = '%s added';

{ TGateBlock }

{ the size of the gate in its own coordinates (OriginalRect): the path and the link points scale with the block }
function TGateBlock.GateSize(out AWidth, AHeight: Double): Boolean;
begin
  AWidth := OriginalRect.Right - OriginalRect.Left;
  AHeight := OriginalRect.Bottom - OriginalRect.Top;
  Result := (AWidth > 0) and (AHeight > 0);
end;

{ one input in the middle of the left side, or two at a quarter and three quarters; the output in the middle of the
  right side }
procedure TGateBlock.SetGateLinks(AInputs: Integer);
var
  w, h: Double;
begin
  if not GateSize(w, h) then
    Exit;
  LinkPoints.Clear;
  if AInputs = 1 then
    LinkPoints.AddLink(0, h / 2, aoLeft)
  else
  begin
    LinkPoints.AddLink(0, h / 4, aoLeft);
    LinkPoints.AddLink(0, 3 * h / 4, aoLeft);
  end;
  LinkPoints.AddLink(w, h / 2, aoRight);
end;

{ TAndGateBlock }

constructor TAndGateBlock.Create;
begin
  inherited;
  Text := 'AND';
  VertAlign := TTMSFNCBloxVertAlign.vaCenter;
  SetGateLinks(2);
end;

procedure TAndGateBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  w, h: Double;
begin
  inherited;
  APath.Reset;
  if not GateSize(w, h) then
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
begin
  inherited;
  Text := 'OR';
  VertAlign := TTMSFNCBloxVertAlign.vaCenter;
  SetGateLinks(2);
end;

procedure TOrGateBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  w, h: Double;
begin
  inherited;
  APath.Reset;
  if not GateSize(w, h) then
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
begin
  inherited;
  Text := 'NOT';
  VertAlign := TTMSFNCBloxVertAlign.vaCenter;
  { in the triangle, in percent of the block }
  TextCells[0].SetBounds(18, 0, 42, 100);
  TextCells[0].Font.Size := 9;
  SetGateLinks(1);
end;

procedure TNotGateBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  w, h: Double;
begin
  inherited;
  APath.Reset;
  if not GateSize(w, h) then
    Exit;
  APath.AddLine(0, h / 2, w / 4, h / 2);
  APath.CloseFigure(False);
  APath.AddLine(w / 4, 0, 0.66 * w, h / 2);
  APath.AddLine(0.66 * w, h / 2, w / 4, h);
  APath.CloseFigure;
  APath.AddEllipse(0.66 * w, 0.42 * h, 0.09 * w, 0.16 * h);
  APath.CloseFigure;
  APath.AddLine(0.75 * w, h / 2, w, h / 2);
  APath.CloseFigure(False);
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildCircuit;
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([GateCaption]);
  ColorTexts([LinkNote], True);
end;

{ a registered block can be copied, undone and loaded with a diagram; a selector lists it in its category }
procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TAndGateBlock, '', 'AND gate', GateCategory);
  RegisterElement(TOrGateBlock, '', 'OR gate', GateCategory);
  RegisterElement(TNotGateBlock, '', 'NOT gate', GateCategory);
end;

function TForm1.AddGate(AClass: TTMSFNCBloxElementClass; ALeft, ATop: Double): TTMSFNCBloxBlock;
begin
  Result := AClass.Create as TTMSFNCBloxBlock;
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Width := 120;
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

{ not ((A and B) and (C or D)) }
procedure TForm1.BuildCircuit;
var
  andGate, orGate, both, notGate: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    andGate := AddGate(TAndGateBlock, 15, 25);
    orGate := AddGate(TOrGateBlock, 15, 145);
    both := AddGate(TAndGateBlock, 215, 85);
    notGate := AddGate(TNotGateBlock, 415, 85);
    AddWire(andGate, both, Input1);
    AddWire(orGate, both, Input2);
    AddWire(both, notGate, Input1);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.GateButtonClick(Sender: TObject);
var
  gate: TTMSFNCBloxElementClass;
  b: TTMSFNCBloxBlock;
begin
  if Sender = AndButton then
    gate := TAndGateBlock
  else if Sender = OrButton then
    gate := TOrGateBlock
  else
    gate := TNotGateBlock;
  b := AddGate(gate, AddedLeft + (FAdded mod AddedPerRow) * AddedStepX,
    AddedTop + (FAdded div AddedPerRow) * AddedStepY);
  Inc(FAdded);
  Blox.Presenter.PushUndoStack(b.Text);
  Blox.Presenter.ZoomToFit;
  ShowLastAction(Format(sAdded, [b.Text]));
end;

end.
