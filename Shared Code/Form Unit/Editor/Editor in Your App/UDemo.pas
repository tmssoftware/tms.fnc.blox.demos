unit UDemo;

{ TMS FNC Blox - Editor in Your App

  Feature: the diagram editor, TTMSFNCBloxEditor, as a part of your own application. Its Pages property says which
  pages the properties pane has and its Options property which parts and commands the window has; Execute opens it on
  the diagram of BloxControl. The window works on a copy: OK writes the diagram back, Cancel leaves it as it was.
  On FMX and VCL Title is the title of the window, and OnCustomize lets you change the window itself. On WEB Execute
  returns at once and calls a method when the window closes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCLooks, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD, VCL.TMSFNCBloxShapesUML,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Memo, FMX.Memo.Types, FMX.ScrollBox, FMX.Controls.Presentation, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD, FMX.TMSFNCBloxShapesUML,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD, WEBLib.TMSFNCBloxShapesUML,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF FMX}
  TDemoScroll = TVertScrollBox;
  {$ELSE}
  TDemoScroll = TScrollBox;
  {$ENDIF}

  TForm1 = class(TDemoFrameForm)
    SettingsScroll: TDemoScroll;
    ChoiceTitle: TDemoLabel;
    ChoiceCombo: TDemoComboBox;
    PagesTitle: TDemoLabel;
    ShapePageRow: TDemoBox;
    ShapePageCheck: TCheckBox;
    ShapePageLabel: TDemoLabel;
    TextPageRow: TDemoBox;
    TextPageCheck: TCheckBox;
    TextPageLabel: TDemoLabel;
    LinePageRow: TDemoBox;
    LinePageCheck: TCheckBox;
    LinePageLabel: TDemoLabel;
    ArrangePageRow: TDemoBox;
    ArrangePageCheck: TCheckBox;
    ArrangePageLabel: TDemoLabel;
    LayersPageRow: TDemoBox;
    LayersPageCheck: TCheckBox;
    LayersPageLabel: TDemoLabel;
    PaperPageRow: TDemoBox;
    PaperPageCheck: TCheckBox;
    PaperPageLabel: TDemoLabel;
    MembersPageRow: TDemoBox;
    MembersPageCheck: TCheckBox;
    MembersPageLabel: TDemoLabel;
    PartsTitle: TDemoLabel;
    LibraryPartRow: TDemoBox;
    LibraryPartCheck: TCheckBox;
    LibraryPartLabel: TDemoLabel;
    OverviewPartRow: TDemoBox;
    OverviewPartCheck: TCheckBox;
    OverviewPartLabel: TDemoLabel;
    StatusPartRow: TDemoBox;
    StatusPartCheck: TCheckBox;
    StatusPartLabel: TDemoLabel;
    LayoutPartRow: TDemoBox;
    LayoutPartCheck: TCheckBox;
    LayoutPartLabel: TDemoLabel;
    RunPartRow: TDemoBox;
    RunPartCheck: TCheckBox;
    RunPartLabel: TDemoLabel;
    DataPartRow: TDemoBox;
    DataPartCheck: TCheckBox;
    DataPartLabel: TDemoLabel;
    ExportPartRow: TDemoBox;
    ExportPartCheck: TCheckBox;
    ExportPartLabel: TDemoLabel;
    PrintPartRow: TDemoBox;
    PrintPartCheck: TCheckBox;
    PrintPartLabel: TDemoLabel;
    CodeCard: TDemoCard;
    CodeHeader: TDemoBox;
    CopyButton: TDemoButton;
    CodeTitle: TDemoLabel;
    CodeMemo: TMemo;
    DiagramHeader: TDemoBox;
    EditButton: TDemoButton;
    DiagramTitle: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ChoiceComboChange(Sender: TObject);
    procedure CheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure CopyButtonClick(Sender: TObject);
  private
    FUpdating: Boolean;
    procedure BuildDiagram;
    procedure ShowChoice;
    procedure ShowCode;
    procedure EditorClosed(AValue: TModalResult);
    function PageCheck(APage: TTMSFNCBloxEditorPage): TCheckBox;
    function PartCheck(APart: TTMSFNCBloxEditorOption): TCheckBox;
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
  ChoicePages: array[0..2] of TTMSFNCBloxEditorPages = (TMSFNCBloxEditorAllPages, [bepShape, bepText], [bepArrange]);
  ChoiceOptions: array[0..2] of TTMSFNCBloxEditorOptions = (TMSFNCBloxEditorAllOptions,
    [beoLibrary, beoContextMenu, beoUndo, beoClipboard, beoZoom],
    [beoNavigator, beoStatusBar, beoUndo, beoArrange, beoLayout, beoZoom, beoFind]);
  OwnChoice = -1;

  { the parts with a check box; the others follow the ready choice }
  Parts = [beoLibrary, beoNavigator, beoStatusBar, beoLayout, beoRun, beoData, beoExport, beoPrint];

  PageNames: array[TTMSFNCBloxEditorPage] of string = ('bepShape', 'bepText', 'bepLine', 'bepArrange', 'bepLayers',
    'bepPage', 'bepMembers');
  OptionNames: array[TTMSFNCBloxEditorOption] of string = ('beoLibrary', 'beoNavigator', 'beoStatusBar',
    'beoContextMenu', 'beoFiles', 'beoExport', 'beoPrint', 'beoUndo', 'beoClipboard', 'beoArrange', 'beoLayout',
    'beoZoom', 'beoFind', 'beoRun', 'beoData');
  { the names of a line of code }
  NamesPerLine = 6;

  { the link points of a flowchart block }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  FitMargin = 24;

