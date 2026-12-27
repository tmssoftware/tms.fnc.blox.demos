unit UDemo;

{ TMS FNC Blox - Editor in Your App

  Feature: the diagram editor, TTMSFNCBloxEditor, as a part of your own application. Its Pages property says which
  pages the properties pane has and its Options property which parts and commands the window has; Execute opens it on
  the diagram of BloxControl. The window works on a copy: OK writes the diagram back, Cancel leaves it as it was.
  On WEB Execute returns at once and calls a method when the window closes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxEditor,
  FMX.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor, WEBLib.TMSFNCBloxTemplates,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ChoiceCaption: TDemoLabel;
    ChoiceCombo: TDemoComboBox;
    PagesCaption: TDemoLabel;
    PagesRow1: TDemoBox;
    ShapePageBox: TDemoBox;
    ShapePageCheck: TCheckBox;
    ShapePageLabel: TDemoLabel;
    TextPageBox: TDemoBox;
    TextPageCheck: TCheckBox;
    TextPageLabel: TDemoLabel;
    PagesRow2: TDemoBox;
    LinePageBox: TDemoBox;
    LinePageCheck: TCheckBox;
    LinePageLabel: TDemoLabel;
    LayersPageBox: TDemoBox;
    LayersPageCheck: TCheckBox;
    LayersPageLabel: TDemoLabel;
    PartsCaption: TDemoLabel;
    RunPartRow: TDemoBox;
    RunPartCheck: TCheckBox;
    RunPartLabel: TDemoLabel;
    EditButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ChoiceComboChange(Sender: TObject);
    procedure CheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
  private
    FUpdating: Boolean;
    procedure SetChecks;
    procedure ShowChoice;
    procedure EditorClosed(AValue: TModalResult);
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
  { the items of ChoiceCombo }
  ChoicePages: array[0..2] of TTMSFNCBloxEditorPages = ([bepShape, bepText], [bepShape, bepText, bepLine, bepLayers],
    TMSFNCBloxEditorAllPages);
  ChoiceOptions: array[0..2] of TTMSFNCBloxEditorOptions = ([beoLibrary, beoUndo],
    TMSFNCBloxEditorAllOptions - [beoRun, beoData], TMSFNCBloxEditorAllOptions);
  ChoiceOptionsCode: array[0..2] of string = ('[beoLibrary, beoUndo]',
    'TMSFNCBloxEditorAllOptions - [beoRun, beoData]', 'TMSFNCBloxEditorAllOptions');
  OwnChoice = -1;
  { the simple choice with Run and Data }
  RunOptionsCode = '[beoLibrary, beoUndo, beoRun, beoData]';
  AllPagesCode = 'TMSFNCBloxEditorAllPages';
  PageNames: array[TTMSFNCBloxEditorPage] of string = ('bepShape', 'bepText', 'bepLine', 'bepArrange', 'bepLayers',
    'bepPage', 'bepMembers');
  FitMargin = 24;

resourcestring
  sCode = 'BloxEditor.Pages := %s;' + sLineBreak + 'BloxEditor.Options := %s;' + sLineBreak + 'BloxEditor.Execute;';
  sOK = 'Closed with OK: the diagram has the changes';
  sCancel = 'Closed with Cancel: the diagram is as it was';
  sChosen = 'Now edit the diagram';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetOn(ACheck: TCheckBox; AOn: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AOn;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, dtFlowchart);
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ChoiceComboChange(nil);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ChoiceCaption, PagesCaption, PartsCaption, ShapePageLabel, TextPageLabel, LinePageLabel, LayersPageLabel,
    RunPartLabel]);
end;

procedure TForm1.ChoiceComboChange(Sender: TObject);
begin
  if FUpdating or (ChoiceCombo.ItemIndex = OwnChoice) then
    Exit;
  BloxEditor.Pages := ChoicePages[ChoiceCombo.ItemIndex];
  BloxEditor.Options := ChoiceOptions[ChoiceCombo.ItemIndex];
  SetChecks;
  ShowChoice;
end;

procedure TForm1.SetChecks;
begin
  FUpdating := True;
  try
    SetOn(ShapePageCheck, bepShape in BloxEditor.Pages);
    SetOn(TextPageCheck, bepText in BloxEditor.Pages);
    SetOn(LinePageCheck, bepLine in BloxEditor.Pages);
    SetOn(LayersPageCheck, bepLayers in BloxEditor.Pages);
    SetOn(RunPartCheck, beoRun in BloxEditor.Options);
  finally
    FUpdating := False;
  end;
end;

procedure TForm1.CheckChange(Sender: TObject);
var
  pages: TTMSFNCBloxEditorPages;
  I, choice: Integer;
begin
  if FUpdating then
    Exit;
  { the pages without a check box stay as the ready choice has them }
  pages := BloxEditor.Pages - [bepShape, bepText, bepLine, bepLayers];
  if IsOn(ShapePageCheck) then
    Include(pages, bepShape);
  if IsOn(TextPageCheck) then
    Include(pages, bepText);
  if IsOn(LinePageCheck) then
    Include(pages, bepLine);
  if IsOn(LayersPageCheck) then
    Include(pages, bepLayers);
  BloxEditor.Pages := pages;
  if IsOn(RunPartCheck) then
    BloxEditor.Options := BloxEditor.Options + [beoRun, beoData]
  else
    BloxEditor.Options := BloxEditor.Options - [beoRun, beoData];

  choice := OwnChoice;
  for I := Low(ChoicePages) to High(ChoicePages) do
    if (BloxEditor.Pages = ChoicePages[I]) and (BloxEditor.Options = ChoiceOptions[I]) then
      choice := I;
  FUpdating := True;
  try
    ChoiceCombo.ItemIndex := choice;
  finally
    FUpdating := False;
  end;
  ShowChoice;
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := FindComponent(StringReplace(TComponent(Sender).Name, 'Label', 'Check', [])) as TCheckBox;
  SetOn(check, not IsOn(check));
  CheckChange(check);
end;

{ the code of the Pages and Options of the editor }
procedure TForm1.ShowChoice;
var
  pages, options: string;
  p: TTMSFNCBloxEditorPage;
  I: Integer;
begin
  pages := '';
  for p := Low(TTMSFNCBloxEditorPage) to High(TTMSFNCBloxEditorPage) do
    if p in BloxEditor.Pages then
    begin
      if pages <> '' then
        pages := pages + ', ';
      pages := pages + PageNames[p];
    end;
  pages := '[' + pages + ']';
  if BloxEditor.Pages = TMSFNCBloxEditorAllPages then
    pages := AllPagesCode;
  options := RunOptionsCode;
  for I := Low(ChoiceOptions) to High(ChoiceOptions) do
    if BloxEditor.Options = ChoiceOptions[I] then
      options := ChoiceOptionsCode[I];
  ShowCode(Format(sCode, [pages, options]));
  ShowLastAction(sChosen);
end;

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  BloxEditor.Execute(@EditorClosed);
  {$ELSE}
  EditorClosed(BloxEditor.Execute);
  {$ENDIF}
end;

procedure TForm1.EditorClosed(AValue: TModalResult);
begin
  if AValue = mrOk then
    ShowLastAction(sOK)
  else
    ShowLastAction(sCancel);
end;

end.
