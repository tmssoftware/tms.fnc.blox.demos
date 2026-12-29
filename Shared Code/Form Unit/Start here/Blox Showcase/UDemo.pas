unit UDemo;

{ TMS FNC Blox - Blox Showcase

  The tour of Blox in four tabs on one TTMSFNCBloxControl: a flow runner that walks an order flow, an org chart drawn
  from a dataset by a database adapter, 5,000 shapes with an overview, and the diagram editor with automatic layout.
  All components are linked to the diagram in the designer. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.DateUtils, Data.DB, Datasnap.DBClient, VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxNavigator,
  VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxFlowRunner, VCL.TMSFNCBloxDatabaseAdapter, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, System.DateUtils, Data.DB, Datasnap.DBClient,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxNavigator, FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxFlowRunner,
  FMX.TMSFNCBloxDatabaseAdapter, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  DateUtils, DB, WEBLib.CDS, WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxNavigator, WEBLib.TMSFNCBloxEditor, WEBLib.TMSFNCBloxFlowRunner, WEBLib.TMSFNCBloxDatabaseAdapter,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxLayout,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TourCaption: TDemoLabel;
    TabRow: TDemoBox;
    LiveButton: TDemoButton;
    DataButton: TDemoButton;
    LargeButton: TDemoButton;
    EditButton: TDemoButton;
    OverviewRow: TDemoBox;
    OverviewCheck: TCheckBox;
    OverviewLabel: TDemoLabel;
    LiveBox: TDemoBox;
    ThemeColorsRow: TDemoBox;
    ThemeColorsCheck: TCheckBox;
    ThemeColorsLabel: TDemoLabel;
    RunRow: TDemoBox;
    RunButton: TDemoButton;
    StepButton: TDemoButton;
    LiveNote: TDemoLabel;
    DataBox: TDemoBox;
    AddButton: TDemoButton;
    DataNote: TDemoLabel;
    LargeBox: TDemoBox;
    FitButton: TDemoButton;
    ActualSizeButton: TDemoButton;
    LargeNote: TDemoLabel;
    EditBox: TDemoBox;
    EditorButton: TDemoButton;
    LayoutCaption: TDemoLabel;
    LayoutCombo: TDemoComboBox;
    EditNote: TDemoLabel;
    DiagramBox: TDemoBox;
    Blox: TTMSFNCBloxControl;
    Navigator: TTMSFNCBloxNavigator;
    BloxEditor: TTMSFNCBloxEditor;
    FlowRunner: TTMSFNCBloxFlowRunner;
    PeopleAdapter: TTMSFNCBloxDatabaseAdapter;
    People: TClientDataSet;
    PeopleSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure TabButtonClick(Sender: TObject);
    procedure OverviewCheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ThemeColorsCheckChange(Sender: TObject);
    procedure RunButtonClick(Sender: TObject);
    procedure StepButtonClick(Sender: TObject);
    procedure FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
    procedure FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
    procedure FlowRunnerFinish(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure FitButtonClick(Sender: TObject);
    procedure ActualSizeButtonClick(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
    procedure LayoutComboChange(Sender: TObject);
    procedure BloxUndoRedo(Sender: TObject);
  private
    procedure ShowTab(ATab: Integer);
    procedure ShowRunState;
    procedure ColorOrderFlow;
    procedure BuildLargeDiagram;
    procedure FillPeople;
    procedure AddPerson(AId, AManager: Integer; const AName: string);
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
  {$IFNDEF WEBLIB}{$IFDEF MSWINDOWS}MidasLib,{$ENDIF}{$ENDIF} // links midas into the program
  {$IFDEF FMX}FMX.TMSFNCBloxTemplates, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD{$ENDIF}
  {$IFDEF VCL}VCL.TMSFNCBloxTemplates, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD{$ENDIF}
  {$IFDEF WEBLIB}WEBLib.TMSFNCBloxTemplates, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD{$ENDIF};

const
  { the tabs: the Tag of their buttons }
  TabLive = 0;
  TabData = 1;
  TabLarge = 2;
  TabEdit = 3;
  TabCode: array[TabLive..TabEdit] of string = (
    'TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, dtFlowchart);' + sLineBreak +
    'FlowRunner.DefaultAnswer := ''Yes''; // at a decision' + sLineBreak +
    'FlowRunner.Run;',
    'PeopleAdapter.DataOptions.KeyField := ''Id'';' + sLineBreak +
    'PeopleAdapter.DataOptions.ParentField := ''ManagerId'';' + sLineBreak +
    'PeopleAdapter.Active := True;',
    'Blox.BeginUpdate; // one repaint for all shapes' + sLineBreak +
    'Blox.Blox.Add(Shape);' + sLineBreak +
    'Blox.EndUpdate;',
    'BloxEditor.Execute; // edits a copy, OK writes it back' + sLineBreak +
    'Blox.Layout.Direction := ldRight;' + sLineBreak +
    'Blox.ApplyLayout; // one undo step');
  { the large diagram: shapes in a grid, each linked to the next one in its row }
  LargeCount = 5000;
  LargeColumns = 70;
  FitMargin = 24;

resourcestring
  sLive = 'Press Run or Step';
  sData = '%d employees from the dataset';
  sLarge = '%d shapes and %d lines in %d ms';
  sEdit = 'Open the editor, or draw here';
  sAdded = '%s added to the dataset';
  sNewPerson = 'New employee %d';
  sStep = 'At %s';
  sDone = 'The flow is done';
  sStopped = 'The flow has no way on from here';
  sLaidOut = 'Laid out: Ctrl+Z takes it back';
  sRun = 'Run';
  sPause = 'Pause';

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillPeople;
  ShowTab(TabLive);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([TourCaption, OverviewLabel, ThemeColorsLabel, LayoutCaption]);
  ColorTexts([LiveNote, DataNote, LargeNote, EditNote], True);
end;

procedure TForm1.TabButtonClick(Sender: TObject);
begin
  ShowTab((Sender as TComponent).Tag);
end;

{ the settings, the code and the diagram of a tab; the button of the tab shown is disabled }
procedure TForm1.ShowTab(ATab: Integer);
begin
  LiveButton.Enabled := ATab <> TabLive;
  DataButton.Enabled := ATab <> TabData;
  LargeButton.Enabled := ATab <> TabLarge;
  EditButton.Enabled := ATab <> TabEdit;
  LiveBox.Visible := ATab = TabLive;
  DataBox.Visible := ATab = TabData;
  LargeBox.Visible := ATab = TabLarge;
  EditBox.Visible := ATab = TabEdit;
  ShowCode(TabCode[ATab]);

  FlowRunner.Reset;
  ShowRunState;
  PeopleAdapter.Active := False;
  Blox.Layout.Direction := ldDown;
  LayoutCombo.ItemIndex := 0;
  case ATab of
    TabData:
    begin
      Blox.Blox.Clear;
      Blox.Layout.Kind := blkOrgChart;
      PeopleAdapter.Active := True;
      Blox.Presenter.ZoomMoveToFit(FitMargin);
      ShowLastAction(Format(sData, [People.RecordCount]));
    end;
    TabLarge:
    begin
      BuildLargeDiagram;
      Blox.Presenter.ZoomToFit;
    end;
  else
    { an order flow that comes with Blox }
    TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, dtFlowchart);
    Blox.Layout.Kind := blkLayered;
    Blox.Zoom := 1;
    if ATab = TabLive then
    begin
      ColorOrderFlow;
      ShowLastAction(sLive);
    end
    else
      ShowLastAction(sEdit);
  end;
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.OverviewCheckChange(Sender: TObject);
begin
  Navigator.Visible := IsOn(OverviewCheck);
end;

{ the text beside a check box switches it too }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  { on WEB a change in code gives no event }
  if Sender = OverviewLabel then
    OverviewCheckChange(ToggleCheck(Sender))
  else
    ThemeColorsCheckChange(ToggleCheck(Sender));
end;

{ colors of their own stay under every theme; white and black, the defaults, take the colors of the theme }
procedure TForm1.ColorOrderFlow;
var
  I: Integer;
  b: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    for I := 0 to Blox.Blox.BlockCount - 1 do
    begin
      b := Blox.Blox.Blocks[I];
      if IsOn(ThemeColorsCheck) then
      begin
        b.FillColor := gcWhite;
        b.TextColor := gcBlack;
      end
      else
      begin
        b.FillColor := gcLightskyblue;
        b.TextColor := gcMidnightblue;
      end;
    end;
  finally
    Blox.EndUpdate;
  end;
end;

procedure TForm1.ThemeColorsCheckChange(Sender: TObject);
begin
  ColorOrderFlow;
end;

{ an undo brings a shape back with the colors it had then }
procedure TForm1.BloxUndoRedo(Sender: TObject);
begin
  if LiveBox.Visible then
    ColorOrderFlow;
end;

procedure TForm1.ShowRunState;
var
  s: string;
begin
  if FlowRunner.State = bfrsRunning then
    s := sPause
  else
    s := sRun;
  RunButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := s;
end;

procedure TForm1.RunButtonClick(Sender: TObject);
begin
  if FlowRunner.State = bfrsRunning then
    FlowRunner.Pause
  else
  begin
    if FlowRunner.State in [bfrsFinished, bfrsFailed] then
      FlowRunner.Reset;
    FlowRunner.Run;
  end;
  ShowRunState;
end;

procedure TForm1.StepButtonClick(Sender: TObject);
begin
  if FlowRunner.State in [bfrsFinished, bfrsFailed] then
    FlowRunner.Reset;
  FlowRunner.Step;
  ShowRunState;
end;

procedure TForm1.FlowRunnerStep(Sender: TObject; AStep: TTMSFNCBloxBlock; AKind: TTMSFNCBloxFlowStepKind);
begin
  ShowLastAction(Format(sStep, [AStep.Text]));
end;

procedure TForm1.FlowRunnerError(Sender: TObject; AStep: TTMSFNCBloxBlock; AError: TTMSFNCBloxFlowError);
begin
  ShowLastAction(sStopped);
  ShowRunState;
end;

procedure TForm1.FlowRunnerFinish(Sender: TObject);
begin
  ShowLastAction(sDone);
  ShowRunState;
end;

{ the people of the org chart: the number of the person and of the manager }
procedure TForm1.FillPeople;
begin
  People.FieldDefs.Add('Id', ftInteger);
  People.FieldDefs.Add('ManagerId', ftInteger);
  People.FieldDefs.Add('Name', ftString, 40);
  People.CreateDataSet;
  { TMS WEB Core does not open it with CreateDataSet }
  People.Open;
  AddPerson(1, 0, 'Emma Peeters');
  AddPerson(2, 1, 'Lucas Janssens');
  AddPerson(3, 1, 'Olivia Maes');
  AddPerson(4, 1, 'Noah Jacobs');
  AddPerson(5, 2, 'Mila Wouters');
  AddPerson(6, 3, 'Elena Goossens');
  AddPerson(7, 4, 'Victor Lambert');
end;

procedure TForm1.AddPerson(AId, AManager: Integer; const AName: string);
begin
  People.Append;
  People.FieldByName('Id').AsInteger := AId;
  if AManager > 0 then
    People.FieldByName('ManagerId').AsInteger := AManager;
  People.FieldByName('Name').AsString := AName;
  People.Post;
end;

{ a new employee under one of the three managers (2, 3 and 4), in turn }
procedure TForm1.AddButtonClick(Sender: TObject);
var
  id: Integer;
  name: string;
begin
  id := People.RecordCount + 1;
  name := Format(sNewPerson, [id]);
  AddPerson(id, 2 + (id + 1) mod 3, name);
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(Format(sAdded, [name]));
end;

{ 5,000 shapes in a grid, built in one update }
procedure TForm1.BuildLargeDiagram;
const
  { the link points of a flowchart shape }
  lpLeft = 2;
  lpRight = 3;
var
  I: Integer;
  start: TDateTime;
  b, prev: TTMSFNCBloxBlock;
  l: TTMSFNCBloxLine;
begin
  start := Now;
  prev := nil;
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    for I := 0 to LargeCount - 1 do
    begin
      b := TTMSFNCBloxFlowActionBlock.Create;
      b.SetBounds(40 + (I mod LargeColumns) * 180, 40 + (I div LargeColumns) * 100, 130, 56);
      b.Text := IntToStr(I + 1);
      Blox.Blox.Add(b);
      if I mod LargeColumns > 0 then
      begin
        l := TTMSFNCBloxDFDDataFlowLine.Create;
        l.SourceLinkPoint.AnchorLink := prev.LinkPoints[lpRight];
        l.TargetLinkPoint.AnchorLink := b.LinkPoints[lpLeft];
        Blox.Blox.Add(l);
      end;
      prev := b;
    end;
  finally
    Blox.EndUpdate;
  end;
  ShowLastAction(Format(sLarge, [LargeCount, Blox.Blox.LinkCount, MilliSecondsBetween(Now, start)]));
end;

procedure TForm1.FitButtonClick(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ActualSizeButtonClick(Sender: TObject);
begin
  Blox.Zoom := 1;
end;

procedure TForm1.EditorButtonClick(Sender: TObject);
begin
  BloxEditor.Execute;
end;

procedure TForm1.LayoutComboChange(Sender: TObject);
const
  Directions: array[0..1] of TTMSFNCBloxLayoutDirection = (ldDown, ldRight);
begin
  Blox.Layout.Direction := Directions[LayoutCombo.ItemIndex];
  Blox.ApplyLayout;
  Blox.Presenter.ZoomToFit;
  ShowLastAction(sLaidOut);
end;

end.
