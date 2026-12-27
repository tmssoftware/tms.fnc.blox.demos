unit UDemo;

{ TMS FNC Blox - Ask AI

  Feature: the AI functions of a diagram, the TTMSFNCBloxAI component. ExplainDiagram reads the structure of the
  diagram and TidyDiagram lays it out, both without an AI model. A change of the diagram is a list of steps
  (TTMSFNCBloxDiagramChange) in the JSON form a model answers with. With ApplyMode acamPropose it is a proposal first:
  BeginPreview shows it in the diagram, AcceptProposal makes it as one undo step and SkipProposal drops it.

  For requests in the user's own words, put a TTMSFNCAIService on the form, link it to the Service property of
  DiagramAI, give the key in its OnGetAPIKey event, for example from your own server, and call DiagramAI.Execute with
  the request. Never store a key in the form or in the source: anyone who has the application can read it. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCAICompanion, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxAI, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects, FMX.Layouts,
  FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCLooks, FMX.TMSFNCAICompanion, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxAI, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ExplainButton: TDemoButton;
    TidyButton: TDemoButton;
    ChangeCaption: TDemoLabel;
    ConnectButton: TDemoButton;
    CheckButton: TDemoButton;
    UndoButton: TDemoButton;
    KeyNote: TDemoLabel;
    AnswerCard: TDemoCard;
    AnswerCaption: TDemoLabel;
    DecideButtons: TDemoBox;
    AcceptButton: TDemoButton;
    SkipButton: TDemoButton;
    AnswerText: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    DiagramAI: TTMSFNCBloxAI;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ExplainButtonClick(Sender: TObject);
    procedure TidyButtonClick(Sender: TObject);
    procedure ConnectButtonClick(Sender: TObject);
    procedure CheckButtonClick(Sender: TObject);
    procedure AcceptButtonClick(Sender: TObject);
    procedure SkipButtonClick(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
    procedure BloxModified(Sender: TObject);
    procedure BloxUndoRedo(Sender: TObject);
    procedure DiagramAIStatusChanged(Sender: TObject);
  private
    procedure BuildOrderFlow;
    procedure Propose(const AJSON: string);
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
  KeyParts = 'parts';
  KeyShip = 'ship';

  { the prepared changes }
  ConnectChange = '{"answer":"The parts now lead to the shipment.","steps":[' +
    '{"op":"connect","from":"' + KeyParts + '","to":"' + KeyShip + '"}]}';
  CheckChange = '{"answer":"The parts are checked before the order is shipped.","steps":[' +
    '{"op":"add","id":"n1","shape":"Flowchart/Action","text":"Check the parts"},' +
    '{"op":"connect","from":"' + KeyParts + '","to":"n1"},' +
    '{"op":"connect","from":"n1","to":"' + KeyShip + '"}]}';

  { the link points of a flowchart block }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;

resourcestring
  sYes = 'Yes';
  sNo = 'No';
  sExplained = 'Explained';
  sTidied = 'Laid out';
  sProposed = 'Change proposed';
  sAccepted = 'Change accepted';
  sSkipped = 'Change skipped';
  sUndone = 'Undone';
  sExplainCode = 'if DiagramAI.ExplainDiagram then' + sLineBreak + '  Memo.Text := DiagramAI.Explanation;';
  sTidyCode = 'DiagramAI.TidyDiagram;';
  sChangeCode = 'if Change.Parse(JSON, Error) and DiagramAI.ProposeChange(Change) then' + sLineBreak +
    '  DiagramAI.BeginPreview;' + sLineBreak + 'DiagramAI.AcceptProposal;';

procedure TForm1.FormCreate(Sender: TObject);
begin
  { the lines the AI adds are the ones the control draws: with an arrow }
  Blox.Presenter.ConnectionLineId := TTMSFNCBloxDFDDataFlowLine.ClassName;
  BuildOrderFlow;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ChangeCaption, AnswerCaption, AnswerText]);
  ColorTexts([KeyNote], True);
  ColorCards([AnswerCard]);
end;