resourcestring
  {$IFNDEF WEBLIB}
  sWindowTitle = 'Lending a book';
  {$ENDIF}
  sOK = 'Closed with OK: the diagram has the changes';
  sCancel = 'Closed with Cancel: the diagram is as it was';
  sChosen = 'Now open the editor';
  sCopied = 'The code is on the clipboard';
  sYes = 'Yes';
  sNo = 'No';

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
  {$IFDEF WEBLIB}
  { the editor of a page has no export and no print }
  ExportPartRow.Visible := False;
  PrintPartRow.Visible := False;
  {$ELSE}
  BloxEditor.Title := sWindowTitle;
  {$ENDIF}
  BuildDiagram;
  ChoiceComboChange(nil);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  inherited;
  ColorTexts([ChoiceTitle, PagesTitle, PartsTitle, ShapePageLabel, TextPageLabel, LinePageLabel, ArrangePageLabel,
    LayersPageLabel, PaperPageLabel, MembersPageLabel, LibraryPartLabel, OverviewPartLabel, StatusPartLabel,
    LayoutPartLabel, RunPartLabel, DataPartLabel, ExportPartLabel, PrintPartLabel, DiagramTitle, CodeTitle]);
  ColorCards([CodeCard]);
  t := ThemeOf(Self);
  if not Assigned(t) then
    Exit;
  {$IFDEF FMX}
  CodeMemo.TextSettings.FontColor := t[ttText];
  {$ELSE}
  SettingsScroll.Color := SettingsPanel.Color;
  CodeMemo.Color := t[ttSurface];
  CodeMemo.Font.Color := t[ttText];
  {$ENDIF}
end;

{ a flow, and a class so that the Members page of the editor has something to show }
procedure TForm1.BuildDiagram;

  function AddStep(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop: Double): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.SetBounds(ALeft, ATop, 150, 50);
    Result.Text := AText;
    Blox.Blox.Add(Result);
  end;

  procedure AddFlow(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer; const AText: string = '');
  var
    l: TTMSFNCBloxLine;
  begin
    l := TTMSFNCBloxDFDDataFlowLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    l.Text := AText;
    Blox.Blox.Add(l);
  end;

var
  ask, shelf, lend, lent, reserve: TTMSFNCBloxBlock;
  loan: TTMSFNCBloxUMLClassBlock;
begin
  Blox.BeginUpdate;
  try
    ask := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Member asks', 0, 0);
    shelf := AddStep(TTMSFNCBloxFlowDecisionBlock, 'On the shelf?', 0, 100);
    lend := AddStep(TTMSFNCBloxFlowActionBlock, 'Lend the book', 0, 200);
    reserve := AddStep(TTMSFNCBloxFlowActionBlock, 'Reserve the book', 230, 100);
    lent := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Done', 230, 200);
    AddFlow(ask, shelf, lpBottom, lpTop);
    AddFlow(shelf, lend, lpBottom, lpTop, sYes);
    AddFlow(shelf, reserve, lpRight, lpLeft, sNo);
    AddFlow(lend, lent, lpRight, lpLeft);
    AddFlow(reserve, lent, lpBottom, lpTop);

    loan := TTMSFNCBloxUMLClassBlock.Create;
    loan.SetBounds(480, 50, 190, 150);
    Blox.Blox.Add(loan);
    loan.UMLClassName := 'Loan';
    loan.Attributes.Add.MemberText := '+ Member: string';
    loan.Attributes.Add.MemberText := '+ Book: string';
    loan.Attributes.Add.MemberText := '+ DueDate: TDate';
    loan.Operations.Add.MemberText := '+ Extend';
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

