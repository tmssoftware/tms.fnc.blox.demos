unit UDemo;

{ TMS FNC Blox - Ask AI

  Feature: the AI functions of a diagram, the TTMSFNCBloxAI component. ExplainDiagram reads the structure of the
  diagram and TidyDiagram lays it out, both without an AI model. A change of the diagram is a list of steps
  (TTMSFNCBloxDiagramChange) in the JSON form a model answers with. With ApplyMode acamPropose it is a proposal first:
  BeginPreview shows it in the diagram, AcceptProposal makes it as one undo step and SkipProposal drops it.

  For requests in the user's own words, put a TTMSFNCAIService on the form, link it to the Service property of
  DiagramAI and give the key in its OnGetAPIKey event, for example from your own server. Never store a key in the form
  or in the source: anyone who has the application can read it. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCAICompanion, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxAI, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.Edit, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCAICompanion, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxAI, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD,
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
    ReadTitle: TDemoLabel;
    ReadNote: TDemoLabel;
    ReadButtons: TDemoBox;
    ExplainButton: TDemoButton;
    TidyButton: TDemoButton;
    ChangeTitle: TDemoLabel;
    ChangeNote: TDemoLabel;
    ConnectButton: TDemoButton;
    TestButton: TDemoButton;
    QuestionButton: TDemoButton;
    AskTitle: TDemoLabel;
    AskNote: TDemoLabel;
    AskEdit: TEdit;
    AskButton: TDemoButton;
    AnswerCard: TDemoCard;
    AnswerTitle: TDemoLabel;
    DecideButtons: TDemoBox;
    AcceptButton: TDemoButton;
    SkipButton: TDemoButton;
    CompareButton: TDemoButton;
    AnswerText: TDemoLabel;
    DiagramBox: TDemoBox;
    DiagramHeader: TDemoBox;
    EditButton: TDemoButton;
    ResetButton: TDemoButton;
    UndoButton: TDemoButton;
    DiagramTitle: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    DiagramAI: TTMSFNCBloxAI;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ExplainButtonClick(Sender: TObject);
    procedure TidyButtonClick(Sender: TObject);
    procedure ConnectButtonClick(Sender: TObject);
    procedure TestButtonClick(Sender: TObject);
    procedure QuestionButtonClick(Sender: TObject);
    procedure AskButtonClick(Sender: TObject);
    procedure AcceptButtonClick(Sender: TObject);
    procedure SkipButtonClick(Sender: TObject);
    procedure CompareButtonClick(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure DiagramAIStatusChanged(Sender: TObject);
  private
    { the diagram shows the proposed change }
    FPreviewing: Boolean;
    procedure BuildTicketFlow;
    procedure Propose(const AJSON: string);
    procedure ShowPreview(AShow: Boolean);
    procedure ShowAnswer;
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
  { the Id of an element is its key in the steps of a change }
  KeyClear = 'clear';
  KeyFix = 'fix';
  KeyAnswer = 'answer';

  { the prepared changes }
  ConnectChange = '{"answer":"The fix now leads to the answer.","steps":[' +
    '{"op":"connect","from":"' + KeyFix + '","to":"' + KeyAnswer + '"}]}';
  TestChange = '{"answer":"The fix is tested before the customer gets an answer.","steps":[' +
    '{"op":"add","id":"n1","shape":"Flowchart/Action","text":"Test the fix"},' +
    '{"op":"connect","from":"' + KeyFix + '","to":"n1"},' +
    '{"op":"connect","from":"n1","to":"' + KeyAnswer + '"}]}';
  QuestionChange = '{"answer":"The question says what it checks and stands out.","steps":[' +
    '{"op":"text","target":"' + KeyClear + '","text":"Complete?"},' +
    '{"op":"set","target":"' + KeyClear + '","path":"Fill.Color","value":"#F2A900"}]}';

  { the link points of a flowchart block }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  { a document links at its top, left, right and bottom }
  lpDocumentBottom = 3;
  FitMargin = 24;

resourcestring
  sBefore = 'Show before';
  sAfter = 'Show after';
  sYes = 'Yes';
  sNo = 'No';

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildTicketFlow;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ReadTitle, ChangeTitle, AskTitle, DiagramTitle, AnswerTitle, AnswerText]);
  ColorTexts([ReadNote, ChangeNote, AskNote], True);
  ColorCards([AnswerCard]);
  {$IFNDEF FMX}
  SettingsScroll.Color := SettingsPanel.Color;
  {$ENDIF}
end;

