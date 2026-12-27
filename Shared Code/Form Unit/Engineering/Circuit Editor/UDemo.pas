unit UDemo;

{ TMS FNC Blox - Circuit Editor

  The rules of a connection.
  - The first link point of a part is its input, the second its output. OnElementInsert sets their LinkConstraint, so
    a wire starts at an output and ends at an input; it runs for new, loaded, pasted and restored parts alike.
  - TWire is the line a drag from a link point draws (Presenter.ConnectionLineId): it needs a link point at both ends
    (RequiresConnections) and runs in right angles.
  - FindOpenEnds lists the link points without a wire; OnElementPainted marks them in the diagram. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCLooks, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreGraphics,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLinkPoint,
  VCL.TMSFNCBloxUIRegistration, VCL.TMSFNCBloxShapesElectrical, VCL.TMSFNCBloxShapesElectrical2,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreGraphics, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxUIRegistration,
  FMX.TMSFNCBloxShapesElectrical, FMX.TMSFNCBloxShapesElectrical2,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor,
  WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreGraphics, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLinkPoint,
  WEBLib.TMSFNCBloxUIRegistration, WEBLib.TMSFNCBloxShapesElectrical, WEBLib.TMSFNCBloxShapesElectrical2,
  {$ENDIF}
  UDemoFrame;

type
  { a wire: in right angles, and never without a link point at both ends }
  TWire = class(TTMSFNCBloxSideLine)
  public
    constructor Create; override;
  end;

  TForm1 = class(TDemoFrameForm)
    CircuitCaption: TDemoLabel;
    CircuitCombo: TDemoComboBox;
    AddCaption: TDemoLabel;
    AddRow1: TDemoBox;
    ResistorButton: TDemoButton;
    CapacitorButton: TDemoButton;
    AddRow2: TDemoBox;
    DiodeButton: TDemoButton;
    LampButton: TDemoButton;
    WireNote: TDemoLabel;
    EditCaption: TDemoLabel;
    RotateButton: TDemoButton;
    DeleteButton: TDemoButton;
    EditButton: TDemoButton;
    CheckCard: TDemoCard;
    CheckCaption: TDemoLabel;
    OpenList: TListBox;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure CircuitComboChange(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure RotateButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure OpenListClick(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure BloxElementInsert(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxModified(Sender: TObject);
    procedure BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
  private
    { the ids of the parts in OpenList, one per line }
    FOpenIds: TStringList;
    FAdded: Integer;
    FFilling: Boolean;
    function AddPart(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop: Double;
      AAngle: Double = 0): TTMSFNCBloxBlock;
    function AddSource(const AText: string): TTMSFNCBloxBlock;
    procedure AddWire(ASource, ATarget: TTMSFNCBloxBlock);
    procedure BuildLedCircuit;
    procedure BuildFilter;
    procedure ShowCircuit;
    procedure FindOpenEnds;
  protected
    procedure ThemeChanged(Sender: TObject); override;
  public
    destructor Destroy; override;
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
  { the link points of a part; a ground has only the input }
  lpInput = 0;
  lpOutput = 1;
  { the Tag of an add button }
  PartClasses: array[0..3] of TTMSFNCBloxElementClass = (TTMSFNCBloxResistorBlock, TTMSFNCBloxCapacitorBlock,
    TTMSFNCBloxDiodeBlock, TTMSFNCBloxLampBlock);
  PartTexts: array[0..3] of string = ('R%d 1 kOhm', 'C%d 100 nF', 'D%d 1N4148', 'L%d 12 V');
  { the size of a lamp in its own coordinates, which its text cell uses }
  LampSize = 40;
  { a new part goes in a row under the circuit }
  NewLeft = 60;
  NewTop = 290;
  NewStep = 110;
  NewPerRow = 5;
  { the numbers of the parts in the circuits end below this }
  FirstNewNumber = 10;
  RotateStep = 90;
  OpenRadius = 6;

resourcestring
  sStart = 'Drag from an output (right) to an input (left) to draw a wire.';
  sAdded = '%s added: it is on the list until both ends have a wire';
  sNoSelection = 'Select a part or a wire first.';
  sRotated = 'Rotated: the wires follow the link points (undo with Ctrl+Z)';
  sRotate = 'Rotate';
  sDeleted = 'Deleted: the open ends are on the list (undo with Ctrl+Z)';
  sInputOpen = '%s: the input has no wire';
  sOutputOpen = '%s: the output has no wire';
  sNoOpenEnds = 'None: every link point has a wire. Delete a wire to see the check.';
  sSelected = '%s is selected';
  {$IFNDEF WEBLIB}
  sEdited = 'The diagram editor wrote its changes back.';
  {$ENDIF}

{ TWire }

constructor TWire.Create;
begin
  inherited;
  RequiresConnections := True;
  Routing := lrOrthogonal;
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  FOpenIds := TStringList.Create;
  Blox.Presenter.ConnectionLineId := TWire.ClassName;
  ShowCircuit;
end;

destructor TForm1.Destroy;
begin
  FreeAndNil(FOpenIds);
  inherited;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([CircuitCaption, AddCaption, EditCaption, CheckCaption]);
  ColorTexts([WireNote], True);
  ColorCards([CheckCard]);
  ColorList(OpenList);
end;

procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TWire, '', 'Wire', 'Electric');
end;

{ the rules of the link points. They are not saved with a diagram, so each part gets them when it is inserted }
procedure TForm1.BloxElementInsert(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  if not (Element is TTMSFNCBloxBlock) or (Element.LinkPoints.Count = 0) then
    Exit;
  Element.LinkPoints[lpInput].LinkConstraint := lcTargetOnly;
  if Element.LinkPoints.Count > lpOutput then
    Element.LinkPoints[lpOutput].LinkConstraint := lcSourceOnly;
end;

function TForm1.AddPart(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop,
  AAngle: Double): TTMSFNCBloxBlock;
begin
  Result := AClass.Create as TTMSFNCBloxBlock;
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Angle := AAngle;
  Result.Restrictions := [crNoResize];
  Result.DefaultTextCell.WordWrap := False;
  { a lamp has its text on it; under it reads better, as with the other parts }
  if AClass = TTMSFNCBloxLampBlock then
    Result.DefaultTextCell.SetBounds(-LampSize, LampSize, 3 * LampSize, LampSize);
  Result.Text := AText;
  Blox.Blox.Add(Result);
end;

{ the voltage source of a circuit, with its text beside it: its wires leave above and below }
function TForm1.AddSource(const AText: string): TTMSFNCBloxBlock;
begin
  Result := AddPart(TTMSFNCBloxDCVoltageSourceBlock, AText, 80, 110);
  Result.DefaultTextCell.SetBounds(40, 10, 60, 40);
end;

{ from the output of ASource to the input of ATarget }
procedure TForm1.AddWire(ASource, ATarget: TTMSFNCBloxBlock);
var
  w: TWire;
begin
  w := TWire.Create;
  w.SourceLinkPoint.AnchorLink := ASource.LinkPoints[lpOutput];
  w.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[lpInput];
  Blox.Blox.Add(w);
  { in the diagram the route goes around the parts }
  w.UpdateRoute;
end;

{ a battery, a resistor and a diode in one loop }
procedure TForm1.BuildLedCircuit;
var
  battery, resistor, diode, ground: TTMSFNCBloxBlock;
begin
  battery := AddSource('V1 9 V');
  resistor := AddPart(TTMSFNCBloxResistorBlock, 'R1 470 Ohm', 200, 50);
  diode := AddPart(TTMSFNCBloxDiodeBlock, 'D1 red LED', 380, 50);
  ground := AddPart(TTMSFNCBloxGroundBlock, '', 480, 200);
  AddWire(battery, resistor);
  AddWire(resistor, diode);
  AddWire(diode, battery);
  AddWire(diode, ground);
end;

{ a source, a resistor and a capacitor to ground, with a lamp as the load }
procedure TForm1.BuildFilter;
var
  source, resistor, capacitor, lamp: TTMSFNCBloxBlock;
begin
  source := AddSource('V1 5 V');
  resistor := AddPart(TTMSFNCBloxResistorBlock, 'R1 10 kOhm', 200, 50);
  capacitor := AddPart(TTMSFNCBloxCapacitorBlock, 'C1 100 nF', 320, 130, 90);
  lamp := AddPart(TTMSFNCBloxLampBlock, 'L1 5 V', 460, 125, 90);
  AddWire(source, resistor);
  AddWire(resistor, capacitor);
  AddWire(resistor, lamp);
  AddWire(capacitor, source);
  AddWire(lamp, source);
end;

procedure TForm1.ShowCircuit;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    if CircuitCombo.ItemIndex = 0 then
      BuildLedCircuit
    else
      BuildFilter;
  finally
    Blox.EndUpdate;
  end;
  FAdded := 0;
  Blox.Presenter.ClearUndoStack;
  FindOpenEnds;
  ShowLastAction(sStart);
end;

procedure TForm1.CircuitComboChange(Sender: TObject);
begin
  ShowCircuit;
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  kind: Integer;
  part: TTMSFNCBloxBlock;
begin
  kind := TDemoButton(Sender).Tag;
  part := AddPart(PartClasses[kind], Format(PartTexts[kind], [FirstNewNumber + FAdded]),
    NewLeft + (FAdded mod NewPerRow) * NewStep, NewTop + (FAdded div NewPerRow) * NewStep);
  Inc(FAdded);
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(part);
  Blox.Presenter.PushUndoStack(part.Text);
  Blox.Arrange.ScrollIntoView(part);
  FindOpenEnds;
  ShowLastAction(Format(sAdded, [part.Text]));
end;

procedure TForm1.RotateButtonClick(Sender: TObject);
var
  I: Integer;
begin
  if Blox.Presenter.SelectedBlockCount = 0 then
  begin
    ShowLastAction(sNoSelection);
    Exit;
  end;
  for I := 0 to Blox.Presenter.SelectedCount - 1 do
    if Blox.Presenter.Selecteds[I] is TTMSFNCBloxBlock then
      Blox.Presenter.Selecteds[I].Angle := Blox.Presenter.Selecteds[I].Angle + RotateStep;
  Blox.Presenter.PushUndoStack(sRotate);
  Blox.Presenter.Redraw;
  ShowLastAction(sRotated);
end;

procedure TForm1.DeleteButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount = 0 then
  begin
    ShowLastAction(sNoSelection);
    Exit;
  end;
  Blox.Presenter.DeleteSelecteds;
  FindOpenEnds;
  ShowLastAction(sDeleted);
end;

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  BloxEditor.Execute;
  {$ELSE}
  if BloxEditor.Execute <> mrOk then
    Exit;
  FindOpenEnds;
  ShowLastAction(sEdited);
  {$ENDIF}
end;

{ after each change of the diagram, undo and redo too }
procedure TForm1.BloxModified(Sender: TObject);
begin
  if Assigned(FOpenIds) then
    FindOpenEnds;
end;

{ a link point without a wire has no other link point anchored to it }
procedure TForm1.FindOpenEnds;
var
  I: Integer;
  b: TTMSFNCBloxBlock;

  procedure CheckEnd(APoint: Integer; const AMessage: string);
  begin
    if (APoint >= b.LinkPoints.Count) or (b.LinkPoints[APoint].AnchoredCount > 0) then
      Exit;
    OpenList.Items.Add(Format(AMessage, [b.Text]));
    FOpenIds.Add(b.Id);
  end;

begin
  FFilling := True;
  OpenList.Items.BeginUpdate;
  try
    OpenList.Items.Clear;
    FOpenIds.Clear;
    for I := 0 to Blox.Blox.BlockCount - 1 do
    begin
      b := Blox.Blox.Blocks[I];
      CheckEnd(lpInput, sInputOpen);
      CheckEnd(lpOutput, sOutputOpen);
    end;
    if FOpenIds.Count = 0 then
      OpenList.Items.Add(sNoOpenEnds);
  finally
    OpenList.Items.EndUpdate;
    FFilling := False;
  end;
  ColorList(OpenList);
  Blox.Presenter.Redraw;
end;

procedure TForm1.OpenListClick(Sender: TObject);
var
  part: TTMSFNCBloxElement;
begin
  if FFilling or (OpenList.ItemIndex < 0) or (OpenList.ItemIndex >= FOpenIds.Count) then
    Exit;
  part := Blox.Blox.FindElement(FOpenIds[OpenList.ItemIndex]);
  if not Assigned(part) then
    Exit;
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(part);
  Blox.Arrange.ScrollIntoView(part);
  Blox.Presenter.Redraw;
  ShowLastAction(Format(sSelected, [part.Text]));
end;

{ a ring around each open end. The canvas draws in the coordinates of the diagram, as a link point gives its place }
procedure TForm1.BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
var
  t: TTMSFNCResolvedTheme;
  p: TTMSFNCBloxPoint;
  I: Integer;
begin
  t := ThemeOf(Blox);
  if not Assigned(t) or not (Element is TTMSFNCBloxBlock) then
    Exit;
  Info.Canvas.Pen.Style := pnSolid;
  Info.Canvas.Pen.Width := 2;
  Info.Canvas.Pen.Color := t[ttError];
  Info.Canvas.Brush.BrushMode := bmClear;
  for I := 0 to Element.LinkPoints.Count - 1 do
    if Element.LinkPoints[I].AnchoredCount = 0 then
    begin
      p := Element.LinkPoints[I].BloxPoint;
      Info.Canvas.Ellipse(p.X - OpenRadius, p.Y - OpenRadius, p.X + OpenRadius, p.Y + OpenRadius);
    end;
end;

end.
