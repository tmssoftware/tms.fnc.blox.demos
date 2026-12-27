unit UDemo;

{ TMS FNC Blox - Themes and Look

  The same flowchart in two diagram controls, one in the Classic and one in the Modern look. Both take the colors of
  the theme in effect; a shape with a fill color of its own keeps it. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LookCaption: TDemoLabel;
    LookCombo: TDemoComboBox;
    ColorsCaption: TDemoLabel;
    OwnColorRow: TDemoBox;
    OwnColorCheck: TCheckBox;
    OwnColorLabel: TDemoLabel;
    ClassicBox: TDemoBox;
    ClassicCaption: TDemoLabel;
    ClassicBlox: TTMSFNCBloxControl;
    ModernBox: TDemoBox;
    ModernCaption: TDemoLabel;
    ModernBlox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure LookComboChange(Sender: TObject);
    procedure OwnColorChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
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

uses
  {$IFDEF FMX}FMX.TMSFNCBloxTemplates{$ENDIF}
  {$IFDEF VCL}VCL.TMSFNCBloxTemplates{$ENDIF}
  {$IFDEF WEBLIB}WEBLib.TMSFNCBloxTemplates{$ENDIF};

const
  { the items of LookCombo }
  LookBoth = 0;
  LookClassic = 1;
  LookModern = 2;
  LookNames: array[LookBoth..LookModern] of string = ('lkModern', 'lkClassic', 'lkModern');
  { the shapes of the flowchart template: the decision, and the one selected at the start }
  OwnColorShape = 2;
  SelectedShape = 4;
  ColumnGap = 12;
  CodeLines = 'ThemeManager.Theme := ''%s'';' + sLineBreak + 'Blox.Look := %s;' + sLineBreak + 'Shape.FillColor := %s';
  OwnColorCode = 'gcGold; // stays under every theme' + sLineBreak + 'Shape.TextColor := gcMidnightblue;';
  ThemeColorCode = 'gcWhite; // the defaults of a shape follow the theme' + sLineBreak + 'Shape.TextColor := gcBlack;';

resourcestring
  sTheme = 'Theme %s';
  sLook = 'Look: %s';
  sOwnColor = 'The decision has a color of its own';
  sThemeColor = 'The decision has the theme colors';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetOn(ACheck: TCheckBox; AOn: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AOn;
end;

procedure ColorShape(AShape: TTMSFNCBloxBlock; AFill, AText: TTMSFNCGraphicsColor);
begin
  AShape.FillColor := AFill;
  AShape.TextColor := AText;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  { a theme gives a diagram the Modern look; a look set in code stays }
  ClassicBlox.Look := lkClassic;
  TTMSFNCBloxDiagramTemplates.Build(ClassicBlox.Blox, dtFlowchart);
  TTMSFNCBloxDiagramTemplates.Build(ModernBlox.Blox, dtFlowchart);
  ClassicBlox.Presenter.AddSelected(ClassicBlox.Blox.Blocks[SelectedShape]);
  ModernBlox.Presenter.AddSelected(ModernBlox.Blox.Blocks[SelectedShape]);
  OwnColorChange(OwnColorCheck);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([LookCaption, ColorsCaption, OwnColorLabel, ClassicCaption, ModernCaption]);
  ShowSettings;
  ShowLastAction(Format(sTheme, [TTMSFNCTheme.Current]));
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  if LookCombo.ItemIndex = LookClassic then
    ClassicBox.Width := DemoContent.Width
  else
    ClassicBox.Width := Round((DemoContent.Width - ColumnGap) / 2);
end;

procedure TForm1.LookComboChange(Sender: TObject);
begin
  ClassicBox.Visible := LookCombo.ItemIndex <> LookModern;
  ModernBox.Visible := LookCombo.ItemIndex <> LookClassic;
  FormResize(Sender);
  ShowSettings;
  ShowLastAction(Format(sLook, [LookCombo.Items[LookCombo.ItemIndex]]));
end;

{ a color that is the default of the shape follows the theme, any other color stays }
procedure TForm1.OwnColorChange(Sender: TObject);
var
  fill, text: TTMSFNCGraphicsColor;
begin
  if IsOn(OwnColorCheck) then
  begin
    fill := gcGold;
    text := gcMidnightblue;
    ShowLastAction(sOwnColor);
  end
  else
  begin
    fill := gcWhite;
    text := gcBlack;
    ShowLastAction(sThemeColor);
  end;
  ColorShape(ClassicBlox.Blox.Blocks[OwnColorShape], fill, text);
  ColorShape(ModernBlox.Blox.Blocks[OwnColorShape], fill, text);
  ShowSettings;
end;

{ the text beside the check box switches it too }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  SetOn(OwnColorCheck, not IsOn(OwnColorCheck));
  OwnColorChange(OwnColorCheck);
end;

{ the settings as lines of code }
procedure TForm1.ShowSettings;
var
  color: string;
begin
  if IsOn(OwnColorCheck) then
    color := OwnColorCode
  else
    color := ThemeColorCode;
  ShowCode(Format(CodeLines, [TTMSFNCTheme.Current, LookNames[LookCombo.ItemIndex], color]));
end;

end.