{ a flow with a loop, a dead end (the fix leads nowhere) and an answer that nothing leads to }
procedure TForm1.BuildTicketFlow;

  function AddStep(AClass: TTMSFNCBloxElementClass; const AKey, AText: string; ALeft, ATop: Double): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.Id := AKey;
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
  arrives, read, clear, details, developer, fix, answer, done: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    arrives := AddStep(TTMSFNCBloxFlowTerminalBlock, 'arrives', 'Ticket arrives', 0, 0);
    read := AddStep(TTMSFNCBloxFlowActionBlock, 'read', 'Read the ticket', 0, 90);
    clear := AddStep(TTMSFNCBloxFlowDecisionBlock, KeyClear, 'Clear?', 0, 180);
    details := AddStep(TTMSFNCBloxFlowActionBlock, 'details', 'Ask for details', 230, 180);
    developer := AddStep(TTMSFNCBloxFlowActionBlock, 'developer', 'Find the cause', 0, 280);
    fix := AddStep(TTMSFNCBloxFlowActionBlock, KeyFix, 'Fix the problem', 0, 370);
    answer := AddStep(TTMSFNCBloxFlowDocumentBlock, KeyAnswer, 'Send the answer', 230, 280);
    done := AddStep(TTMSFNCBloxFlowTerminalBlock, 'done', 'Ticket closed', 230, 370);
    AddFlow(arrives, read, lpBottom, lpTop);
    AddFlow(read, clear, lpBottom, lpTop);
    AddFlow(clear, details, lpRight, lpLeft, sNo);
    AddFlow(details, read, lpTop, lpRight);
    AddFlow(clear, developer, lpBottom, lpTop, sYes);
    AddFlow(developer, fix, lpBottom, lpTop);
    AddFlow(answer, done, lpDocumentBottom, lpTop);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

{ ---- without a model ---- }

procedure TForm1.ExplainButtonClick(Sender: TObject);
begin
  DiagramAI.ExplainDiagram;
end;

procedure TForm1.TidyButtonClick(Sender: TObject);
begin
  DiagramAI.TidyDiagram;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

{ ---- a change as a proposal ---- }

procedure TForm1.ConnectButtonClick(Sender: TObject);
begin
  Propose(ConnectChange);
end;

procedure TForm1.TestButtonClick(Sender: TObject);
begin
  Propose(TestChange);
end;

procedure TForm1.QuestionButtonClick(Sender: TObject);
begin
  Propose(QuestionChange);
end;

procedure TForm1.Propose(const AJSON: string);
var
  change: TTMSFNCBloxDiagramChange;
  err: string;
begin
  change := TTMSFNCBloxDiagramChange.Create;
  if not change.Parse(AJSON, err) then
  begin
    change.Free;
    SetLabelText(AnswerText, err);
    Exit;
  end;
  { DiagramAI checks the steps against the diagram and frees the change }
  DiagramAI.ProposeChange(change);
end;

{ the same proposal for a request in words; without a service the status says that there is none }
procedure TForm1.AskButtonClick(Sender: TObject);
begin
  DiagramAI.Execute(AskEdit.Text);
end;

{ every answer, proposal and failure comes here; a new proposal is shown in the diagram at once }
procedure TForm1.DiagramAIStatusChanged(Sender: TObject);
begin
  FPreviewing := False;
  if DiagramAI.ChangeProposed then
    ShowPreview(True);
  ShowAnswer;
end;

procedure TForm1.ShowPreview(AShow: Boolean);
begin
  FPreviewing := AShow;
  if AShow then
    DiagramAI.BeginPreview
  else
    DiagramAI.EndPreview;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ShowAnswer;
var
  proposed: Boolean;
  text, compare: string;
begin
  proposed := DiagramAI.ChangeProposed;
  text := DiagramAI.StatusText;
  if proposed then
    text := text + sLineBreak + sLineBreak + DiagramAI.Change.PlanText
  else if DiagramAI.StatusDetail <> '' then
    text := text + sLineBreak + sLineBreak + DiagramAI.StatusDetail;
  SetLabelText(AnswerText, text);
  AcceptButton.Enabled := proposed;
  SkipButton.Enabled := proposed;
  CompareButton.Enabled := proposed;
  { the diagram holds a preview: the user decides on it first }
  EditButton.Enabled := not proposed;
  ResetButton.Enabled := not proposed;
  UndoButton.Enabled := not proposed and DiagramAI.CanUndoChange;
  compare := sBefore;
  if proposed and not FPreviewing then
    compare := sAfter;
  {$IFDEF FMX}
  CompareButton.Text := compare;
  {$ELSE}
  CompareButton.Caption := compare;
  {$ENDIF}
end;

procedure TForm1.AcceptButtonClick(Sender: TObject);
begin
  DiagramAI.AcceptProposal;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.SkipButtonClick(Sender: TObject);
begin
  DiagramAI.SkipProposal;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.CompareButtonClick(Sender: TObject);
begin
  ShowPreview(not FPreviewing);
  ShowAnswer;
end;

{ ---- the diagram ---- }

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  DiagramAI.Undo;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  BuildTicketFlow;
  ShowAnswer;
end;

{ the editor window has its own Ask AI pane: the Editor property of DiagramAI }
procedure TForm1.EditButtonClick(Sender: TObject);
begin
  BloxEditor.Execute;
  ShowAnswer;
end;

end.