{ an order flow with a dead end: the ordered parts lead nowhere }
procedure TForm1.BuildOrderFlow;

  function AddStep(AClass: TTMSFNCBloxElementClass; const AKey, AText: string; ALeft, ATop: Double): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.Id := AKey;
    Result.SetBounds(ALeft, ATop, 130, 54);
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
  order, check, stock, parts, ship, done: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    order := AddStep(TTMSFNCBloxFlowTerminalBlock, 'order', 'Order in', 30, 30);
    check := AddStep(TTMSFNCBloxFlowActionBlock, 'check', 'Check stock', 30, 140);
    stock := AddStep(TTMSFNCBloxFlowDecisionBlock, 'stock', 'In stock?', 30, 250);
    parts := AddStep(TTMSFNCBloxFlowActionBlock, KeyParts, 'Order parts', 250, 250);
    ship := AddStep(TTMSFNCBloxFlowActionBlock, KeyShip, 'Ship order', 30, 360);
    done := AddStep(TTMSFNCBloxFlowTerminalBlock, 'done', 'Done', 30, 470);
    AddFlow(order, check, lpBottom, lpTop);
    AddFlow(check, stock, lpBottom, lpTop);
    AddFlow(stock, ship, lpBottom, lpTop, sYes);
    AddFlow(stock, parts, lpRight, lpLeft, sNo);
    AddFlow(ship, done, lpBottom, lpTop);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.ZoomToFit;
end;

{ ---- without a model ---- }

procedure TForm1.ExplainButtonClick(Sender: TObject);
begin
  ShowCode(sExplainCode);
  DiagramAI.ExplainDiagram;
  ShowLastAction(sExplained);
end;

procedure TForm1.TidyButtonClick(Sender: TObject);
begin
  ShowCode(sTidyCode);
  DiagramAI.TidyDiagram;
  Blox.Presenter.ZoomToFit;
  ShowLastAction(sTidied);
end;

{ ---- a change as a proposal ---- }

procedure TForm1.ConnectButtonClick(Sender: TObject);
begin
  Propose(ConnectChange);
end;

procedure TForm1.CheckButtonClick(Sender: TObject);
begin
  Propose(CheckChange);
end;

procedure TForm1.Propose(const AJSON: string);
var
  change: TTMSFNCBloxDiagramChange;
  err: string;
begin
  ShowCode(sChangeCode);
  change := TTMSFNCBloxDiagramChange.Create;
  if not change.Parse(AJSON, err) then
  begin
    change.Free;
    Exit;
  end;
  { DiagramAI checks the steps against the diagram and frees the change }
  if DiagramAI.ProposeChange(change) then
  begin
    DiagramAI.BeginPreview;
    Blox.Presenter.ZoomToFit;
    ShowLastAction(sProposed);
  end;
end;

procedure TForm1.AcceptButtonClick(Sender: TObject);
begin
  DiagramAI.AcceptProposal;
  Blox.Presenter.ZoomToFit;
  { a diagram that changed during the preview drops the proposal: the answer says so }
  if DiagramAI.CanUndoChange then
    ShowLastAction(sAccepted);
end;

procedure TForm1.SkipButtonClick(Sender: TObject);
begin
  DiagramAI.SkipProposal;
  Blox.Presenter.ZoomToFit;
  ShowLastAction(sSkipped);
end;

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  if not DiagramAI.Undo then
    Exit;
  Blox.Presenter.ZoomToFit;
  ShowLastAction(sUndone);
end;

{ the undo button takes back the last accepted change, until the diagram changes after it }
procedure TForm1.BloxModified(Sender: TObject);
begin
  if not (csDestroying in ComponentState) then
    UndoButton.Enabled := False;
end;

procedure TForm1.BloxUndoRedo(Sender: TObject);
begin
  UndoButton.Enabled := not DiagramAI.ChangeProposed and DiagramAI.CanUndoChange;
end;

{ every answer, proposal and failure comes here }
procedure TForm1.DiagramAIStatusChanged(Sender: TObject);
var
  proposed: Boolean;
  text: string;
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
  BloxUndoRedo(Blox);
end;

end.
