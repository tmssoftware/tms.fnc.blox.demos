unit UDemo;

{ TMS FNC Blox - Navigator

  A release pipeline larger than the window, and a TTMSFNCBloxNavigator linked to the diagram (BloxControl): it
  shows the whole diagram with a frame around the part in view. Drag the frame or click in the overview to move
  there; the zoom buttons and Ctrl with the wheel zoom the diagram and the frame follows. The shape library
  (TTMSFNCBloxSelector) sits under the overview. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxNavigator, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector, FMX.TMSFNCBloxNavigator,
  FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxNavigator, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreLine,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ViewCaption: TDemoLabel;
    ZoomRow: TDemoBox;
    ZoomOutButton: TDemoButton;
    ZoomInButton: TDemoButton;
    FitRow: TDemoBox;
    ZoomFitButton: TDemoButton;
    ActualSizeButton: TDemoButton;
    DiagramCaption: TDemoLabel;
    DiagramRow: TDemoBox;
    RebuildButton: TDemoButton;
    ClearButton: TDemoButton;
    ViewNote: TDemoLabel;
    OverviewCard: TDemoCard;
    OverviewTitle: TDemoLabel;
    Navigator: TTMSFNCBloxNavigator;
    LibraryTitle: TDemoLabel;
    Selector: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure ZoomOutButtonClick(Sender: TObject);
    procedure ZoomFitButtonClick(Sender: TObject);
    procedure ZoomInButtonClick(Sender: TObject);
    procedure ActualSizeButtonClick(Sender: TObject);
    procedure RebuildButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
  private
    procedure BuildPipeline;
    procedure ShowZoom;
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
  { the stages of the pipeline (a column each) and the tasks of every stage, top to bottom }
  Stages: array[0..5] of string = ('Plan', 'Build', 'Test', 'Review', 'Release', 'Monitor');
  TaskCount = 5;
  Tasks: array[0..5, 0..TaskCount - 1] of string = (
    ('Gather requests', 'Size the work', 'Set the scope', 'Plan the sprint', 'Assign owners'),
    ('Write the code', 'Write the tests', 'Update the docs', 'Merge the branch', 'Nightly build'),
    ('Unit tests', 'Integration tests', 'Interface walk', 'Speed check', 'Fix the findings'),
    ('Code review', 'Security review', 'Docs review', 'Sign-off', 'Release notes'),
    ('Tag the version', 'Build installers', 'Sign installers', 'Publish', 'Announce'),
    ('Watch errors', 'Answer support', 'Collect feedback', 'Measure use', 'Plan the next'));
  StageStepX = 230;
  TaskStepY = 100;
  ShapeWidth = 170;
  ShapeHeight = 56;
  { the flowchart blocks link at the middle of their top, bottom, left and right side }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  ZoomStep = 1.25;
  MinZoom = 0.2;
  MaxZoom = 4;
  FitMargin = 24;

resourcestring
  sZoom = 'Zoom %d %%: the frame in the overview follows';
  sRebuilt = 'The release pipeline: 6 stages of 5 tasks';
  sCleared = 'The diagram is empty: drag shapes from the shape library';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildPipeline;
  ShowLastAction(sRebuilt);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ViewCaption, DiagramCaption, OverviewTitle, LibraryTitle]);
  ColorTexts([ViewNote], True);
  ColorCards([OverviewCard]);
end;

{ a column per stage: the stage on top, its tasks under it; the stages lead to each other, the tasks of a stage
  follow each other }
procedure TForm1.BuildPipeline;

  function AddShape(AClass: TTMSFNCBloxElementClass; const AText: string; AColumn, ARow: Integer): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.Left := 40 + AColumn * StageStepX;
    Result.Top := 30 + ARow * TaskStepY;
    Result.Width := ShapeWidth;
    Result.Height := ShapeHeight;
    Result.Text := AText;
    Blox.Blox.Add(Result);
  end;

  procedure AddFlow(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer);
  var
    l: TTMSFNCBloxLine;
  begin
    l := TTMSFNCBloxDFDDataFlowLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    Blox.Blox.Add(l);
  end;

var
  s, t: Integer;
  stage, prevStage, task, prevTask: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    prevStage := nil;
    for s := Low(Stages) to High(Stages) do
    begin
      stage := AddShape(TTMSFNCBloxFlowTerminalBlock, Stages[s], s, 0);
      if Assigned(prevStage) then
        AddFlow(prevStage, stage, lpRight, lpLeft);
      prevTask := stage;
      for t := 0 to TaskCount - 1 do
      begin
        task := AddShape(TTMSFNCBloxFlowActionBlock, Tasks[s, t], s, t + 1);
        AddFlow(prevTask, task, lpBottom, lpTop);
        prevTask := task;
      end;
      prevStage := stage;
    end;
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  Blox.Zoom := 1;
end;

procedure TForm1.ShowZoom;
begin
  ShowLastAction(Format(sZoom, [Round(Blox.Zoom * 100)]));
end;

procedure TForm1.ZoomOutButtonClick(Sender: TObject);
begin
  if Blox.Zoom / ZoomStep >= MinZoom then
    Blox.Zoom := Blox.Zoom / ZoomStep;
  ShowZoom;
end;

procedure TForm1.ZoomInButtonClick(Sender: TObject);
begin
  if Blox.Zoom * ZoomStep <= MaxZoom then
    Blox.Zoom := Blox.Zoom * ZoomStep;
  ShowZoom;
end;

procedure TForm1.ZoomFitButtonClick(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowZoom;
end;

procedure TForm1.ActualSizeButtonClick(Sender: TObject);
begin
  Blox.Zoom := 1;
  ShowZoom;
end;

procedure TForm1.RebuildButtonClick(Sender: TObject);
begin
  BuildPipeline;
  ShowLastAction(sRebuilt);
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  Blox.Blox.Clear;
  ShowLastAction(sCleared);
end;

end.
