unit UDemo;

{ TMS FNC Blox - Lines and Links

  A line holds on to the link points of two shapes. The LinkConstraint of a link point says which end of a line it
  takes; RequiresConnections keeps a line from ending in the open. TWire is the line a drag from a link point draws
  (Presenter.ConnectionLineId). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Graphics, VCL.TMSFNCTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreGraphics, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLineArrow, VCL.TMSFNCBloxCoreLinkPoint,
  VCL.TMSFNCBloxUIRegistration, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Edit, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreGraphics, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLineArrow, FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxUIRegistration,
  FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreGraphics,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLineArrow,
  WEBLib.TMSFNCBloxCoreLinkPoint, WEBLib.TMSFNCBloxUIRegistration, WEBLib.TMSFNCBloxShapesFlowChart,
  WEBLib.TMSFNCBloxShapesDFD,
  {$ENDIF}
  UDemoFrame;

type
  { the line of this diagram: around the shapes, with an arrow }
  TWire = class(TTMSFNCBloxLine)
  public
    { the rule for every wire, also for the one that is being drawn }
    class var NeedsBothEnds: Boolean;
    constructor Create; override;
  end;

  TForm1 = class(TDemoFrameForm)
    LineCaption: TDemoLabel;
    RouteLabel: TDemoLabel;
    RouteCombo: TDemoComboBox;
    ArrowLabel: TDemoLabel;
    ArrowCombo: TDemoComboBox;
    TextLabels: TDemoBox;
    StartLabel: TDemoLabel;
    EndLabel: TDemoLabel;
    TextRow: TDemoBox;
    StartEdit: TEdit;
    EndEdit: TEdit;
    RulesCaption: TDemoLabel;
    OutputRow: TDemoBox;
    OutputCheck: TCheckBox;
    OutputLabel: TDemoLabel;
    EndsRow: TDemoBox;
    EndsCheck: TCheckBox;
    EndsLabel: TDemoLabel;
    RuleNote: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure BloxElementInsert(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
    procedure BloxSelectionChange(Sender: TObject);
    procedure LineChange(Sender: TObject);
    procedure RuleChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    { the settings are being filled: their events change nothing }
    FShowing: Boolean;
    function AddShape(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop: Double): TTMSFNCBloxBlock;
    function AddWire(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer): TWire;
    procedure BuildDiagram;
    function PointRule(AElement: TTMSFNCBloxElement; APoint: Integer): TTMSFNCBloxLinkConstraint;
    procedure SetRules(AElement: TTMSFNCBloxElement);
    function SelectedLine: TTMSFNCBloxLine;
    procedure ShowSettings;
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
  { the link points of a shape }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  { the switch takes lines at the top and the left, and starts them at the bottom and the right }
  SwitchRules: array[lpTop..lpRight] of TTMSFNCBloxLinkConstraint = (lcTargetOnly, lcSourceOnly, lcTargetOnly,
    lcSourceOnly);
  { the items of RouteCombo: the first one is a routing, the others a line style }
  RouteAround = 0;
  Styles: array[0..3] of TTMSFNCBloxLineStyle = (lsSideLine, lsSideLine, lsLine, lsBezier);
  RouteCodes: array[0..3] of string = ('Routing := lrOrthogonal', 'LineStyle := lsSideLine', 'LineStyle := lsLine',
    'LineStyle := lsBezier');
  { the items of ArrowCombo }
  Arrows: array[0..3] of TTMSFNCBloxArrowShape = (asSolidArrow, asLineArrow, asDiamond, asNone);
  ConstraintNames: array[Boolean] of string = ('lcAll', 'lcTargetOnly');
  ShapeWidth = 130;
  ShapeHeight = 76;
  { the marks on the link points }
  MarkRadius = 5;
  CodeLines = 'Line.%s;' + sLineBreak + 'Line.StartLabel := %s;' + sLineBreak + 'Line.RequiresConnections := %s;' +
    sLineBreak + 'Shape.LinkPoints[0].LinkConstraint := %s;';

resourcestring
  sWire = 'Wire';
  sSelectedLine = 'Selected line';
  sSelectLine = 'Select a line';
  sLine = 'Line from %s to %s';
  sOpenLine = 'Line with an open end';
  sLineChanged = 'The line is changed';
  sTryRules = 'Drag from a point of a shape to draw a line';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  ALabel.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := AText;
end;

{ TWire }

constructor TWire.Create;
begin
  inherited;
  TargetArrow.Shape := asSolidArrow;
  Routing := lrOrthogonal;
  RequiresConnections := NeedsBothEnds;
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  TWire.NeedsBothEnds := IsOn(EndsCheck);
  Blox.Presenter.ConnectionLineId := TWire.ClassName;
  BuildDiagram;
end;

procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TWire, '', sWire, 'Demo');
end;

procedure TForm1.BuildDiagram;
var
  battery, switch, lamp: TTMSFNCBloxBlock;
  wire: TWire;
begin
  battery := AddShape(TTMSFNCBloxDFDProcessBlock, 'Battery', 70, 70);
  lamp := AddShape(TTMSFNCBloxFlowDatabaseBlock, 'Lamp', 600, 70);
  switch := AddShape(TTMSFNCBloxFlowActionBlock, 'Switch', 272, 204);
  AddWire(battery, switch, lpBottom, lpLeft);
  AddWire(switch, lamp, lpRight, lpBottom);
  wire := AddWire(battery, lamp, lpRight, lpLeft);
  wire.StartLabel := 'plus';
  wire.EndLabel := 'in';
  Blox.Presenter.AddSelected(wire);
  Blox.Presenter.ClearUndoStack;
end;

function TForm1.AddShape(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop: Double): TTMSFNCBloxBlock;
begin
  Result := AClass.Create as TTMSFNCBloxBlock;
  Result.SetBounds(ALeft, ATop, ShapeWidth, ShapeHeight);
  Result.Text := AText;
  Blox.Blox.Add(Result);
end;

function TForm1.AddWire(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer): TWire;
begin
  Result := TWire.Create;
  Result.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
  Result.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
  Blox.Blox.Add(Result);
end;

{ the rules are not saved with a diagram: an element gets them when it is inserted, by the user, a paste or an undo }
procedure TForm1.BloxElementInsert(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  SetRules(Element);
end;

{ the battery only gives, the lamp only takes }
function TForm1.PointRule(AElement: TTMSFNCBloxElement; APoint: Integer): TTMSFNCBloxLinkConstraint;
begin
  if AElement is TTMSFNCBloxDFDProcessBlock then
    Result := lcSourceOnly
  else if AElement is TTMSFNCBloxFlowDatabaseBlock then
    Result := lcTargetOnly
  else
    Result := SwitchRules[APoint];
end;

procedure TForm1.SetRules(AElement: TTMSFNCBloxElement);
var
  I: Integer;
begin
  if AElement is TTMSFNCBloxLine then
    TTMSFNCBloxLine(AElement).RequiresConnections := IsOn(EndsCheck)
  else
    for I := lpTop to lpRight do
      if IsOn(OutputCheck) then
        AElement.LinkPoints[I].LinkConstraint := PointRule(AElement, I)
      else
        AElement.LinkPoints[I].LinkConstraint := lcAll;
end;

procedure TForm1.RuleChange(Sender: TObject);
var
  I: Integer;
begin
  TWire.NeedsBothEnds := IsOn(EndsCheck);
  for I := 0 to Blox.Blox.ElementCount - 1 do
    SetRules(Blox.Blox.Elements[I]);
  Blox.Presenter.Redraw;
  RuleNote.Visible := IsOn(OutputCheck);
  ShowSettings;
  ShowLastAction(sTryRules);
end;

{ a filled mark where a line starts, an open one where it ends }
procedure TForm1.BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
var
  t: TTMSFNCResolvedTheme;
  p: TTMSFNCBloxPoint;
  I: Integer;
begin
  t := ThemeOf(Blox);
  if not Assigned(t) or not (Element is TTMSFNCBloxBlock) or not IsOn(OutputCheck) then
    Exit;
  Info.Canvas.Pen.Style := pnSolid;
  Info.Canvas.Pen.Width := 1.5;
  Info.Canvas.Pen.Color := t[ttSuccess];
  Info.Canvas.Brush.BrushMode := bmSolid;
  for I := 0 to Element.LinkPoints.Count - 1 do
  begin
    if Element.LinkPoints[I].LinkConstraint = lcSourceOnly then
      Info.Canvas.Brush.Color := t[ttSuccess]
    else
      Info.Canvas.Brush.Color := t[ttSurface];
    p := Element.LinkPoints[I].BloxPoint;
    Info.Canvas.Ellipse(p.X - MarkRadius, p.Y - MarkRadius, p.X + MarkRadius, p.Y + MarkRadius);
  end;
end;

function TForm1.SelectedLine: TTMSFNCBloxLine;
begin
  Result := nil;
  if (Blox.Presenter.SelectedCount = 1) and (Blox.Presenter.Selecteds[0] is TTMSFNCBloxLine) then
    Result := TTMSFNCBloxLine(Blox.Presenter.Selecteds[0]);
end;

{ the selected line in the settings }
procedure TForm1.BloxSelectionChange(Sender: TObject);
var
  line: TTMSFNCBloxLine;
  I: Integer;
begin
  line := SelectedLine;
  RouteCombo.Enabled := Assigned(line);
  ArrowCombo.Enabled := Assigned(line);
  StartEdit.Enabled := Assigned(line);
  EndEdit.Enabled := Assigned(line);
  if not Assigned(line) then
  begin
    SetLabelText(LineCaption, sSelectLine);
    Exit;
  end;
  SetLabelText(LineCaption, sSelectedLine);
  FShowing := True;
  try
    if line.Routing = lrOrthogonal then
      RouteCombo.ItemIndex := RouteAround
    else
      for I := RouteAround + 1 to High(Styles) do
        if line.LineStyle = Styles[I] then
          RouteCombo.ItemIndex := I;
    for I := Low(Arrows) to High(Arrows) do
      if line.TargetArrow.Shape = Arrows[I] then
        ArrowCombo.ItemIndex := I;
    StartEdit.Text := line.StartLabel;
    EndEdit.Text := line.EndLabel;
  finally
    FShowing := False;
  end;
  ShowSettings;
  if Assigned(line.SourceLinkPoint.AnchorLink) and Assigned(line.TargetLinkPoint.AnchorLink) then
    ShowLastAction(Format(sLine, [(line.SourceLinkPoint.AnchorLink.Element as TTMSFNCBloxElement).Text,
      (line.TargetLinkPoint.AnchorLink.Element as TTMSFNCBloxElement).Text]))
  else
    ShowLastAction(sOpenLine);
end;

procedure TForm1.LineChange(Sender: TObject);
var
  line: TTMSFNCBloxLine;
begin
  line := SelectedLine;
  if FShowing or not Assigned(line) then
    Exit;
  { a line that is routed around the shapes does not take a style }
  if RouteCombo.ItemIndex = RouteAround then
    line.Routing := lrOrthogonal
  else
  begin
    line.Routing := lrNone;
    line.LineStyle := Styles[RouteCombo.ItemIndex];
  end;
  line.TargetArrow.Shape := Arrows[ArrowCombo.ItemIndex];
  line.StartLabel := StartEdit.Text;
  line.EndLabel := EndEdit.Text;
  Blox.Presenter.PushUndoStack(sWire);
  ShowSettings;
  ShowLastAction(sLineChanged);
end;

procedure TForm1.ShowSettings;
begin
  ShowCode(Format(CodeLines, [RouteCodes[RouteCombo.ItemIndex], QuotedStr(StartEdit.Text),
    BoolToStr(IsOn(EndsCheck), True), ConstraintNames[IsOn(OutputCheck)]]));
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := FindComponent(StringReplace(TComponent(Sender).Name, 'Label', 'Check', [])) as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsOn(check);
  {$IFDEF WEBLIB}
  { on WEB a change in code gives no event }
  RuleChange(check);
  {$ENDIF}
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([LineCaption, RulesCaption, OutputLabel, EndsLabel]);
  ColorTexts([RouteLabel, ArrowLabel, StartLabel, EndLabel, RuleNote], True);
end;

end.
