unit UDemo;

{ TMS FNC Blox - Approval Workflow

  The flow runner (TTMSFNCBloxFlowRunner) on a flowchart with swim lanes. Run walks the flow on a timer, Step takes one
  step; the runner marks the active step and the path it visited. At a decision it asks OnDecision for the answer and
  follows the line with that text:
  - "Over 500?" and "Budget available?" are answered at once, from the data (the two combo boxes);
  - "Manager approves?" and "Finance approves?" wait for a person: OnStep pauses the runner there, and a button gives
    the answer and goes on.
  The lanes are blocks on a locked layer, so the pointer selects the steps and never a lane. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxFlowRunner, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreTextCell,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxEditor,
  FMX.TMSFNCBloxFlowRunner, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxCoreTextCell,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor, WEBLib.TMSFNCBloxFlowRunner, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreTextCell,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    RequestCaption: TDemoLabel;
    AmountCombo: TDemoComboBox;
    BudgetCombo: TDemoComboBox;
    PersonCaption: TDemoLabel;
    WaitText: TDemoLabel;
    ApproveButton: TDemoButton;
    ReturnButton: TDemoButton;
    RejectButton: TDemoButton;
    ViewCaption: TDemoLabel;
    PathCombo: TDemoComboBox;
    SpeedCombo: TDemoComboBox;
    RunBar: TDemoBox;
    RunButton: TDemoButton;
    StepButton: TDemoButton;
    ResetButton: TDemoButton;
    EditorButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    FlowRunner: TTMSFNCBloxFlowRunner;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure RunButtonClick(Sender: TObject);
    procedure StepButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure AnswerButtonClick(Sender: TObject);
    procedure PathComboChange(Sender: TObject);
    procedure SpeedComboChange(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
    procedure FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
    procedure FlowRunnerDecision(Sender: TObject; AStep: TTMSFNCBloxBlock; var AAnswer: string;
      var ABranch: TTMSFNCBloxLine);
    procedure FlowRunnerFinish(Sender: TObject);
    procedure FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
  private
    { the answer of the button, the text of the line to follow }
    FAnswer: string;
    { the runner ran on its timer when it stopped for a person: the answer lets it run on }
    FRunOn: Boolean;
    function WaitsForPerson: Boolean;
    procedure BuildFlow;
    procedure ShowRunState;
  protected
    procedure DoShow; override;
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
  {$IFDEF FMX}FMX.TMSFNCGraphics, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD{$ENDIF}
  {$IFDEF VCL}VCL.TMSFNCGraphics, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD{$ENDIF}
  {$IFDEF WEBLIB}WEBLib.TMSFNCGraphics, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD{$ENDIF};

const
  { the ids of the steps the code asks for }
  StepStart = 'start';
  StepAmount = 'amount';
  StepBudget = 'budget';
  StepManager = 'manager';
  StepFinance = 'finance';
  { the items of AmountCombo, BudgetCombo and PathCombo }
  AmountOverLimit = 1;
  BudgetAvailable = 0;
  PathVisited = 0;
  { the milliseconds per step of the items of SpeedCombo }
  Speeds: array[0..2] of Integer = (300, 800, 2000);
  { the link points of a flowchart block: the middle of its top, bottom, left and right side }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  lpDocumentLeft = 1;
  lpDocumentRight = 2;
  { the lanes, one below the other }
  LaneNames: array[0..3] of string = ('Requester', 'Manager', 'Finance', 'Purchasing');
  LaneColors: array[0..3] of string = ('#5B6B7F', '#0F6CBD', '#107C41', '#8A4FB3');
  LaneHeight = 142;
  LaneWidth = 940;
  LaneTitleWidth = 100;
  LaneManager = 1;
  LaneFinance = 2;
  LanesLayer = 'Lanes';
  StepWidth = 146;
  FitMargin = 12;

resourcestring
  sYes = 'Yes';
  sNo = 'No';
  sApproved = 'Approved';
  sReturned = 'Returned';
  sRejected = 'Rejected';
  sRun = 'Run';
  sPause = 'Pause';
  sStep = 'Step: %s';
  sWaiting = 'Waiting at "%s": choose an answer.';
  sNotWaiting = 'Run the flow: at the blue and the green step it waits for one of these buttons.';
  sReset = 'Back to the start.';
  sFinished = 'Finished: %s';
  sRunError = 'The flow stopped: no line to follow.';

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

procedure SetButtonText(AButton: TDemoButton; const AText: string);
begin
  {$IFDEF FMX}
  AButton.Text := AText;
  {$ELSE}
  AButton.Caption := AText;
  {$ENDIF}
end;

function YesNo(AValue: Boolean): string;
begin
  if AValue then
    Result := sYes
  else
    Result := sNo;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildFlow;
  { a returned request comes back to the first step, so the start has a line in: tell the runner where to begin }
  FlowRunner.StartStep := Blox.Blox.FindElement(StepStart) as TTMSFNCBloxBlock;
  ShowRunState;
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

{ the whole diagram stays in view }
procedure TForm1.FormResize(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([RequestCaption, PersonCaption, ViewCaption]);
  ColorTexts([WaitText], True);
end;

procedure TForm1.BuildFlow;

  function AddBlock(AClass: TTMSFNCBloxElementClass; const AText: string;
    ALeft, ATop, AWidth, AHeight: Double): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Width := AWidth;
    Result.Height := AHeight;
    Result.Text := AText;
    Blox.Blox.Add(Result);
  end;

  { a step in the middle of a lane, ACenter from the left }
  function AddStep(AClass: TTMSFNCBloxElementClass; const AText: string; ALane, ACenter, AHeight: Double;
    const AId: string = ''): TTMSFNCBloxBlock;
  begin
    Result := AddBlock(AClass, AText, ACenter - StepWidth / 2, (ALane + 0.5) * LaneHeight - AHeight / 2, StepWidth,
      AHeight);
    if AId <> '' then
      Result.Id := AId;
  end;

  { a decision of a person has the colour of its lane }
  function AddPersonStep(const AText: string; ALane: Integer; ACenter: Double; const AId: string): TTMSFNCBloxBlock;
  begin
    Result := AddStep(TTMSFNCBloxFlowDecisionBlock, AText, ALane, ACenter, 84, AId);
    Result.FillColor := TTMSFNCGraphics.HTMLToColor(LaneColors[ALane]);
    Result.TextColor := gcWhite;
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

  procedure AddLanes;
  var
    I: Integer;
    b: TTMSFNCBloxBlock;
  begin
    Blox.Blox.Layers.Add(LanesLayer).Locked := True;
    for I := 0 to High(LaneNames) do
    begin
      b := AddBlock(TTMSFNCBloxTextBlock, '', 0, I * LaneHeight, LaneWidth, LaneHeight);
      b.LayerName := LanesLayer;
      b := AddBlock(TTMSFNCBloxTextBlock, LaneNames[I], 0, I * LaneHeight, LaneTitleWidth, LaneHeight);
      b.TextCells[0].VertAlign := TTMSFNCBloxVertAlign.vaCenter;
      b.FillColor := TTMSFNCGraphics.HTMLToColor(LaneColors[I]);
      b.TextColor := gcWhite;
      b.LayerName := LanesLayer;
    end;
  end;

var
  start, change, amount, manager, rejected, budget, finance, order, done: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    AddLanes;
    start := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Request sent', 0, 200, 46, StepStart);
    change := AddStep(TTMSFNCBloxFlowActionBlock, 'Change the request', 0, 440, 50);
    amount := AddStep(TTMSFNCBloxFlowDecisionBlock, 'Over € 500?', 1, 200, 84, StepAmount);
    manager := AddPersonStep('Manager approves?', LaneManager, 440, StepManager);
    rejected := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Request rejected', 1, 680, 46);
    budget := AddStep(TTMSFNCBloxFlowDecisionBlock, 'Budget available?', 2, 440, 84, StepBudget);
    finance := AddPersonStep('Finance approves?', LaneFinance, 680, StepFinance);
    order := AddStep(TTMSFNCBloxFlowDocumentBlock, 'Create the order', 3, 680, 54);
    done := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Order placed', 3, 860, 46);

    AddFlow(start, amount, lpBottom, lpTop);
    AddFlow(amount, manager, lpRight, lpLeft, sYes);
    AddFlow(amount, budget, lpBottom, lpLeft, sNo);
    AddFlow(manager, budget, lpBottom, lpTop, sApproved);
    AddFlow(manager, change, lpTop, lpBottom, sReturned);
    AddFlow(manager, rejected, lpRight, lpLeft, sRejected);
    AddFlow(change, start, lpLeft, lpRight);
    AddFlow(budget, order, lpBottom, lpDocumentLeft, sYes);
    AddFlow(budget, finance, lpRight, lpLeft, sNo);
    AddFlow(finance, order, lpBottom, lpTop, sApproved);
    AddFlow(finance, rejected, lpTop, lpBottom, sRejected);
    AddFlow(finance, change, lpRight, lpRight, sReturned);
    { the side of a document is above its middle: the last step is in line with it }
    done.Top := order.LinkPoints[lpDocumentRight].BloxPoint.Y - done.Height / 2;
    AddFlow(order, done, lpDocumentRight, lpLeft);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

{ the runner is at a decision that needs a person }
function TForm1.WaitsForPerson: Boolean;
var
  s: TTMSFNCBloxBlock;
begin
  s := FlowRunner.ActiveStep;
  Result := (FlowRunner.State = bfrsPaused) and Assigned(s) and ((s.Id = StepManager) or (s.Id = StepFinance));
end;

procedure TForm1.FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
begin
  ShowLastAction(Format(sStep, [AStep.Text]));
  if (AStep.Id = StepManager) or (AStep.Id = StepFinance) then
  begin
    FRunOn := FlowRunner.State = bfrsRunning;
    FlowRunner.Pause;
  end;
  ShowRunState;
end;

{ the answer is the text of the line to follow }
procedure TForm1.FlowRunnerDecision(Sender: TObject; AStep: TTMSFNCBloxBlock; var AAnswer: string;
  var ABranch: TTMSFNCBloxLine);
begin
  if AStep.Id = StepAmount then
    AAnswer := YesNo(AmountCombo.ItemIndex = AmountOverLimit)
  else if AStep.Id = StepBudget then
    AAnswer := YesNo(BudgetCombo.ItemIndex = BudgetAvailable)
  else
    AAnswer := FAnswer;
end;

procedure TForm1.AnswerButtonClick(Sender: TObject);
begin
  if Sender = ApproveButton then
    FAnswer := sApproved
  else if Sender = ReturnButton then
    FAnswer := sReturned
  else
    FAnswer := sRejected;
  if FRunOn then
    FlowRunner.Run
  else
    FlowRunner.Step;
  ShowRunState;
end;

procedure TForm1.FlowRunnerFinish(Sender: TObject);
begin
  ShowLastAction(Format(sFinished, [FlowRunner.ActiveStep.Text]));
end;

procedure TForm1.FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
begin
  ShowLastAction(sRunError);
  ShowRunState;
end;

{ Run and Step while the runner can go on by itself, the three answers while it waits for a person }
procedure TForm1.ShowRunState;
var
  waits: Boolean;
begin
  waits := WaitsForPerson;
  RunButton.Enabled := not waits;
  StepButton.Enabled := not waits;
  ApproveButton.Enabled := waits;
  ReturnButton.Enabled := waits;
  RejectButton.Enabled := waits;
  if waits then
    SetLabelText(WaitText, Format(sWaiting, [FlowRunner.ActiveStep.Text]))
  else
    SetLabelText(WaitText, sNotWaiting);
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
    FlowRunner.Run;
  ShowRunState;
end;

procedure TForm1.StepButtonClick(Sender: TObject);
begin
  if FlowRunner.State in [bfrsFinished, bfrsFailed] then
    FlowRunner.Reset;
  FlowRunner.Step;
  ShowRunState;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  FlowRunner.Reset;
  ShowLastAction(sReset);
  ShowRunState;
end;

procedure TForm1.PathComboChange(Sender: TObject);
begin
  FlowRunner.ShowVisited := PathCombo.ItemIndex = PathVisited;
end;

procedure TForm1.SpeedComboChange(Sender: TObject);
begin
  FlowRunner.Interval := Speeds[SpeedCombo.ItemIndex];
end;

{ the editor gives the changed diagram back on OK; the run starts over on it }
procedure TForm1.EditorButtonClick(Sender: TObject);
begin
  ResetButtonClick(Sender);
  BloxEditor.Execute;
end;

end.
