unit UDemo;

{ TMS FNC Blox - Own Shape Library

  Feature: a selection as a shape of your own. Presenter.SaveSelectionAsShape puts it in a set of BloxShapeSets,
  which every TTMSFNCBloxSelector shows as a category. A set saves to a file and loads again (on a web page, to
  text). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxShapeLibrary, VCL.TMSFNCBloxUIUserPresenter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxShapesFlowChart,
  FMX.TMSFNCBloxSelector, FMX.TMSFNCBloxShapeLibrary, FMX.TMSFNCBloxUIUserPresenter,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxShapeLibrary,
  WEBLib.TMSFNCBloxUIUserPresenter, WEBLib.TMSFNCLooks,
  {$ENDIF}
  {$IFNDEF WEBLIB}
  System.IOUtils,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    NameCaption: TDemoLabel;
    NameEdit: TEdit;
    LinksCaption: TDemoLabel;
    LinksCombo: TDemoComboBox;
    TogetherRow: TDemoBox;
    TogetherCheck: TCheckBox;
    TogetherLabel: TDemoLabel;
    AddButton: TDemoButton;
    FileRow: TDemoBox;
    SaveButton: TDemoButton;
    LoadButton: TDemoButton;
    RemoveButton: TDemoButton;
    OnlyRow: TDemoBox;
    OnlyCheck: TCheckBox;
    OnlyLabel: TDemoLabel;
    Shapes: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure OptionChange(Sender: TObject);
    procedure OptionLabelClick(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure RemoveButtonClick(Sender: TObject);
    procedure OnlyChange(Sender: TObject);
    procedure OnlyLabelClick(Sender: TObject);
  private
    { the set as it was saved: its file, or on a web page its text }
    FSaved: string;
    procedure BuildWorkplace;
    function SavedSet: TTMSFNCBloxShapeSet;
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

{$IFNDEF WEBLIB}
const
  SetFileName = 'Blox demo.bloxshapes';
{$ENDIF}

resourcestring
  sDesk = 'Desk';
  sChair = 'Chair';
  sScreen = 'Screen';
  sStart = 'Add the selected desk to the library, then place it';
  sNothing = 'Select something first';
  sNoName = 'A shape needs a name';
  sAdded = '%s is in My shapes';
  sNoSet = 'There are no own shapes yet';
  sSaved = 'My shapes saved';
  sLoaded = 'My shapes loaded';
  sNothingSaved = 'Nothing is saved yet';
  sRemoved = 'My shapes removed';
  sCode = 'BloxShapeSets.SaveShape(''My shapes'', ''%s'', Blox.Presenter.SelectionAsShape);' + sLineBreak +
    'BloxShapeSets.Find(''My shapes'').SaveToFile(FileName);' + sLineBreak + 'BloxShapeSets.AddFromFile(FileName);';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildWorkplace;
  LinksCombo.ItemIndex := 0;
  ShowCode(Format(sCode, [NameEdit.Text]));
  ShowLastAction(sStart);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([NameCaption, LinksCaption, TogetherLabel, OnlyLabel]);
end;

{ a desk with its chair and screen, selected: ready to become one shape }
procedure TForm1.BuildWorkplace;
var
  desk, chair, screen: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    screen := Blox.AddBlock(sScreen, 300, 120, 80, 30);
    desk := Blox.AddBlock(sDesk, 270, 160, 140, 70);
    chair := Blox.AddBlock(sChair, 315, 240, 50, 40, TTMSFNCBloxFlowTerminalBlock);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.AddSelected(screen);
  Blox.Presenter.AddSelected(desk);
  Blox.Presenter.AddSelected(chair);
end;

function TForm1.SavedSet: TTMSFNCBloxShapeSet;
begin
  Result := BloxShapeSets.Find(sTMSFNCBloxShapeSet);
end;

procedure TForm1.OptionChange(Sender: TObject);
begin
  ShowCode(Format(sCode, [NameEdit.Text]));
end;

procedure TForm1.OptionLabelClick(Sender: TObject);
begin
  ToggleCheck(Sender);
end;

procedure TForm1.AddButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount = 0 then
    ShowLastAction(sNothing)
  else if Trim(NameEdit.Text) = '' then
    ShowLastAction(sNoName)
  else
  begin
    Blox.Presenter.SaveSelectionAsShape(NameEdit.Text, '', IsOn(TogetherCheck),
      TTMSFNCBloxShapeLinks(LinksCombo.ItemIndex));
    ShowCode(Format(sCode, [NameEdit.Text]));
    ShowLastAction(Format(sAdded, [NameEdit.Text]));
  end;
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  if SavedSet = nil then
  begin
    ShowLastAction(sNoSet);
    Exit;
  end;
  {$IFDEF WEBLIB}
  FSaved := SavedSet.Text;
  {$ELSE}
  FSaved := TPath.Combine(TPath.GetTempPath, SetFileName);
  SavedSet.SaveToFile(FSaved);
  {$ENDIF}
  ShowLastAction(sSaved);
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
begin
  if FSaved = '' then
  begin
    ShowLastAction(sNothingSaved);
    Exit;
  end;
  {$IFDEF WEBLIB}
  BloxShapeSets.AddFromText(FSaved);
  {$ELSE}
  BloxShapeSets.AddFromFile(FSaved);
  {$ENDIF}
  ShowLastAction(sLoaded);
end;

{ the set leaves the library; its file stays }
procedure TForm1.RemoveButtonClick(Sender: TObject);
var
  shapes: TTMSFNCBloxShapeSet;
begin
  // WEB frees a variable only, not the result of a function
  shapes := SavedSet;
  if shapes = nil then
  begin
    ShowLastAction(sNoSet);
    Exit;
  end;
  shapes.Free;
  ShowLastAction(sRemoved);
end;

{ the selector lists the shapes that match the filter: here the category of the own shapes }
procedure TForm1.OnlyChange(Sender: TObject);
begin
  if IsOn(OnlyCheck) then
    Shapes.Filter := sTMSFNCBloxShapeSet
  else
    Shapes.Filter := '';
end;

{ on WEB a change in code gives no event }
procedure TForm1.OnlyLabelClick(Sender: TObject);
begin
  OnlyChange(ToggleCheck(Sender));
end;

end.
