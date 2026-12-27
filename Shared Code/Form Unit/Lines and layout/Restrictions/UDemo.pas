unit UDemo;

{ TMS FNC Blox - Restrictions

  The Restrictions of a shape say what a user may not do with it; code still moves, sizes and deletes it. They are
  saved with the diagram. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ShapeCaption: TDemoLabel;
    RulesBox: TDemoBox;
    MoveRow: TDemoBox;
    MoveCheck: TCheckBox;
    MoveLabel: TDemoLabel;
    SizeRow: TDemoBox;
    SizeCheck: TCheckBox;
    SizeLabel: TDemoLabel;
    RatioRow: TDemoBox;
    RatioCheck: TCheckBox;
    RatioLabel: TDemoLabel;
    TextRow: TDemoBox;
    TextCheck: TCheckBox;
    TextLabel: TDemoLabel;
    DeleteRow: TDemoBox;
    DeleteCheck: TCheckBox;
    DeleteLabel: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
    procedure BloxModified(Sender: TObject);
    procedure CheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    { the check boxes are being filled: their events change nothing }
    FShowing: Boolean;
    procedure AddShape(AClass: TTMSFNCBloxElementClass; const AName: string; ARestrictions: TTMSFNCBloxRestrictions;
      AColumn, ARow: Integer);
    function SelectedShape: TTMSFNCBloxElement;
    procedure ShowShape;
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
  { the Tag of a check box }
  Rules: array[0..4] of TTMSFNCBloxRestriction = (crNoMove, crNoResize, crKeepRatio, crNoEdit, crNoDelete);
  RuleNames: array[0..4] of string = ('crNoMove', 'crNoResize', 'crKeepRatio', 'crNoEdit', 'crNoDelete');
  RuleTexts: array[0..4] of string = ('cannot be moved', 'cannot be resized', 'keeps its proportions',
    'cannot be edited', 'cannot be deleted');
  { the places of the shapes }
  ShapeLeft = 82;
  ShapeTop = 120;
  ShapeWidth = 160;
  ShapeHeight = 76;
  ColumnStep = 240;
  RowStep = 164;
  CodeLines = 'Shape := Blox.Presenter.Selecteds[0];' + sLineBreak + 'Shape.Restrictions := [%s];';

resourcestring
  sSelectShape = 'Select a shape';
  sSelected = '%s selected';
  sChanged = '%s: %s';
  sFree = 'everything allowed';
  sSeveral = '%d restrictions';
  sUndoName = 'restrictions';

{ the text of a shape: its name, and a line with what a user may not do }
function ShapeName(AShape: TTMSFNCBloxElement): string;
var
  lines: TStringList;
begin
  Result := '';
  lines := TStringList.Create;
  try
    lines.Text := AShape.Text;
    if lines.Count > 0 then
      Result := lines[0];
  finally
    lines.Free;
  end;
end;

function RestrictionText(ARestrictions: TTMSFNCBloxRestrictions): string;
var
  I, n: Integer;
begin
  Result := sFree;
  n := 0;
  for I := Low(Rules) to High(Rules) do
    if Rules[I] in ARestrictions then
    begin
      Inc(n);
      Result := RuleTexts[I];
    end;
  if n > 1 then
    Result := Format(sSeveral, [n]);
end;

function RestrictionCode(ARestrictions: TTMSFNCBloxRestrictions): string;
var
  I: Integer;
begin
  Result := '';
  for I := Low(Rules) to High(Rules) do
    if Rules[I] in ARestrictions then
    begin
      if Result <> '' then
        Result := Result + ', ';
      Result := Result + RuleNames[I];
    end;
end;

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetOn(ACheck: TCheckBox; AOn: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AOn;
end;

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  ALabel.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := AText;
end;

procedure SetRestrictions(AShape: TTMSFNCBloxElement; const AName: string; ARestrictions: TTMSFNCBloxRestrictions);
begin
  AShape.Restrictions := ARestrictions;
  { a shape with crNoEdit does not take a new Text: its text cell does }
  AShape.DefaultTextCell.Text := AName + sLineBreak + RestrictionText(ARestrictions);
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddShape(TTMSFNCBloxFlowTerminalBlock, 'Free', [], 0, 0);
  AddShape(TTMSFNCBloxDFDInterfaceBlock, 'Wall', [crNoMove], 1, 0);
  AddShape(TTMSFNCBloxDFDProcessBlock, 'Fixed size', [crNoResize], 2, 0);
  AddShape(TTMSFNCBloxFlowActionBlock, 'Fixed text', [crNoEdit], 0, 1);
  AddShape(TTMSFNCBloxFlowDatabaseBlock, 'Protected', [crNoDelete], 1, 1);
  AddShape(TTMSFNCBloxFlowDocumentBlock, 'Picture', [crKeepRatio], 2, 1);
  Blox.Presenter.AddSelected(Blox.Blox.Blocks[2]);
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.AddShape(AClass: TTMSFNCBloxElementClass; const AName: string; ARestrictions: TTMSFNCBloxRestrictions;
  AColumn, ARow: Integer);
var
  shape: TTMSFNCBloxBlock;
begin
  shape := AClass.Create as TTMSFNCBloxBlock;
  shape.SetBounds(ShapeLeft + AColumn * ColumnStep, ShapeTop + ARow * RowStep, ShapeWidth, ShapeHeight);
  SetRestrictions(shape, AName, ARestrictions);
  Blox.Blox.Add(shape);
end;

function TForm1.SelectedShape: TTMSFNCBloxElement;
begin
  Result := nil;
  if Blox.Presenter.SelectedCount = 1 then
    Result := Blox.Presenter.Selecteds[0];
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
var
  shape: TTMSFNCBloxElement;
begin
  ShowShape;
  shape := SelectedShape;
  if Assigned(shape) then
    ShowLastAction(Format(sSelected, [ShapeName(shape)]));
end;

procedure TForm1.BloxModified(Sender: TObject);
begin
  ShowShape;
end;

{ the restrictions of the selected shape in the check boxes and in the code }
procedure TForm1.ShowShape;
var
  shape: TTMSFNCBloxElement;
begin
  shape := SelectedShape;
  RulesBox.Visible := Assigned(shape);
  if not Assigned(shape) then
  begin
    SetLabelText(ShapeCaption, sSelectShape);
    Exit;
  end;
  SetLabelText(ShapeCaption, ShapeName(shape));
  FShowing := True;
  try
    SetOn(MoveCheck, crNoMove in shape.Restrictions);
    SetOn(SizeCheck, crNoResize in shape.Restrictions);
    SetOn(RatioCheck, crKeepRatio in shape.Restrictions);
    SetOn(TextCheck, crNoEdit in shape.Restrictions);
    SetOn(DeleteCheck, crNoDelete in shape.Restrictions);
  finally
    FShowing := False;
  end;
  ShowCode(Format(CodeLines, [RestrictionCode(shape.Restrictions)]));
end;

procedure TForm1.CheckChange(Sender: TObject);
var
  shape: TTMSFNCBloxElement;
  rule: TTMSFNCBloxRestriction;
  name: string;
begin
  shape := SelectedShape;
  if FShowing or not Assigned(shape) then
    Exit;
  rule := Rules[TCheckBox(Sender).Tag];
  name := ShapeName(shape);
  if IsOn(TCheckBox(Sender)) then
    SetRestrictions(shape, name, shape.Restrictions + [rule])
  else
    SetRestrictions(shape, name, shape.Restrictions - [rule]);
  Blox.Presenter.PushUndoStack(sUndoName);
  ShowShape;
  ShowLastAction(Format(sChanged, [name, RestrictionText(shape.Restrictions)]));
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := FindComponent(StringReplace(TComponent(Sender).Name, 'Label', 'Check', [])) as TCheckBox;
  SetOn(check, not IsOn(check));
  {$IFDEF WEBLIB}
  { on WEB a change in code gives no event }
  CheckChange(check);
  {$ENDIF}
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ShapeCaption, MoveLabel, SizeLabel, RatioLabel, TextLabel, DeleteLabel]);
end;

end.
