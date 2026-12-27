unit UDemo;

{ TMS FNC Blox - Paint on Shapes

  The event OnElementPainted paints live marks over a shape: a status dot, a load bar and a percentage. Its canvas has
  the coordinates of the diagram, so the marks move and zoom with the shape. They are not part of the diagram: they
  are not saved with it and add nothing to the undo history. The DataInteger of a shape keeps the load of the machine. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, System.Math,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreGraphics, VCL.TMSFNCBloxCorePaintInfo,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, System.Math, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreGraphics, FMX.TMSFNCBloxCorePaintInfo,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCLooks, Math,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreGraphics,
  WEBLib.TMSFNCBloxCorePaintInfo,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    MarksCaption: TDemoLabel;
    DotRow: TDemoBox;
    DotCheck: TCheckBox;
    DotLabel: TDemoLabel;
    BarRow: TDemoBox;
    BarCheck: TCheckBox;
    BarLabel: TDemoLabel;
    PercentRow: TDemoBox;
    PercentCheck: TCheckBox;
    PercentLabel: TDemoLabel;
    ValuesCaption: TDemoLabel;
    ValueRow: TDemoBox;
    PauseButton: TDemoButton;
    NextButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    LoadTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure LoadTimerTimer(Sender: TObject);
    procedure MarkCheckChange(Sender: TObject);
    procedure MarkLabelClick(Sender: TObject);
    procedure PauseButtonClick(Sender: TObject);
    procedure NextButtonClick(Sender: TObject);
    procedure BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
  private
    procedure BuildLine;
    procedure MeasureLoad;
    procedure PaintMarks(ACanvas: TTMSFNCBloxDGRCanvas; ABlock: TTMSFNCBloxBlock);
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
  VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD;
  {$ENDIF}
  {$IFDEF FMX}
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD;
  {$ENDIF}
  {$IFDEF WEBLIB}
  WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD;
  {$ENDIF}

const
  { the load, in percent, from which the marks warn and alarm }
  LoadWarning = 60;
  LoadAlarm = 85;
  { the most a load changes from one value to the next }
  LoadStep = 9;
  LoadMin = 10;
  LoadMax = 98;
  DotSize = 10;
  BarHeight = 5;
  MarkMargin = 8;
  PercentHeight = 16;
  PercentFontSize = 9;
  { the link points of a block }
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;

resourcestring
  sPercent = '%d %%';
  sBusiest = '%s at %d %%';
  sPause = 'Pause';
  sGoOn = 'Go on';
  sPaused = 'Paused';
  sLive = 'A new value every 1.5 seconds';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildLine;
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
  ColorTexts([MarksCaption, ValuesCaption, DotLabel, BarLabel, PercentLabel]);
end;

{ a small production line, each machine with its first load }
procedure TForm1.BuildLine;

  function AddMachine(const AText: string; ALeft, ATop: Double; ALoad: Integer): TTMSFNCBloxBlock;
  begin
    Result := TTMSFNCBloxFlowActionBlock.Create;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Width := 150;
    Result.Height := 70;
    Result.Text := AText;
    Result.DataInteger := ALoad;
    Blox.Blox.Add(Result);
  end;

  procedure AddFlow(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer);
  var
    l: TTMSFNCBloxDFDDataFlowLine;
  begin
    l := TTMSFNCBloxDFDDataFlowLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    Blox.Blox.Add(l);
  end;

var
  mixer, oven, packing, storage: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    mixer := AddMachine('Mixer', 15, 60, 42);
    oven := AddMachine('Oven', 225, 60, 91);
    packing := AddMachine('Packing', 435, 60, 68);
    storage := AddMachine('Storage', 225, 200, 23);
    AddFlow(mixer, oven, lpRight, lpLeft);
    AddFlow(oven, packing, lpRight, lpLeft);
    AddFlow(packing, storage, lpBottom, lpRight);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
begin
  if Element is TTMSFNCBloxBlock then
    PaintMarks(Info.Canvas, TTMSFNCBloxBlock(Element));
end;

{ the marks of a machine, in the status colours of the theme }
procedure TForm1.PaintMarks(ACanvas: TTMSFNCBloxDGRCanvas; ABlock: TTMSFNCBloxBlock);
var
  t: TTMSFNCResolvedTheme;
  token: TTMSFNCThemeToken;
  r: TTMSFNCBloxRect;
  f: TTMSFNCBloxDGRFont;
begin
  t := ThemeOf(Blox);
  if not Assigned(t) then
    Exit;
  if ABlock.DataInteger >= LoadAlarm then
    token := ttError
  else if ABlock.DataInteger >= LoadWarning then
    token := ttWarning
  else
    token := ttSuccess;
  r := ABlock.BoundsRect;
  ACanvas.Pen.Style := pnNone;
  ACanvas.Brush.BrushMode := bmSolid;
  ACanvas.Brush.Color := t[token];
  if IsOn(DotCheck) then
    ACanvas.Ellipse(r.Right - MarkMargin - DotSize, r.Top + MarkMargin, r.Right - MarkMargin,
      r.Top + MarkMargin + DotSize);
  if IsOn(BarCheck) then
    ACanvas.FillRectangle(r.Left, r.Bottom - BarHeight, r.Left + (r.Right - r.Left) * ABlock.DataInteger / 100,
      r.Bottom);
  if IsOn(PercentCheck) then
  begin
    f := ACanvas.CreateFont;
    try
      f.Size := PercentFontSize;
      ACanvas.DrawString(Format(sPercent, [ABlock.DataInteger]), f,
        TMSFNCBloxRect(r.Left + MarkMargin, r.Top + MarkMargin, r.Right - MarkMargin,
        r.Top + MarkMargin + PercentHeight),
        taLeftJustify, False, t[ttTextSecondary]);
    finally
      f.Free;
    end;
  end;
end;

{ a load goes a little up or down; a redraw shows it, the diagram is not changed }
procedure TForm1.MeasureLoad;
var
  I: Integer;
  b: TTMSFNCBloxBlock;
begin
  for I := 0 to Blox.Blox.BlockCount - 1 do
  begin
    b := Blox.Blox.Blocks[I];
    b.DataInteger := Max(LoadMin, Min(LoadMax, b.DataInteger - LoadStep + Random(2 * LoadStep + 1)));
  end;
  Blox.Presenter.Redraw;
end;

procedure TForm1.LoadTimerTimer(Sender: TObject);
begin
  MeasureLoad;
end;

procedure TForm1.NextButtonClick(Sender: TObject);
var
  I: Integer;
  busiest: TTMSFNCBloxBlock;
begin
  MeasureLoad;
  if Blox.Blox.BlockCount = 0 then
    Exit;
  busiest := Blox.Blox.Blocks[0];
  for I := 1 to Blox.Blox.BlockCount - 1 do
    if Blox.Blox.Blocks[I].DataInteger > busiest.DataInteger then
      busiest := Blox.Blox.Blocks[I];
  ShowLastAction(Format(sBusiest, [busiest.Text, busiest.DataInteger]));
end;

procedure TForm1.PauseButtonClick(Sender: TObject);
begin
  LoadTimer.Enabled := not LoadTimer.Enabled;
  if LoadTimer.Enabled then
  begin
    PauseButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := sPause;
    ShowLastAction(sLive);
  end
  else
  begin
    PauseButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := sGoOn;
    ShowLastAction(sPaused);
  end;
end;

procedure TForm1.MarkCheckChange(Sender: TObject);
begin
  Blox.Presenter.Redraw;
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.MarkLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := FindComponent(StringReplace(TComponent(Sender).Name, 'Label', 'Check', [])) as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsOn(check);
  Blox.Presenter.Redraw;
end;

end.
