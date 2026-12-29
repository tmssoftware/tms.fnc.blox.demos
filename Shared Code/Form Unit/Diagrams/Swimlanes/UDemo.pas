unit UDemo;

{ TMS FNC Blox - Swimlanes

  Feature: a process in lanes (TTMSFNCBloxSwimlaneBlock) with the BPMN shapes. What lies on a lane moves with it when
  the lane gets another place. The lanes run as rows or as columns; the shapes keep their place when the direction
  changes, so this demo turns them with the lanes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxShapesBPMN, VCL.TMSFNCBloxShapesLanes, VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxShapesBPMN, FMX.TMSFNCBloxShapesLanes, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxShapesBPMN, WEBLib.TMSFNCBloxShapesLanes, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  { a line between two shapes, kept while it is drawn anew }
  TShapeLine = record
    Source, Target: TTMSFNCBloxElement;
    Text: string;
    LineClass: TTMSFNCBloxLineClass;
  end;

  TForm1 = class(TDemoFrameForm)
    OrientationCaption: TDemoLabel;
    OrientationCombo: TDemoComboBox;
    LaneCaption: TDemoLabel;
    LaneCombo: TDemoComboBox;
    LaneEdit: TEdit;
    RenameButton: TDemoButton;
    MoveRow: TDemoBox;
    BeforeButton: TDemoButton;
    AfterButton: TDemoButton;
    AddButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure OrientationComboChange(Sender: TObject);
    procedure LaneComboChange(Sender: TObject);
    procedure RenameButtonClick(Sender: TObject);
    procedure BeforeButtonClick(Sender: TObject);
    procedure AfterButtonClick(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure BloxModified(Sender: TObject);
  private
    { True while the code fills the lane combo box or turns the lanes }
    FSyncing: Boolean;
    procedure BuildProcess;
    function Pool: TTMSFNCBloxSwimlaneBlock;
    procedure Reconnect;
    procedure ShowLanes(ASelected: Integer);
    procedure MoveLane(ADelta: Integer);
    procedure TurnShapes(APool: TTMSFNCBloxSwimlaneBlock; AScale: Double);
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
  LaneSize = 140;
  { the lanes as columns are shorter, so that the process fits the window }
  ColumnLength = 0.7;

resourcestring
  sCustomer = 'Customer';
  sSales = 'Sales';
  sWarehouse = 'Warehouse';
  sNewLane = 'Lane %d';
  sStart = 'Move a lane: its shapes go with it';
  sTurned = 'The lanes run as %s';
  sMoved = '%s moved';
  sRenamed = 'Lane renamed to %s';
  sAdded = '%s added';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildProcess;
  ShowLanes(0);
  ShowLastAction(sStart);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([OrientationCaption, LaneCaption]);
end;

{ an order: the customer places it, sales checks it, the warehouse ships it }
procedure TForm1.BuildProcess;
var
  lanes: TTMSFNCBloxSwimlaneBlock;
  start, place, check, stock, pack, done: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    lanes := TTMSFNCBloxSwimlaneBlock(Blox.AddBlock('', 20, 20, 760, 3 * LaneSize, TTMSFNCBloxSwimlaneBlock));
    lanes.Lanes.Clear;
    lanes.Lanes.AddLane(sCustomer, LaneSize);
    lanes.Lanes.AddLane(sSales, LaneSize);
    lanes.Lanes.AddLane(sWarehouse, LaneSize);
    start := Blox.AddBlock('', 90, 66, 48, 48, TTMSFNCBloxBPMNStartEvent);
    place := Blox.AddBlock('Place order', 180, 60, 120, 60, TTMSFNCBloxBPMNUserTaskBlock);
    check := Blox.AddBlock('Check order', 280, 200, 120, 60, TTMSFNCBloxBPMNTaskBlock);
    stock := Blox.AddBlock('', 460, 200, 60, 60, TTMSFNCBloxBPMNExclusiveGateway);
    pack := Blox.AddBlock('Pick and pack', 560, 340, 120, 60, TTMSFNCBloxBPMNTaskBlock);
    done := Blox.AddBlock('', 715, 346, 48, 48, TTMSFNCBloxBPMNEndEvent);
    Blox.Connect(start, place);
    Blox.Connect(place, check);
    Blox.Connect(check, stock);
    Blox.Connect(stock, pack, 'Yes');
    Blox.Connect(pack, done);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

{ the pool of the diagram; nil when the user deleted it }
function TForm1.Pool: TTMSFNCBloxSwimlaneBlock;
var
  I: Integer;
begin
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxSwimlaneBlock then
      Exit(TTMSFNCBloxSwimlaneBlock(Blox.Blox.Elements[I]));
  Result := nil;
end;

{ lines hold on to the sides they were connected to: after shapes moved, those between two shapes are drawn anew
  between the nearest sides. Called inside an action of the undo history, so that one undo takes all of it back }
procedure TForm1.Reconnect;
var
  lines: array of TShapeLine;
  line: TTMSFNCBloxLine;
  I, n: Integer;
begin
  Blox.Presenter.UnselectAll;
  SetLength(lines, Blox.Blox.ElementCount);
  n := 0;
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxLine then
    begin
      line := TTMSFNCBloxLine(Blox.Blox.Elements[I]);
      if Assigned(line.SourceLinkPoint.AnchorLink) and Assigned(line.TargetLinkPoint.AnchorLink) then
      begin
        lines[n].Source := TTMSFNCBloxElement(line.SourceLinkPoint.AnchorLink.Element);
        lines[n].Target := TTMSFNCBloxElement(line.TargetLinkPoint.AnchorLink.Element);
        lines[n].Text := line.Text;
        lines[n].LineClass := TTMSFNCBloxLineClass(line.ClassType);
        Inc(n);
        Blox.Presenter.AddSelected(line);
      end;
    end;
  Blox.Presenter.DeleteSelecteds;
  for I := 0 to n - 1 do
    Blox.Connect(lines[I].Source, lines[I].Target, lines[I].Text, lines[I].LineClass);
end;

{ fills the lane combo box from the pool; without a pool or lanes there is nothing to do with the buttons }
procedure TForm1.ShowLanes(ASelected: Integer);
var
  lanes: TTMSFNCBloxSwimlaneBlock;
  I: Integer;
  any: Boolean;
begin
  lanes := Pool;
  any := Assigned(lanes) and (lanes.Lanes.Count > 0);
  RenameButton.Enabled := any;
  BeforeButton.Enabled := any;
  AfterButton.Enabled := any;
  AddButton.Enabled := Assigned(lanes);
  OrientationCombo.Enabled := Assigned(lanes);
  FSyncing := True;
  try
    if Assigned(lanes) then
      OrientationCombo.ItemIndex := Ord(lanes.Orientation);
    LaneCombo.Items.Clear;
    LaneEdit.Text := '';
    if not any then
      Exit;
    for I := 0 to lanes.Lanes.Count - 1 do
      LaneCombo.Items.Add(lanes.Lanes[I].Title);
    if (ASelected < 0) or (ASelected >= lanes.Lanes.Count) then
      ASelected := 0;
    LaneCombo.ItemIndex := ASelected;
    LaneEdit.Text := lanes.Lanes[ASelected].Title;
  finally
    FSyncing := False;
  end;
end;

{ lanes or the pool changed, deleted or brought back }
procedure TForm1.BloxModified(Sender: TObject);
begin
  if not FSyncing then
    ShowLanes(LaneCombo.ItemIndex);
end;

procedure TForm1.LaneComboChange(Sender: TObject);
begin
  if not FSyncing and (LaneCombo.ItemIndex >= 0) then
    ShowLanes(LaneCombo.ItemIndex);
end;

{ every shape on the lanes goes to the place that has its row and column swapped; AScale is how much longer or
  shorter the lanes get }
procedure TForm1.TurnShapes(APool: TTMSFNCBloxSwimlaneBlock; AScale: Double);
var
  shapes: TList;
  I: Integer;
  b: TTMSFNCBloxBlock;
  x, y, along, across: Double;
begin
  shapes := TList.Create;
  try
    APool.GetShapes(shapes);
    for I := 0 to shapes.Count - 1 do
      if TObject(shapes[I]) is TTMSFNCBloxBlock then
      begin
        b := TTMSFNCBloxBlock(shapes[I]);
        if APool.Orientation = loRows then
        begin
          along := b.Left + b.Width / 2 - APool.Left;
          across := b.Top + b.Height / 2 - APool.Top;
          x := APool.Left + across;
          y := APool.Top + along * AScale;
        end
        else
        begin
          along := b.Top + b.Height / 2 - APool.Top;
          across := b.Left + b.Width / 2 - APool.Left;
          x := APool.Left + along * AScale;
          y := APool.Top + across;
        end;
        b.Left := x - b.Width / 2;
        b.Top := y - b.Height / 2;
      end;
  finally
    shapes.Free;
  end;
end;

procedure TForm1.OrientationComboChange(Sender: TObject);
var
  lanes: TTMSFNCBloxSwimlaneBlock;
  scale: Double;
begin
  lanes := Pool;
  if FSyncing or not Assigned(lanes) or (Ord(lanes.Orientation) = OrientationCombo.ItemIndex) then
    Exit;
  if lanes.Orientation = loRows then
    scale := ColumnLength
  else
    scale := 1 / ColumnLength;
  FSyncing := True;
  Blox.Presenter.UndoStack.BeginAction;
  try
    Blox.Presenter.UndoStack.Touch(lanes);
    TurnShapes(lanes, scale);
    lanes.Orientation := TTMSFNCBloxLaneOrientation(OrientationCombo.ItemIndex);
    if lanes.Orientation = loRows then
      lanes.Width := lanes.Width * scale
    else
      lanes.Height := lanes.Height * scale;
    Reconnect;
  finally
    Blox.Presenter.UndoStack.EndAction('turn lanes');
    FSyncing := False;
  end;
  Blox.Presenter.ZoomToFit;
  ShowLastAction(Format(sTurned, [LowerCase(OrientationCombo.Items[OrientationCombo.ItemIndex])]));
end;

procedure TForm1.RenameButtonClick(Sender: TObject);
var
  lanes: TTMSFNCBloxSwimlaneBlock;
  I: Integer;
begin
  lanes := Pool;
  I := LaneCombo.ItemIndex;
  if not Assigned(lanes) or (I < 0) or (I >= lanes.Lanes.Count) then
    Exit;
  lanes.Lanes[I].Title := LaneEdit.Text;
  Blox.Presenter.PushUndoStack('rename lane');
  ShowLanes(I);
  ShowLastAction(Format(sRenamed, [LaneEdit.Text]));
end;

{ the lane takes its shapes along }
procedure TForm1.MoveLane(ADelta: Integer);
var
  lanes: TTMSFNCBloxSwimlaneBlock;
  I: Integer;
begin
  lanes := Pool;
  I := LaneCombo.ItemIndex;
  if not Assigned(lanes) or (I < 0) or (I + ADelta < 0) or (I + ADelta >= lanes.Lanes.Count) then
    Exit;
  Blox.Presenter.UndoStack.BeginAction;
  try
    Blox.Presenter.UndoStack.Touch(lanes);
    lanes.Lanes[I].Index := I + ADelta;
    Reconnect;
  finally
    Blox.Presenter.UndoStack.EndAction('move lane');
  end;
  ShowLanes(I + ADelta);
  ShowLastAction(Format(sMoved, [lanes.Lanes[I + ADelta].Title]));
end;

procedure TForm1.BeforeButtonClick(Sender: TObject);
begin
  MoveLane(-1);
end;

procedure TForm1.AfterButtonClick(Sender: TObject);
begin
  MoveLane(1);
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  lanes: TTMSFNCBloxSwimlaneBlock;
  lane: TTMSFNCBloxLane;
begin
  lanes := Pool;
  if not Assigned(lanes) then
    Exit;
  lane := lanes.Lanes.AddLane(Format(sNewLane, [lanes.Lanes.Count + 1]), LaneSize);
  Blox.Presenter.PushUndoStack('add lane');
  ShowLanes(lane.Index);
  Blox.Presenter.ZoomToFit;
  ShowLastAction(Format(sAdded, [lane.Title]));
end;

end.
