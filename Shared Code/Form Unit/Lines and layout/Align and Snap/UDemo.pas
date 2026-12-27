unit UDemo;

{ TMS FNC Blox - Align and Snap

  Blox.Arrange lines up and spreads the selected shapes, each command as one undo step. While a user drags a shape,
  Interaction.ShowGuides shows where it lines up with the others and SnapGrid takes it from point to point. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxArrange, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxShapesFlowChart,
  VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxArrange,
  FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxArrange, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SelectionCaption: TDemoLabel;
    AlignRow: TDemoBox;
    LeftButton: TDemoButton;
    CenterButton: TDemoButton;
    RightButton: TDemoButton;
    SpreadButton: TDemoButton;
    DragCaption: TDemoLabel;
    GuidesRow: TDemoBox;
    GuidesCheck: TCheckBox;
    GuidesLabel: TDemoLabel;
    GridRow: TDemoBox;
    GridCheck: TCheckBox;
    GridLabel: TDemoLabel;
    RulersRow: TDemoBox;
    RulersCheck: TCheckBox;
    RulersLabel: TDemoLabel;
    SizeLabel: TDemoLabel;
    SizeCombo: TDemoComboBox;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure AlignButtonClick(Sender: TObject);
    procedure SpreadButtonClick(Sender: TObject);
    procedure SnapChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    { the align button used last, for the code }
    FAlign: Integer;
    procedure AddShape(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop, AWidth: Integer;
      ASelect: Boolean);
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
  { the Tag of an align button }
  Aligns: array[0..2] of TTMSFNCBloxArrangeAlign = (aaLeft, aaCenter, aaRight);
  AlignNames: array[0..2] of string = ('aaLeft', 'aaCenter', 'aaRight');
  ShapeHeight = 60;
  CodeLines = 'Blox.Arrange.AlignSelection(%s);' + sLineBreak + 'Blox.Arrange.DistributeSelection(adVertical);' +
    sLineBreak + 'Blox.Interaction.ShowGuides := %s;' + sLineBreak + 'Blox.SnapGrid.Active := %s;';

resourcestring
  sAligned = 'Aligned %d shapes';
  sSpread = 'Spread %d shapes evenly';
  sSelectTwo = 'Select two or more shapes first';
  sSelectThree = 'Select three or more shapes first';
  sStart = 'Three shapes are selected: line them up';
  sDrag = 'Drag a shape to try it';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  Blox.Presenter.BeginUpdateSel;
  AddShape(TTMSFNCBloxDFDProcessBlock, 'One', 140, 60, 160, True);
  AddShape(TTMSFNCBloxDFDProcessBlock, 'Two', 80, 160, 220, True);
  AddShape(TTMSFNCBloxDFDProcessBlock, 'Three', 200, 340, 120, True);
  AddShape(TTMSFNCBloxFlowDatabaseBlock, 'Four', 520, 200, 160, False);
  Blox.Presenter.EndUpdateSel;
  Blox.Presenter.ClearUndoStack;
  ShowLastAction(sStart);
end;

procedure TForm1.AddShape(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop, AWidth: Integer;
  ASelect: Boolean);
var
  shape: TTMSFNCBloxBlock;
begin
  shape := AClass.Create as TTMSFNCBloxBlock;
  shape.SetBounds(ALeft, ATop, AWidth, ShapeHeight);
  shape.Text := AText;
  Blox.Blox.Add(shape);
  if ASelect then
    Blox.Presenter.AddSelected(shape);
end;

{ the shape selected first stays where it is, the others follow it }
procedure TForm1.AlignButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount < 2 then
  begin
    ShowLastAction(sSelectTwo);
    Exit;
  end;
  FAlign := TDemoButton(Sender).Tag;
  Blox.Arrange.AlignSelection(Aligns[FAlign]);
  ShowSettings;
  ShowLastAction(Format(sAligned, [Blox.Presenter.SelectedCount]));
end;

{ the top and the bottom shape stay, the gaps between them become equal }
procedure TForm1.SpreadButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount < 3 then
  begin
    ShowLastAction(sSelectThree);
    Exit;
  end;
  Blox.Arrange.DistributeSelection(adVertical);
  ShowLastAction(Format(sSpread, [Blox.Presenter.SelectedCount]));
end;

procedure TForm1.SnapChange(Sender: TObject);
begin
  Blox.Interaction.ShowGuides := IsOn(GuidesCheck);
  Blox.SnapGrid.Active := IsOn(GridCheck);
  Blox.SnapGrid.Visible := IsOn(GridCheck);
  Blox.SnapGrid.SizeX := StrToInt(SizeCombo.Items[SizeCombo.ItemIndex]);
  Blox.SnapGrid.SizeY := Blox.SnapGrid.SizeX;
  Blox.TopRuler.Visible := IsOn(RulersCheck);
  Blox.LeftRuler.Visible := IsOn(RulersCheck);
  ShowSettings;
  ShowLastAction(sDrag);
end;

procedure TForm1.ShowSettings;
begin
  ShowCode(Format(CodeLines, [AlignNames[FAlign], BoolToStr(Blox.Interaction.ShowGuides, True),
    BoolToStr(Blox.SnapGrid.Active, True)]));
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
  SnapChange(check);
  {$ENDIF}
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([SelectionCaption, DragCaption, GuidesLabel, GridLabel, RulersLabel]);
  ColorTexts([SizeLabel], True);
end;

end.
