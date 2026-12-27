unit UDemo;

{ TMS FNC Blox - Flow Runner

  The flow runner (TTMSFNCBloxFlowRunner) walks a flowchart: Run on a timer, Step one step at a time. It marks the
  active step and the steps it visited over the diagram, which it does not change. At a decision OnStep pauses it until
  the user chooses Yes or No; OnDecision then gives the answer, and the runner follows the line with that text. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxFlowRunner, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxFlowRunner, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxFlowRunner, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    RunRow: TDemoBox;
    RunButton: TDemoButton;
    StepButton: TDemoButton;
    ResetButton: TDemoButton;
    DecisionCaption: TDemoLabel;
    AnswerRow: TDemoBox;
    YesButton: TDemoButton;
    NoButton: TDemoButton;
    SpeedCaption: TDemoLabel;
    SpeedCombo: TDemoComboBox;
    VisitedRow: TDemoBox;
    VisitedCheck: TCheckBox;
    VisitedLabel: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    FlowRunner: TTMSFNCBloxFlowRunner;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure RunButtonClick(Sender: TObject);
    procedure StepButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure AnswerButtonClick(Sender: TObject);
    procedure SpeedComboChange(Sender: TObject);
    procedure VisitedCheckChange(Sender: TObject);
    procedure VisitedLabelClick(Sender: TObject);
    procedure FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
    procedure FlowRunnerDecision(Sender: TObject; AStep: TTMSFNCBloxBlock; var AAnswer: string;
      var ABranch: TTMSFNCBloxLine);
    procedure FlowRunnerFinish(Sender: TObject);
    procedure FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
  private
    { the answer of the user: the text of the line to follow }
    FAnswer: string;
    { the runner ran on its timer when it came to the decision: the answer lets it run on }
    FRunOn: Boolean;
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
  {$IFDEF VCL}
  VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD;
  {$ENDIF}
  {$IFDEF FMX}
  FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD;
  {$ENDIF}
  {$IFDEF WEBLIB}
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD;
  {$ENDIF}

const
  { the milliseconds per step of the items of SpeedCombo }
  Speeds: array[0..2] of Integer = (500, 1000, 2000);
  { the link points of a flowchart block: the middle of its top, bottom, left and right side }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;

resourcestring
  sYes = 'Yes';
  sNo = 'No';
  sRun = 'Run';
  sPause = 'Pause';
  sWaits = 'Waits at %s';
  sReset = 'Back to the start';
  sFinished = 'Finished';
  sNoWay = 'Stopped: there is no line to follow';
  sCode = 'FlowRunner.Interval := %d;' + sLineBreak + 'FlowRunner.Run;' + sLineBreak +
    '// the event OnDecision: the text of the line to follow' + sLineBreak + 'AAnswer := FAnswer;';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildFlow;
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([DecisionCaption, SpeedCaption, VisitedLabel]);
end;

procedure TForm1.BuildFlow;

  function AddStep(AClass: TTMSFNCBloxElementClass; const AText: string;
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
  request, budget, approved, order, back, done: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    request := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Request', 15, 40, 110, 44);
    budget := AddStep(TTMSFNCBloxFlowActionBlock, 'Check budget', 170, 40, 130, 44);
    approved := AddStep(TTMSFNCBloxFlowDecisionBlock, 'Approved?', 345, 20, 130, 84);
    order := AddStep(TTMSFNCBloxFlowActionBlock, 'Order it', 530, 40, 120, 44);
    back := AddStep(TTMSFNCBloxFlowActionBlock, 'Send back', 345, 200, 130, 44);
    done := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Done', 535, 200, 110, 44);
    AddFlow(request, budget, lpRight, lpLeft);
    AddFlow(budget, approved, lpRight, lpLeft);
    AddFlow(approved, order, lpRight, lpLeft, sYes);
    AddFlow(approved, back, lpBottom, lpTop, sNo);
    AddFlow(order, done, lpBottom, lpTop);
    AddFlow(back, done, lpRight, lpLeft);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

{ a decision waits for the user }
procedure TForm1.FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
begin
  if AKind = bfskDecision then
  begin
    FRunOn := FlowRunner.State = bfrsRunning;
    FlowRunner.Pause;
    ShowLastAction(Format(sWaits, [AStep.Text]));
  end
  else
    ShowLastAction(AStep.Text);
  ShowRunState;
end;

procedure TForm1.FlowRunnerDecision(Sender: TObject; AStep: TTMSFNCBloxBlock; var AAnswer: string;
  var ABranch: TTMSFNCBloxLine);
begin
  AAnswer := FAnswer;
end;

procedure TForm1.FlowRunnerFinish(Sender: TObject);
begin
  ShowLastAction(sFinished);
end;

procedure TForm1.FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
begin
  ShowLastAction(sNoWay);
  ShowRunState;
end;

procedure TForm1.AnswerButtonClick(Sender: TObject);
begin
  if Sender = YesButton then
    FAnswer := sYes
  else
    FAnswer := sNo;
  if FRunOn then
    FlowRunner.Run
  else
    FlowRunner.Step;
end;

{ Yes and No while the runner waits at a decision, Run and Step while it can go on by itself }
procedure TForm1.ShowRunState;
var
  waits: Boolean;
begin
  waits := (FlowRunner.State = bfrsPaused) and (FlowRunner.ActiveKind = bfskDecision);
  YesButton.Enabled := waits;
  NoButton.Enabled := waits;
  RunButton.Enabled := not waits;
  StepButton.Enabled := not waits;
  if FlowRunner.State = bfrsRunning then
    RunButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := sPause
  else
    RunButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := sRun;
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
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  FlowRunner.Reset;
  ShowLastAction(sReset);
  ShowRunState;
end;

procedure TForm1.SpeedComboChange(Sender: TObject);
begin
  FlowRunner.Interval := Speeds[SpeedCombo.ItemIndex];
  ShowCode(Format(sCode, [FlowRunner.Interval]));
end;

procedure TForm1.VisitedCheckChange(Sender: TObject);
begin
  FlowRunner.ShowVisited := VisitedCheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure TForm1.VisitedLabelClick(Sender: TObject);
begin
  VisitedCheck.{$IFDEF FMX}IsChecked := not VisitedCheck.IsChecked{$ELSE}Checked := not VisitedCheck.Checked{$ENDIF};
  VisitedCheckChange(Sender);
end;

end.
