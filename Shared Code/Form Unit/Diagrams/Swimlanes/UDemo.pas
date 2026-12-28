unit UDemo;

{ TMS FNC Blox - Swimlanes

  Feature: a process in lanes (TTMSFNCBloxSwimlaneBlock) with the BPMN shapes. What lies on a lane moves with it when
  the lane gets another place. The lanes run as rows or as columns; the shapes keep their place when the direction
  changes, so this demo turns them with the lanes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxShapesBPMN, VCL.TMSFNCBloxShapesLanes, VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxShapesBPMN, FMX.TMSFNCBloxShapesLanes, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxShapesBPMN, WEBLib.TMSFNCBloxShapesLanes, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  { a step of the process: the shape it comes from and the one it goes to }
  TStep = record
    Source, Target: TTMSFNCBloxBlock;
    Text: string;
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
  private
    FPool: TTMSFNCBloxSwimlaneBlock;
    { True while the code fills the lane combo box }
    FSyncing: Boolean;
    FSteps: array of TStep;
    procedure BuildProcess;
    procedure ConnectSteps;
    procedure ShowLanes(ASelected: Integer);
    procedure MoveLane(ADelta: Integer);
    procedure TurnShapes(AScale: Double);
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
  start, place, check, stock, pack, done: TTMSFNCBloxBlock;

  procedure AddStep(ASource, ATarget: TTMSFNCBloxBlock; const AText: string = '');
  begin
    SetLength(FSteps, Length(FSteps) + 1);
    FSteps[High(FSteps)].Source := ASource;
    FSteps[High(FSteps)].Target := ATarget;
    FSteps[High(FSteps)].Text := AText;
  end;

begin
  Blox.BeginUpdate;
  try
    FPool := TTMSFNCBloxSwimlaneBlock(Blox.AddBlock('', 20, 20, 760, 3 * LaneSize, TTMSFNCBloxSwimlaneBlock));
    FPool.Lanes.Clear;
    FPool.Lanes.AddLane(sCustomer, LaneSize);
    FPool.Lanes.AddLane(sSales, LaneSize);
    FPool.Lanes.AddLane(sWarehouse, LaneSize);
    start := Blox.AddBlock('', 90, 66, 48, 48, TTMSFNCBloxBPMNStartEvent);
    place := Blox.AddBlock('Place order', 180, 60, 120, 60, TTMSFNCBloxBPMNUserTaskBlock);
    check := Blox.AddBlock('Check order', 280, 200, 120, 60, TTMSFNCBloxBPMNTaskBlock);
    stock := Blox.AddBlock('', 460, 200, 60, 60, TTMSFNCBloxBPMNExclusiveGateway);
    pack := Blox.AddBlock('Pick and pack', 560, 340, 120, 60, TTMSFNCBloxBPMNTaskBlock);
    done := Blox.AddBlock('', 715, 346, 48, 48, TTMSFNCBloxBPMNEndEvent);
    AddStep(start, place);
    AddStep(place, check);
    AddStep(check, stock);
    AddStep(stock, pack, 'Yes');
    AddStep(pack, done);
    ConnectSteps;
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

{ lines hold on to the sides they were connected to: after shapes moved, they are drawn anew between the nearest ones }
procedure TForm1.ConnectSteps;
var
  I: Integer;
begin
  Blox.Presenter.UnselectAll;
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxLine then
      Blox.Presenter.AddSelected(Blox.Blox.Elements[I]);
  Blox.Presenter.DeleteSelecteds;
  for I := 0 to High(FSteps) do
    Blox.Connect(FSteps[I].Source, FSteps[I].Target, FSteps[I].Text);
end;

procedure TForm1.ShowLanes(ASelected: Integer);
var
  I: Integer;
begin
  FSyncing := True;
  try
    LaneCombo.Items.Clear;
    for I := 0 to FPool.Lanes.Count - 1 do
      LaneCombo.Items.Add(FPool.Lanes[I].Title);
    LaneCombo.ItemIndex := ASelected;
    LaneEdit.Text := FPool.Lanes[ASelected].Title;
  finally
    FSyncing := False;
  end;
end;

procedure TForm1.LaneComboChange(Sender: TObject);
begin
  if not FSyncing and (LaneCombo.ItemIndex >= 0) then
    ShowLanes(LaneCombo.ItemIndex);
end;

{ every shape on the lanes goes to the place that has its row and column swapped; AScale is how much longer or
  shorter the lanes get }
procedure TForm1.TurnShapes(AScale: Double);
var
  shapes: TList;
  I: Integer;
  b: TTMSFNCBloxBlock;
  x, y, along, across: Double;
begin
  shapes := TList.Create;
  try
    FPool.GetShapes(shapes);
    for I := 0 to shapes.Count - 1 do
      if TObject(shapes[I]) is TTMSFNCBloxBlock then
      begin
        b := TTMSFNCBloxBlock(shapes[I]);
        if FPool.Orientation = loRows then
        begin
          along := b.Left + b.Width / 2 - FPool.Left;
          across := b.Top + b.Height / 2 - FPool.Top;
          x := FPool.Left + across;
          y := FPool.Top + along * AScale;
        end
        else
        begin
          along := b.Top + b.Height / 2 - FPool.Top;
          across := b.Left + b.Width / 2 - FPool.Left;
          x := FPool.Left + along * AScale;
          y := FPool.Top + across;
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
  scale: Double;
begin
  if Ord(FPool.Orientation) = OrientationCombo.ItemIndex then
    Exit;
  if FPool.Orientation = loRows then
    scale := ColumnLength
  else
    scale := 1 / ColumnLength;
  TurnShapes(scale);
  FPool.Orientation := TTMSFNCBloxLaneOrientation(OrientationCombo.ItemIndex);
  if FPool.Orientation = loRows then
    FPool.Width := FPool.Width * scale
  else
    FPool.Height := FPool.Height * scale;
  ConnectSteps;
  Blox.Presenter.ZoomToFit;
  ShowLastAction(Format(sTurned, [LowerCase(OrientationCombo.Items[OrientationCombo.ItemIndex])]));
end;

procedure TForm1.RenameButtonClick(Sender: TObject);
var
  i: Integer;
begin
  i := LaneCombo.ItemIndex;
  FPool.Lanes[i].Title := LaneEdit.Text;
  ShowLanes(i);
  ShowLastAction(Format(sRenamed, [LaneEdit.Text]));
end;

{ the lane takes its shapes along }
procedure TForm1.MoveLane(ADelta: Integer);
var
  i: Integer;
begin
  i := LaneCombo.ItemIndex;
  if (i + ADelta < 0) or (i + ADelta >= FPool.Lanes.Count) then
    Exit;
  FPool.Lanes[i].Index := i + ADelta;
  ConnectSteps;
  ShowLanes(i + ADelta);
  ShowLastAction(Format(sMoved, [FPool.Lanes[i + ADelta].Title]));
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
  lane: TTMSFNCBloxLane;
begin
  lane := FPool.Lanes.AddLane(Format(sNewLane, [FPool.Lanes.Count + 1]), LaneSize);
  ShowLanes(lane.Index);
  Blox.Presenter.ZoomToFit;
  ShowLastAction(Format(sAdded, [lane.Title]));
end;

end.
