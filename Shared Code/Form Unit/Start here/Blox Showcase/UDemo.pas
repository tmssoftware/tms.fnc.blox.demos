unit UDemo;

{ TMS FNC Blox - Blox Showcase

  One diagram control with what Blox adds around it, every part set up in the designer: the control in the Modern
  look, its shape library (TTMSFNCBloxSelector) and overview (TTMSFNCBloxNavigator), the diagram editor window
  (TTMSFNCBloxEditor), a flow runner that walks the order flow (TTMSFNCBloxFlowRunner) and a database adapter that
  draws the org chart from a dataset and follows its records (TTMSFNCBloxDatabaseAdapter on a TClientDataSet). The
  code builds the order flow and the large diagram, fills the dataset and answers the buttons.
  On FMX and VCL a TTMSFNCBloxAI companion puts Ask AI in the editor window and explains the diagram. It is made in
  code: the form file is shared with WEB, which runs no AI. Without an AI service it reads the figures from the
  diagram itself, so the demo needs no key; link a TTMSFNCAIService to it for requests in words. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.DateUtils, System.IOUtils, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB, Datasnap.DBClient, MidasLib, VCL.TMSFNCTypes,
  VCL.TMSFNCUtils, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCLooks,
  VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxNavigator, VCL.TMSFNCBloxEditor,
  VCL.TMSFNCBloxFlowRunner, VCL.TMSFNCBloxDatabaseAdapter, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxLayout, VCL.TMSFNCBloxArrange, VCL.TMSFNCBloxAI,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.DateUtils, System.IOUtils, FMX.Types,
  FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, Data.DB,
  Datasnap.DBClient,
  {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} // iOS and Android link midas statically; macOS deploys libmidas.dylib
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCLooks, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector, FMX.TMSFNCBloxNavigator,
  FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxFlowRunner, FMX.TMSFNCBloxDatabaseAdapter, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxLayout, FMX.TMSFNCBloxArrange, FMX.TMSFNCBloxAI,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, DateUtils, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  DB, WEBLib.CDS, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxNavigator, WEBLib.TMSFNCBloxEditor, WEBLib.TMSFNCBloxFlowRunner,
  WEBLib.TMSFNCBloxDatabaseAdapter, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCBloxLayout, WEBLib.TMSFNCBloxArrange,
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
    DiagramCaption: TDemoLabel;
    DiagramCombo: TDemoComboBox;
    AddPersonButton: TDemoButton;
    LookCombo: TDemoComboBox;
    ArrangeCaption: TDemoLabel;
    ArrangeRow: TDemoBox;
    ArrangeButton: TDemoButton;
    ArrangeCombo: TDemoComboBox;
    LayoutRow: TDemoBox;
    LayoutButton: TDemoButton;
    LayoutCombo: TDemoComboBox;
    EditCaption: TDemoLabel;
    EditorButton: TDemoButton;
    ExportRow: TDemoBox;
    ExportButton: TDemoButton;
    ExportCombo: TDemoComboBox;
    AICaption: TDemoLabel;
    AIRow: TDemoBox;
    ExplainButton: TDemoButton;
    TidyButton: TDemoButton;
    ExplainText: TDemoLabel;
    LibraryCard: TDemoCard;
    LibraryTitle: TDemoLabel;
    Navigator: TTMSFNCBloxNavigator;
    OverviewTitle: TDemoLabel;
    Selector: TTMSFNCBloxSelector;
    DiagramArea: TDemoBox;
    RunBar: TDemoBox;
    RunCaption: TDemoLabel;
    RunButton: TDemoButton;
    StepButton: TDemoButton;
    ResetButton: TDemoButton;
    AnswerCombo: TDemoComboBox;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    FlowRunner: TTMSFNCBloxFlowRunner;
    PeopleAdapter: TTMSFNCBloxDatabaseAdapter;
    People: TClientDataSet;
    PeopleSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure DiagramComboChange(Sender: TObject);
    procedure AddPersonButtonClick(Sender: TObject);
    procedure LookComboChange(Sender: TObject);
    procedure RunButtonClick(Sender: TObject);
    procedure StepButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure ArrangeButtonClick(Sender: TObject);
    procedure LayoutButtonClick(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure ExplainButtonClick(Sender: TObject);
    procedure TidyButtonClick(Sender: TObject);
    procedure FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
    procedure FlowRunnerDecision(Sender: TObject; AStep: TTMSFNCBloxBlock; var AAnswer: string;
      var ABranch: TTMSFNCBloxLine);
    procedure FlowRunnerFinish(Sender: TObject);
    procedure FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
    procedure PeopleAdapterFieldsToElement(Sender: TObject; ADataSet: TDataSet; AElement: TTMSFNCBloxElement);
  private
    FBackOrdered: Boolean;
    FNextPerson: Integer;
    {$IFNDEF WEBLIB}
    FAI: TTMSFNCBloxAI;
    FExplaining: Boolean;
    procedure AIStatusChanged(Sender: TObject);
    {$ENDIF}
    procedure FillPeople;
    procedure AddPerson(AId, AManager: Integer; const AName, ATitle: string);
    procedure BuildOrderFlow;
    procedure BuildLargeDiagram;
    procedure ShowDiagram;
    procedure ShowRunState;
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
  {$IFDEF FMX}FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD{$ENDIF}
  {$IFDEF VCL}VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD{$ENDIF}
  {$IFDEF WEBLIB}WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD{$ENDIF};

const
  { the items of DiagramCombo }
  DiagramOrderFlow = 0;
  DiagramOrgChart = 1;
  DiagramLarge = 2;
  { the items of LayoutCombo: a layered flow down and to the right, a tree, an org chart }
  LayoutKinds: array[0..3] of TTMSFNCBloxLayoutKind = (blkLayered, blkLayered, blkTree, blkOrgChart);
  LayoutDirections: array[0..3] of TTMSFNCBloxLayoutDirection = (ldDown, ldRight, ldDown, ldDown);
  LayoutFlowDown = 0;
  LayoutOrgChart = 3;
  { the items of ArrangeCombo after the six alignments }
  ArrangeAcross = 6;
  ArrangeDown = 7;
  ArrangeSameSize = 8;
  { the item of AnswerCombo that answers No at the first decision }
  AnswerNoFirst = 1;
  { the items of ExportCombo }
  {$IFNDEF WEBLIB}
  ExportSVG = 1;
  {$ENDIF}
  ExportPDF = 2;
  ExportName = 'Blox Showcase';
  ExportExtensions: array[0..2] of string = ('.png', '.svg', '.pdf');
  { the flowchart blocks link at the middle of their top, bottom, left and right side; a document at its top, left,
    right and bottom }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  lpDocumentBottom = 3;
  { the large diagram: shapes in a grid, each linked to its right neighbour }
  LargeCount = 5000;
  LargeColumns = 70;
  LargeStepX = 180;
  LargeStepY = 100;
  FitMargin = 24;

resourcestring
  sOrderFlow = 'Run walks the order flow; the selection, undo and the editor work as ever.';
  sOrgChart = 'The org chart is drawn from a dataset; add an employee and it follows.';
  sLarge = '%d shapes and %d lines built in %d ms';
  sPersonAdded = '%s joined %s: the chart follows the dataset';
  sNewHire = 'New hire';
  sRun = 'Run';
  sPause = 'Pause';
  sStep = 'Step: %s';
  sDone = 'The order is done.';
  sRunError = 'The flow stopped at %s: %s';
  sNoStart = 'no start';
  sDeadEnd = 'a dead end';
  sNoBranch = 'no branch fits the answer';
  sLoopLimit = 'too many steps';
  sArranged = '%s: one undo step (Ctrl+Z)';
  sLaidOut = 'Laid out as %s: one undo step (Ctrl+Z)';
  {$IFDEF WEBLIB}
  sDownloaded = '%s is downloaded';
  sPDF = 'PDF document';
  {$ELSE}
  sEdited = 'The diagram editor wrote its changes back.';
  sExported = 'Saved %s in your documents folder';
  {$ENDIF}
  sYes = 'Yes';
  sNo = 'No';

{ the text of the item a combo box shows }
function ComboText(ACombo: TDemoComboBox): string;
begin
  Result := ACombo.Items[ACombo.ItemIndex];
end;

{$IFNDEF WEBLIB}
procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;
{$ENDIF}

procedure SetButtonText(AButton: TDemoButton; const AText: string);
begin
  {$IFDEF FMX}
  AButton.Text := AText;
  {$ELSE}
  AButton.Caption := AText;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillPeople;
  {$IFDEF WEBLIB}
  { a page writes no file: the diagram is exported as a PDF download, and a WEB application runs no AI }
  ExportCombo.Items.Clear;
  ExportCombo.Items.Add(sPDF);
  ExportCombo.ItemIndex := 0;
  AICaption.Visible := False;
  AIRow.Visible := False;
  ExplainText.Visible := False;
  {$ELSE}
  FAI := TTMSFNCBloxAI.Create(Self);
  FAI.Target := Blox;
  FAI.Editor := BloxEditor;
  FAI.OnStatusChanged := AIStatusChanged;
  {$ENDIF}
  ShowDiagram;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([DiagramCaption, ArrangeCaption, EditCaption, AICaption, LibraryTitle, OverviewTitle, RunCaption]);
  ColorTexts([ExplainText], True);
  ColorCards([LibraryCard]);
  {$IFNDEF FMX}
  SettingsScroll.Color := SettingsPanel.Color;
  {$ENDIF}
end;

{ the people of the org chart: Id, the Id of the manager (empty at the top), the name and the title }
procedure TForm1.FillPeople;
begin
  People.FieldDefs.Add('Id', ftInteger);
  People.FieldDefs.Add('ManagerId', ftInteger);
  People.FieldDefs.Add('Name', ftString, 40);
  People.FieldDefs.Add('Title', ftString, 40);
  People.CreateDataSet;
  People.DisableControls;
  try
    AddPerson(1, 0, 'Emma Peeters', 'Chief executive');
    AddPerson(2, 1, 'Lucas Janssens', 'Sales');
    AddPerson(3, 1, 'Olivia Maes', 'Operations');
    AddPerson(4, 1, 'Noah Jacobs', 'Engineering');
    AddPerson(5, 2, 'Mila Wouters', 'Account manager');
    AddPerson(6, 2, 'Liam Claes', 'Inside sales');
    AddPerson(7, 3, 'Elena Goossens', 'Logistics');
    AddPerson(8, 3, 'Arthur Dubois', 'Purchasing');
    AddPerson(9, 3, 'Nora Willems', 'Customer service');
    AddPerson(10, 4, 'Victor Lambert', 'Platform team');
    AddPerson(11, 4, 'Julia Martens', 'Product team');
    AddPerson(12, 4, 'Louis Hermans', 'Quality');
    People.First;
  finally
    People.EnableControls;
  end;
  FNextPerson := 13;
end;

procedure TForm1.AddPerson(AId, AManager: Integer; const AName, ATitle: string);
begin
  People.Append;
  People.FieldByName('Id').AsInteger := AId;
  if AManager > 0 then
    People.FieldByName('ManagerId').AsInteger := AManager;
  People.FieldByName('Name').AsString := AName;
  People.FieldByName('Title').AsString := ATitle;
  People.Post;
end;

{ a block of the org chart shows the name and, under it, the title }
procedure TForm1.PeopleAdapterFieldsToElement(Sender: TObject; ADataSet: TDataSet; AElement: TTMSFNCBloxElement);
begin
  AElement.Text := ADataSet.FieldByName('Name').AsString + sLineBreak + ADataSet.FieldByName('Title').AsString;
end;

{ an order: received, checked, in stock (yes: packed, invoiced, done; no: back-ordered and checked again) }
procedure TForm1.BuildOrderFlow;

  function AddStep(AClass: TTMSFNCBloxElementClass; const AText: string;
    ALeft, ATop, AHeight: Double): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Width := 160;
    Result.Height := AHeight;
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
  received, check, stock, pack, invoice, done, backOrder: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    received := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Order received', 60, 20, 44);
    check := AddStep(TTMSFNCBloxFlowActionBlock, 'Check order', 60, 96, 52);
    stock := AddStep(TTMSFNCBloxFlowDecisionBlock, 'In stock?', 60, 180, 72);
    pack := AddStep(TTMSFNCBloxFlowActionBlock, 'Pack and ship', 60, 284, 52);
    invoice := AddStep(TTMSFNCBloxFlowDocumentBlock, 'Send invoice', 60, 368, 52);
    done := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Order done', 60, 452, 44);
    backOrder := AddStep(TTMSFNCBloxFlowActionBlock, 'Back-order item', 320, 190, 52);
    AddFlow(received, check, lpBottom, lpTop);
    AddFlow(check, stock, lpBottom, lpTop);
    AddFlow(stock, pack, lpBottom, lpTop, sYes);
    AddFlow(stock, backOrder, lpRight, lpLeft, sNo);
    AddFlow(backOrder, check, lpTop, lpRight);
    AddFlow(pack, invoice, lpBottom, lpTop);
    AddFlow(invoice, done, lpDocumentBottom, lpTop);
  finally
    Blox.EndUpdate;
  end;
end;

{ 5,000 shapes of three kinds in a grid, each linked to its right neighbour, built in one update }
procedure TForm1.BuildLargeDiagram;
const
  Kinds: array[0..2] of TTMSFNCBloxElementClass = (TTMSFNCBloxFlowActionBlock, TTMSFNCBloxFlowDecisionBlock,
    TTMSFNCBloxFlowTerminalBlock);
var
  I, lines: Integer;
  start: TDateTime;
  b, prev: TTMSFNCBloxBlock;
  l: TTMSFNCBloxLine;
begin
  start := Now;
  lines := 0;
  prev := nil;
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    for I := 0 to LargeCount - 1 do
    begin
      b := Kinds[I mod Length(Kinds)].Create as TTMSFNCBloxBlock;
      b.Left := 40 + (I mod LargeColumns) * LargeStepX;
      b.Top := 40 + (I div LargeColumns) * LargeStepY;
      b.Width := 130;
      b.Height := 56;
      b.Text := 'Step ' + IntToStr(I + 1);
      Blox.Blox.Add(b);
      if (I mod LargeColumns) > 0 then
      begin
        l := TTMSFNCBloxDFDDataFlowLine.Create;
        l.SourceLinkPoint.AnchorLink := prev.LinkPoints[lpRight];
        l.TargetLinkPoint.AnchorLink := b.LinkPoints[lpLeft];
        Blox.Blox.Add(l);
        Inc(lines);
      end;
      prev := b;
    end;
  finally
    Blox.EndUpdate;
  end;
  ShowLastAction(Format(sLarge, [LargeCount, lines, MilliSecondsBetween(Now, start)]));
end;

{ the diagram of DiagramCombo, laid out the way LayoutCombo offers for it; what the demo builds is the start of the
  undo history, so Undo takes back what the user did, not the demo's own diagram }
procedure TForm1.ShowDiagram;
begin
  FlowRunner.Reset;
  PeopleAdapter.Active := False;
  case DiagramCombo.ItemIndex of
    DiagramOrgChart:
    begin
      LayoutCombo.ItemIndex := LayoutOrgChart;
      Blox.Layout.Kind := blkOrgChart;
      Blox.Blox.Clear;
      PeopleAdapter.Active := True;
      ShowLastAction(sOrgChart);
    end;
    DiagramLarge:
    begin
      LayoutCombo.ItemIndex := LayoutFlowDown;
      BuildLargeDiagram;
    end;
  else
    LayoutCombo.ItemIndex := LayoutFlowDown;
    BuildOrderFlow;
    ShowLastAction(sOrderFlow);
  end;
  Blox.Presenter.ClearUndoStack;
  if DiagramCombo.ItemIndex = DiagramOrderFlow then
    Blox.Zoom := 1
  else
    Blox.Presenter.ZoomMoveToFit(FitMargin);
  AddPersonButton.Enabled := DiagramCombo.ItemIndex = DiagramOrgChart;
  ShowRunState;
end;

procedure TForm1.DiagramComboChange(Sender: TObject);
begin
  ShowDiagram;
end;

{ a new hire in Sales, Operations or Engineering (the people 2, 3 and 4), in turn }
procedure TForm1.AddPersonButtonClick(Sender: TObject);
const
  Names: array[0..5] of string = ('Lena Smets', 'Jules Michiels', 'Ella Vermeulen', 'Finn Desmet', 'Ava Lemmens',
    'Mats Coppens');
  Departments: array[0..2] of string = ('Sales', 'Operations', 'Engineering');
var
  dept: Integer;
  name: string;
begin
  dept := FNextPerson mod Length(Departments);
  name := Names[FNextPerson mod Length(Names)];
  AddPerson(FNextPerson, 2 + dept, name, sNewHire);
  Inc(FNextPerson);
  ShowLastAction(Format(sPersonAdded, [name, Departments[dept]]));
end;

procedure TForm1.LookComboChange(Sender: TObject);
var
  look: TTMSFNCControlLook;
begin
  if LookCombo.ItemIndex = 0 then
    look := lkModern
  else
    look := lkClassic;
  Blox.Look := look;
  Selector.Look := look;
end;

{ Run, Pause and Step only for the order flow, the one diagram with a start and an end }
procedure TForm1.ShowRunState;
var
  flow: Boolean;
begin
  flow := DiagramCombo.ItemIndex = DiagramOrderFlow;
  RunButton.Enabled := flow;
  StepButton.Enabled := flow;
  ResetButton.Enabled := flow;
  AnswerCombo.Enabled := flow;
  if FlowRunner.State = bfrsRunning then
    SetButtonText(RunButton, sPause)
  else
    SetButtonText(RunButton, sRun);
end;

procedure TForm1.RunButtonClick(Sender: TObject);
begin
  if FlowRunner.State = bfrsRunning then
    FlowRunner.Pause
  else
  begin
    if FlowRunner.State in [bfrsFinished, bfrsFailed] then
      ResetButtonClick(Sender);
    FlowRunner.Run;
  end;
  ShowRunState;
end;

procedure TForm1.StepButtonClick(Sender: TObject);
begin
  if FlowRunner.State in [bfrsFinished, bfrsFailed] then
    ResetButtonClick(Sender);
  FlowRunner.Step;
  ShowRunState;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  FlowRunner.Reset;
  FBackOrdered := False;
  ShowRunState;
end;

procedure TForm1.FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
begin
  ShowLastAction(Format(sStep, [AStep.Text]));
end;

{ "In stock?": Yes, or No the first time when the answer says so (the item is back-ordered and checked again) }
procedure TForm1.FlowRunnerDecision(Sender: TObject; AStep: TTMSFNCBloxBlock; var AAnswer: string;
  var ABranch: TTMSFNCBloxLine);
begin
  if (AnswerCombo.ItemIndex = AnswerNoFirst) and not FBackOrdered then
  begin
    AAnswer := sNo;
    FBackOrdered := True;
  end
  else
    AAnswer := sYes;
end;

procedure TForm1.FlowRunnerFinish(Sender: TObject);
begin
  ShowLastAction(sDone);
  ShowRunState;
end;

procedure TForm1.FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
var
  reason, step: string;
begin
  case AError of
    bfeNoStart: reason := sNoStart;
    bfeDeadEnd: reason := sDeadEnd;
    bfeNoBranch: reason := sNoBranch;
  else
    reason := sLoopLimit;
  end;
  step := '';
  if Assigned(AStep) then
    step := AStep.Text;
  ShowLastAction(Format(sRunError, [step, reason]));
  ShowRunState;
end;

{ the chosen alignment, distribution or size on the selection, or on every shape when nothing is selected }
procedure TForm1.ArrangeButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount = 0 then
    Blox.Presenter.SelectAll;
  case ArrangeCombo.ItemIndex of
    ArrangeAcross: Blox.Arrange.DistributeSelection(adHorizontal);
    ArrangeDown: Blox.Arrange.DistributeSelection(adVertical);
    ArrangeSameSize: Blox.Arrange.SizeSelection(asBoth);
  else
    Blox.Arrange.AlignSelection(TTMSFNCBloxArrangeAlign(ArrangeCombo.ItemIndex));
  end;
  ShowLastAction(Format(sArranged, [ComboText(ArrangeCombo)]));
end;

procedure TForm1.LayoutButtonClick(Sender: TObject);
begin
  Blox.Layout.Kind := LayoutKinds[LayoutCombo.ItemIndex];
  Blox.Layout.Direction := LayoutDirections[LayoutCombo.ItemIndex];
  Blox.ApplyLayout;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(Format(sLaidOut, [LowerCase(ComboText(LayoutCombo))]));
end;

{ the editor window works on a copy of the diagram: OK writes it back, Cancel leaves the control as it was }
procedure TForm1.EditorButtonClick(Sender: TObject);
begin
  FlowRunner.Reset;
  ShowRunState;
  {$IFDEF WEBLIB}
  BloxEditor.Execute;
  {$ELSE}
  if BloxEditor.Execute = mrOk then
    ShowLastAction(sEdited);
  {$ENDIF}
end;

procedure TForm1.ExportButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  fn: string;
{$ENDIF}
begin
  {$IFDEF WEBLIB}
  Blox.SaveToPDF(ExportName + ExportExtensions[ExportPDF]);
  ShowLastAction(Format(sDownloaded, [ExportName + ExportExtensions[ExportPDF]]));
  {$ELSE}
  fn := System.IOUtils.TPath.Combine(TTMSFNCUtils.GetDocumentsPath,
    ExportName + ExportExtensions[ExportCombo.ItemIndex]);
  case ExportCombo.ItemIndex of
    ExportSVG: Blox.SaveToSVG(fn);
    ExportPDF: Blox.SaveToPDF(fn);
  else
    Blox.SaveToImage(fn);
  end;
  ShowLastAction(Format(sExported, [ExtractFileName(fn)]));
  TTMSFNCUtils.OpenFile(fn);
  {$ENDIF}
end;

{$IFNDEF WEBLIB}
{ the structure is read from the diagram (steps, branches, loops, ends); with an AI service the model words it, and
  the words arrive later, through OnStatusChanged }
procedure TForm1.ExplainButtonClick(Sender: TObject);
begin
  FExplaining := True;
  FAI.ExplainDiagram;
end;

procedure TForm1.TidyButtonClick(Sender: TObject);
begin
  FExplaining := False;
  FAI.TidyDiagram;
end;

procedure TForm1.AIStatusChanged(Sender: TObject);
begin
  if FExplaining then
    SetLabelText(ExplainText, FAI.Explanation)
  else
    ShowLastAction(FAI.StatusText);
end;
{$ELSE}
{ the form file is shared with VCL: on WEB the Ask AI section is hidden and its buttons do nothing }
procedure TForm1.ExplainButtonClick(Sender: TObject);
begin
end;

procedure TForm1.TidyButtonClick(Sender: TObject);
begin
end;
{$ENDIF}

end.