function TForm1.PageCheck(APage: TTMSFNCBloxEditorPage): TCheckBox;
begin
  case APage of
    bepShape: Result := ShapePageCheck;
    bepText: Result := TextPageCheck;
    bepLine: Result := LinePageCheck;
    bepArrange: Result := ArrangePageCheck;
    bepLayers: Result := LayersPageCheck;
    bepPage: Result := PaperPageCheck;
  else
    Result := MembersPageCheck;
  end;
end;

function TForm1.PartCheck(APart: TTMSFNCBloxEditorOption): TCheckBox;
begin
  case APart of
    beoLibrary: Result := LibraryPartCheck;
    beoNavigator: Result := OverviewPartCheck;
    beoStatusBar: Result := StatusPartCheck;
    beoLayout: Result := LayoutPartCheck;
    beoRun: Result := RunPartCheck;
    beoData: Result := DataPartCheck;
    beoExport: Result := ExportPartCheck;
  else
    Result := PrintPartCheck;
  end;
end;

procedure TForm1.ChoiceComboChange(Sender: TObject);
begin
  if FUpdating or (ChoiceCombo.ItemIndex = OwnChoice) then
    Exit;
  BloxEditor.Pages := ChoicePages[ChoiceCombo.ItemIndex];
  BloxEditor.Options := ChoiceOptions[ChoiceCombo.ItemIndex];
  ShowChoice;
end;

procedure TForm1.CheckChange(Sender: TObject);
var
  p: TTMSFNCBloxEditorPage;
  o: TTMSFNCBloxEditorOption;
  pages: TTMSFNCBloxEditorPages;
  options: TTMSFNCBloxEditorOptions;
begin
  if FUpdating then
    Exit;
  pages := [];
  for p := Low(TTMSFNCBloxEditorPage) to High(TTMSFNCBloxEditorPage) do
    if IsOn(PageCheck(p)) then
      Include(pages, p);
  options := BloxEditor.Options - Parts;
  for o := Low(TTMSFNCBloxEditorOption) to High(TTMSFNCBloxEditorOption) do
    if (o in Parts) and IsOn(PartCheck(o)) then
      Include(options, o);
  BloxEditor.Pages := pages;
  BloxEditor.Options := options;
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

{ the combo box, the check boxes and the code show the Pages and Options of the editor }
procedure TForm1.ShowChoice;
var
  I, choice: Integer;
  p: TTMSFNCBloxEditorPage;
  o: TTMSFNCBloxEditorOption;
begin
  FUpdating := True;
  try
    choice := OwnChoice;
    for I := Low(ChoicePages) to High(ChoicePages) do
      if (BloxEditor.Pages = ChoicePages[I]) and (BloxEditor.Options = ChoiceOptions[I]) then
        choice := I;
    ChoiceCombo.ItemIndex := choice;
    for p := Low(TTMSFNCBloxEditorPage) to High(TTMSFNCBloxEditorPage) do
      SetOn(PageCheck(p), p in BloxEditor.Pages);
    for o := Low(TTMSFNCBloxEditorOption) to High(TTMSFNCBloxEditorOption) do
      if o in Parts then
        SetOn(PartCheck(o), o in BloxEditor.Options);
  finally
    FUpdating := False;
  end;
  ShowCode;
  ShowLastAction(sChosen);
end;

procedure TForm1.ShowCode;
var
  code: TStringList;
  line: string;
  names: Integer;
  p: TTMSFNCBloxEditorPage;
  o: TTMSFNCBloxEditorOption;

  procedure AddName(const AName: string);
  begin
    if names > 0 then
      line := line + ', ';
    if (names > 0) and (names mod NamesPerLine = 0) then
    begin
      code.Add(TrimRight(line));
      line := '    ';
    end;
    line := line + AName;
    Inc(names);
  end;

begin
  code := TStringList.Create;
  try
    names := 0;
    line := 'BloxEditor.Pages := [';
    for p := Low(TTMSFNCBloxEditorPage) to High(TTMSFNCBloxEditorPage) do
      if p in BloxEditor.Pages then
        AddName(PageNames[p]);
    code.Add(line + '];');
    names := 0;
    line := 'BloxEditor.Options := [';
    for o := Low(TTMSFNCBloxEditorOption) to High(TTMSFNCBloxEditorOption) do
      if o in BloxEditor.Options then
        AddName(OptionNames[o]);
    code.Add(line + '];');
    CodeMemo.Lines.Text := code.Text;
  finally
    code.Free;
  end;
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

procedure TForm1.CopyButtonClick(Sender: TObject);
begin
  TTMSFNCClipBoard.SetText(CodeMemo.Lines.Text);
  ShowLastAction(sCopied);
end;

end.
