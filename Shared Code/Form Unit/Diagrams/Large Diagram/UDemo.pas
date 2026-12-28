unit UDemo;

{ TMS FNC Blox - Large Diagram

  Feature: thousands of shapes. CompactFiles leaves out of the file what a new shape has anyway;
  Interaction.SimplifySmallShapes draws small shapes simply when the diagram is zoomed out. Make the diagram, then
  save it and load it again and compare the measured times and the size. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxShapesFlowChart,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxShapesFlowChart,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCLooks,
  {$ENDIF}
  {$IFDEF WEBLIB}
  DateUtils,
  {$ELSE}
  System.DateUtils,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    CountCaption: TDemoLabel;
    CountCombo: TDemoComboBox;
    MakeButton: TDemoButton;
    CompactRow: TDemoBox;
    CompactCheck: TCheckBox;
    CompactLabel: TDemoLabel;
    SimplifyRow: TDemoBox;
    SimplifyCheck: TCheckBox;
    SimplifyLabel: TDemoLabel;
    SaveButton: TDemoButton;
    MeasureCaption: TDemoLabel;
    MeasureLabel: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure MakeButtonClick(Sender: TObject);
    procedure OptionChange(Sender: TObject);
    procedure OptionLabelClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
  private
    { the milliseconds the last diagram took to make }
    FMakeTime: Int64;
    procedure MakeDiagram;
    function ShapeCount: Integer;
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
  PerRow = 100;
  ChainLength = 5;
  ShapeWidth = 80;
  ShapeHeight = 40;
  ColumnPitch = 110;
  RowPitch = 70;
  { small enough for the simple drawing, large enough to see the shapes }
  OverviewZoom = 0.25;

resourcestring
  sStart = 'Zoom with Ctrl and the mouse wheel';
  sMade = '%d shapes made';
  sMeasured = 'Make: %d ms' + sLineBreak + 'Save: %d ms' + sLineBreak + 'Load: %d ms' + sLineBreak +
    'File: %.1f MB';
  sMadeOnly = 'Make: %d ms';
  sSaved = 'Saved and loaded';

procedure TForm1.FormCreate(Sender: TObject);
begin
  CountCombo.ItemIndex := 1;
  OptionChange(nil);
  MakeDiagram;
  ShowLastAction(sStart);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([CountCaption, CompactLabel, SimplifyLabel, MeasureCaption]);
  ColorTexts([MeasureLabel], True);
end;

function TForm1.ShapeCount: Integer;
begin
  Result := StrToInt(CountCombo.Items[CountCombo.ItemIndex]);
end;

{ rows of shapes, linked in chains }
procedure TForm1.MakeDiagram;
var
  I: Integer;
  b, previous: TTMSFNCBloxBlock;
  started: TDateTime;
begin
  started := Now;
  previous := nil;
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    for I := 0 to ShapeCount - 1 do
    begin
      b := Blox.AddBlock(IntToStr(I + 1), (I mod PerRow) * ColumnPitch, (I div PerRow) * RowPitch, ShapeWidth,
        ShapeHeight);
      if I mod ChainLength > 0 then
        Blox.Connect(previous, b);
      previous := b;
    end;
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  FMakeTime := MilliSecondsBetween(Now, started);
  SetLabelText(MeasureLabel, Format(sMadeOnly, [FMakeTime]));
  Blox.Zoom := OverviewZoom;
end;

procedure TForm1.MakeButtonClick(Sender: TObject);
begin
  MakeDiagram;
  ShowLastAction(Format(sMade, [ShapeCount]));
end;

procedure TForm1.OptionChange(Sender: TObject);
begin
  Blox.CompactFiles := IsOn(CompactCheck);
  Blox.Interaction.SimplifySmallShapes := IsOn(SimplifyCheck);
end;

procedure TForm1.OptionLabelClick(Sender: TObject);
begin
  ToggleCheck(Sender);
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
var
  stream: TMemoryStream;
  started: TDateTime;
  saving, loading: Int64;
begin
  stream := TMemoryStream.Create;
  try
    started := Now;
    Blox.SaveToStream(stream);
    saving := MilliSecondsBetween(Now, started);
    stream.Position := 0;
    started := Now;
    Blox.LoadFromStream(stream);
    loading := MilliSecondsBetween(Now, started);
    SetLabelText(MeasureLabel, Format(sMeasured, [FMakeTime, saving, loading, stream.Size / 1048576]));
  finally
    stream.Free;
  end;
  Blox.Zoom := OverviewZoom;
  ShowLastAction(sSaved);
end;

end.
