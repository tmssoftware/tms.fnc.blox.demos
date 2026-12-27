unit UDemo;

{ TMS FNC Blox - Navigator

  A diagram wider than the window and a TTMSFNCBloxNavigator, linked to it in the designer (BloxControl). The frame
  in the navigator is the part in view: drag it to move the diagram, zoom the diagram and the frame follows. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxNavigator, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxNavigator, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxNavigator, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ZoomCaption: TDemoLabel;
    ZoomRow: TDemoBox;
    ZoomOutButton: TDemoButton;
    ActualSizeButton: TDemoButton;
    ZoomInButton: TDemoButton;
    FitButton: TDemoButton;
    OverviewCaption: TDemoLabel;
    OverviewRow: TDemoBox;
    OverviewCheck: TCheckBox;
    OverviewLabel: TDemoLabel;
    PositionCaption: TDemoLabel;
    PositionCombo: TDemoComboBox;
    DiagramBox: TDemoBox;
    Blox: TTMSFNCBloxControl;
    Navigator: TTMSFNCBloxNavigator;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ZoomOutButtonClick(Sender: TObject);
    procedure ActualSizeButtonClick(Sender: TObject);
    procedure ZoomInButtonClick(Sender: TObject);
    procedure FitButtonClick(Sender: TObject);
    procedure OverviewCheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure PositionComboChange(Sender: TObject);
    procedure BloxZoomChanged(ASender: TObject; AZoom: Double);
  private
    procedure BuildPlan;
    procedure ZoomTo(AZoom: Double);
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
  ZoomStep = 1.25;
  MinZoom = 0.25;
  MaxZoom = 4;
  { the items of PositionCombo }
  PositionsLeft = [1, 3];
  PositionsAbove = [2, 3];
  { the room between the overview and the sides of the diagram, scroll bars included }
  OverviewMargin = 24;

resourcestring
  sStart = 'Drag the frame in the overview';
  sZoom = 'Zoom %d %%';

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
  BuildPlan;
  ShowLastAction(sStart);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ZoomCaption, OverviewCaption, OverviewLabel, PositionCaption]);
end;

{ the stages of a release, each linked to the next one }
procedure TForm1.BuildPlan;
const
  Stages: array[0..8] of string = ('Plan', 'Design', 'Build', 'Test', 'Review', 'Write the guide', 'Release',
    'Announce', 'Watch');
  { the link points of a flowchart shape }
  lpLeft = 2;
  lpRight = 3;
var
  I: Integer;
  b, prev: TTMSFNCBloxBlock;
  l: TTMSFNCBloxLine;
begin
  Blox.BeginUpdate;
  try
    prev := nil;
    for I := Low(Stages) to High(Stages) do
    begin
      if (I = Low(Stages)) or (I = High(Stages)) then
        b := TTMSFNCBloxFlowTerminalBlock.Create
      else
        b := TTMSFNCBloxFlowActionBlock.Create;
      b.SetBounds(40 + I * 220, 90 + (I mod 2) * 130, 150, 64);
      b.Text := Stages[I];
      Blox.Blox.Add(b);
      if Assigned(prev) then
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
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.ZoomTo(AZoom: Double);
begin
  if (AZoom >= MinZoom) and (AZoom <= MaxZoom) then
    Blox.Zoom := AZoom;
end;

procedure TForm1.ZoomOutButtonClick(Sender: TObject);
begin
  ZoomTo(Blox.Zoom / ZoomStep);
end;

procedure TForm1.ActualSizeButtonClick(Sender: TObject);
begin
  ZoomTo(1);
end;

procedure TForm1.ZoomInButtonClick(Sender: TObject);
begin
  ZoomTo(Blox.Zoom * ZoomStep);
end;

procedure TForm1.FitButtonClick(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.BloxZoomChanged(ASender: TObject; AZoom: Double);
begin
  ShowLastAction(Format(sZoom, [Round(AZoom * 100)]));
end;

procedure TForm1.OverviewCheckChange(Sender: TObject);
begin
  Navigator.Visible := IsOn(OverviewCheck);
  PositionCombo.Enabled := Navigator.Visible;
end;

{ the text beside the check box switches it too }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  SetOn(OverviewCheck, not IsOn(OverviewCheck));
  OverviewCheckChange(OverviewCheck);
end;

{ the overview in its corner of the diagram }
procedure TForm1.PositionComboChange(Sender: TObject);
var
  l, t: Single;
begin
  l := OverviewMargin;
  t := OverviewMargin;
  if not (PositionCombo.ItemIndex in PositionsLeft) then
    l := DiagramBox.Width - Navigator.Width - OverviewMargin;
  if not (PositionCombo.ItemIndex in PositionsAbove) then
    t := DiagramBox.Height - Navigator.Height - OverviewMargin;
  {$IFDEF FMX}
  Navigator.Position.X := l;
  Navigator.Position.Y := t;
  {$ELSE}
  Navigator.Left := Round(l);
  Navigator.Top := Round(t);
  {$ENDIF}
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  PositionComboChange(PositionCombo);
end;

end.
