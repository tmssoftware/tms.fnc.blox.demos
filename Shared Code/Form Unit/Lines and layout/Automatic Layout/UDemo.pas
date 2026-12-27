unit UDemo;

{ TMS FNC Blox - Automatic Layout

  Blox.Layout holds the kind, the direction and the spacing; Blox.ApplyLayout places the shapes by the lines between
  them, as one undo step, and leads the lines around the shapes when RouteAfterLayout is on. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxLayout, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine,
  VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxLayout,
  FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxShapesFlowChart,
  FMX.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxLayout, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    KindLabel: TDemoLabel;
    KindCombo: TDemoComboBox;
    DirectionLabel: TDemoLabel;
    DirectionCombo: TDemoComboBox;
    SpacingLabels: TDemoBox;
    LevelLabel: TDemoLabel;
    ShapeLabel: TDemoLabel;
    SpacingRow: TDemoBox;
    LevelCombo: TDemoComboBox;
    ShapeCombo: TDemoComboBox;
    RouteRow: TDemoBox;
    RouteCheck: TCheckBox;
    RouteLabel: TDemoLabel;
    LayoutButtons: TDemoBox;
    MixButton: TDemoButton;
    LayoutButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure MixButtonClick(Sender: TObject);
    procedure LayoutButtonClick(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    function AddShape(AClass: TTMSFNCBloxElementClass; const AText: string; AParent: TTMSFNCBloxBlock): TTMSFNCBloxBlock;
    procedure BuildBicycle;
    procedure SetLineStyle(AStyle: TTMSFNCBloxLineStyle);
    procedure LayOutDiagram;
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
  { the items of KindCombo and DirectionCombo }
  Kinds: array[0..2] of TTMSFNCBloxLayoutKind = (blkTree, blkLayered, blkOrgChart);
  KindNames: array[0..2] of string = ('blkTree', 'blkLayered', 'blkOrgChart');
  Directions: array[0..3] of TTMSFNCBloxLayoutDirection = (ldDown, ldRight, ldUp, ldLeft);
  DirectionNames: array[0..3] of string = ('ldDown', 'ldRight', 'ldUp', 'ldLeft');
  ShapeWidth = 110;
  ShapeHeight = 44;
  FitMargin = 24;
  CodeLines = 'Blox.Layout.Kind := %s;' + sLineBreak + 'Blox.Layout.Direction := %s;' + sLineBreak +
    'Blox.Layout.RouteAfterLayout := %s;' + sLineBreak + 'Blox.ApplyLayout;';

resourcestring
  sLaidOut = 'Laid out %d shapes';
  sMixed = 'Mixed up: now lay it out';
  sMix = 'mix up';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildBicycle;
  SettingChange(nil);
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

{ a shape and the line from its parent; the layout gives both their place }
function TForm1.AddShape(AClass: TTMSFNCBloxElementClass; const AText: string;
  AParent: TTMSFNCBloxBlock): TTMSFNCBloxBlock;
var
  line: TTMSFNCBloxLine;
begin
  Result := AClass.Create as TTMSFNCBloxBlock;
  Result.SetBounds(0, 0, ShapeWidth, ShapeHeight);
  Result.Text := AText;
  Blox.Blox.Add(Result);
  if not Assigned(AParent) then
    Exit;
  line := TTMSFNCBloxDFDDataFlowLine.Create;
  line.SourceLinkPoint.AnchorLink := AParent.LinkPoints[0];
  line.TargetLinkPoint.AnchorLink := Result.LinkPoints[0];
  Blox.Blox.Add(line);
end;

procedure TForm1.BuildBicycle;
var
  bicycle, frame, wheels: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    bicycle := AddShape(TTMSFNCBloxFlowTerminalBlock, 'Bicycle', nil);
    frame := AddShape(TTMSFNCBloxFlowActionBlock, 'Frame', bicycle);
    AddShape(TTMSFNCBloxFlowActionBlock, 'Drive', bicycle);
    wheels := AddShape(TTMSFNCBloxFlowActionBlock, 'Wheels', bicycle);
    AddShape(TTMSFNCBloxFlowActionBlock, 'Fork', frame);
    AddShape(TTMSFNCBloxFlowActionBlock, 'Saddle', frame);
    AddShape(TTMSFNCBloxFlowActionBlock, 'Front', wheels);
    AddShape(TTMSFNCBloxFlowActionBlock, 'Rear', wheels);
  finally
    Blox.EndUpdate;
  end;
end;

{ a changed setting lays out the diagram at once }
procedure TForm1.SettingChange(Sender: TObject);
begin
  Blox.Layout.Kind := Kinds[KindCombo.ItemIndex];
  Blox.Layout.Direction := Directions[DirectionCombo.ItemIndex];
  Blox.Layout.LayerSpacing := StrToInt(LevelCombo.Items[LevelCombo.ItemIndex]);
  Blox.Layout.ShapeSpacing := StrToInt(ShapeCombo.Items[ShapeCombo.ItemIndex]);
  Blox.Layout.RouteAfterLayout := IsOn(RouteCheck);
  if IsOn(RouteCheck) then
    SetLineStyle(lsSideLine)
  else
    SetLineStyle(lsLine);
  ShowCode(Format(CodeLines, [KindNames[KindCombo.ItemIndex], DirectionNames[DirectionCombo.ItemIndex],
    BoolToStr(Blox.Layout.RouteAfterLayout, True)]));
  LayOutDiagram;
end;

{ a line that was routed stays routed until its Routing is set back }
procedure TForm1.SetLineStyle(AStyle: TTMSFNCBloxLineStyle);
var
  I: Integer;
  line: TTMSFNCBloxLine;
begin
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxLine then
    begin
      line := Blox.Blox.Elements[I] as TTMSFNCBloxLine;
      line.Routing := lrNone;
      line.LineStyle := AStyle;
    end;
end;

procedure TForm1.LayOutDiagram;
begin
  Blox.ApplyLayout;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(Format(sLaidOut, [Blox.Blox.BlockCount]));
end;

procedure TForm1.LayoutButtonClick(Sender: TObject);
begin
  LayOutDiagram;
end;

{ the shapes swap places at random }
procedure TForm1.MixButtonClick(Sender: TObject);
var
  I: Integer;
  a, b: TTMSFNCBloxBlock;
  x, y: Double;
begin
  Blox.BeginUpdate;
  try
    for I := Blox.Blox.BlockCount - 1 downto 1 do
    begin
      a := Blox.Blox.Blocks[I];
      b := Blox.Blox.Blocks[Random(I)];
      x := a.Left;
      y := a.Top;
      a.Left := b.Left;
      a.Top := b.Top;
      b.Left := x;
      b.Top := y;
    end;
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.PushUndoStack(sMix);
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(sMixed);
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  RouteCheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsOn(RouteCheck);
  {$IFDEF WEBLIB}
  { on WEB a change in code gives no event }
  SettingChange(RouteCheck);
  {$ENDIF}
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([RouteLabel]);
  ColorTexts([KindLabel, DirectionLabel, LevelLabel, ShapeLabel], True);
end;

end.
