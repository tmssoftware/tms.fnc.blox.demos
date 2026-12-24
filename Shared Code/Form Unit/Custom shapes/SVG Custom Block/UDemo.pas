unit UDemo;

{ TMS FNC Blox - SVG Custom Block

  A solar field drawn with two blocks written for this demo: a solar panel and a converter. Each is a TTMSFNCBloxBlock
  that shows an SVG picture (Picture, loaded from the SVG file next to the project) instead of an outline, keeps its
  proportions (crKeepRatio) and sets its own link points where the cables connect. RegisterElement puts both in the
  shape library under "Solar energy". The caption under the converter shows the sum of the panels: the demo adds up
  the power of the panels whenever one is added or removed. The cables keep their orange colour under every theme: it is the colour
  of the subject (demo-colors: the cable lines). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxCoreTextCell,
  VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxCoreTextCell, FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLinkPoint, WEBLib.TMSFNCBloxCoreTextCell,
  WEBLib.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  { a block that shows an SVG picture of the files next to the project instead of an outline; without a picture it is
  a caption: its text alone }
  TPictureBlock = class(TTMSFNCBloxBlock)
  protected
    procedure LoadPicture(const AFileName: string);
  public
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  { a solar panel: a cable in on the left, out on the right; its text is its power }
  TSolarPanelBlock = class(TPictureBlock)
  public
    constructor Create; override;
  end;

  { the converter (inverter) of the field: the cable of the panels comes in on the left }
  TConverterBlock = class(TPictureBlock)
  public
    constructor Create; override;
  end;

  TForm1 = class(TDemoFrameForm)
    FieldCaption: TDemoLabel;
    FieldRow: TDemoBox;
    AddPanelButton: TDemoButton;
    RemovePanelButton: TDemoButton;
    FieldNote: TDemoLabel;
    LibraryCard: TDemoCard;
    LibraryTitle: TDemoLabel;
    Selector: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure AddPanelButtonClick(Sender: TObject);
    procedure RemovePanelButtonClick(Sender: TObject);
  private
    FConverter: TTMSFNCBloxBlock;
    FPower: TTMSFNCBloxBlock;
    FPanels: array of TTMSFNCBloxBlock;
    function AddCable(ASource, ATarget: TTMSFNCBloxLinkPoint): TTMSFNCBloxLine;
    procedure BuildField(APanelCount: Integer);
    procedure ShowPower;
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
  SolarCategory = 'Solar energy';
  SolarPanelFile = 'solar-panel.svg';
  ConverterFile = 'electric-meter.svg';
  { the link points of a panel and of the converter: its left and right side }
  PanelLeft = 0;
  PanelRight = 1;
  ConverterLeft = 1;
  ConverterRight = 2;
  { the field: panels in rows of three, snaking left to right and back }
  StartPanels = 6;
  MaxPanels = 12;
  PanelsPerRow = 3;
  PanelSize = 90;
  ConverterSize = 110;
  PowerWidth = 160;
  PowerHeight = 28;
  PanelStepX = 170;
  PanelStepY = 150;
  FieldLeft = 60;
  FieldTop = 40;
  { the power of a panel, the same every run so the sum is the same too }
  PanelWatts: array[0..MaxPanels - 1] of Integer = (380, 395, 410, 385, 400, 405, 390, 415, 380, 400, 395, 410);

resourcestring
  sSolarPanel = 'Solar panel';
  sConverter = 'Converter';
  sWatts = '%d W';
  sKiloWatts = '%.1f kW';
  sPower = '%d panels give %.1f kW';
  sStart = 'Drag panels from the shape library, or add them with the buttons.';

{ TPictureBlock }

procedure TPictureBlock.LoadPicture(const AFileName: string);
var
  f: string;
begin
  f := DemoFile(AFileName);
  if f = '' then
    Exit;
  {$IFDEF WEBLIB}
  Picture.LoadFromURL(f);
  {$ELSE}
  Picture.LoadFromFile(f);
  {$ENDIF}
end;

{ the picture is the shape: no outline }
procedure TPictureBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
begin
  inherited;
  APath.Reset;
end;

{ TSolarPanelBlock }

constructor TSolarPanelBlock.Create;
var
  w, h: Double;
begin
  inherited;
  Restrictions := Restrictions + [crKeepRatio];
  LoadPicture(SolarPanelFile);
  LinkPointStyle := lptNone;
  VertAlign := TTMSFNCBloxVertAlign.vaBottom;
  w := OriginalRect.Right - OriginalRect.Left;
  h := OriginalRect.Bottom - OriginalRect.Top;
  LinkPoints.Clear;
  LinkPoints.AddLink(2, h / 2, aoLeft);
  LinkPoints.AddLink(w - 2, h / 2, aoRight);
end;

{ TConverterBlock }

constructor TConverterBlock.Create;
var
  w, h: Double;
begin
  inherited;
  Restrictions := Restrictions + [crKeepRatio];
  LoadPicture(ConverterFile);
  LinkPointStyle := lptNone;
  w := OriginalRect.Right - OriginalRect.Left;
  h := OriginalRect.Bottom - OriginalRect.Top;
  LinkPoints.Clear;
  LinkPoints.AddLink(w / 2, 0, aoUp);
  LinkPoints.AddLink(0, h / 2, aoLeft);
  LinkPoints.AddLink(w, h / 2, aoRight);
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildField(StartPanels);
  ShowLastAction(sStart);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([FieldCaption, LibraryTitle]);
  ColorTexts([FieldNote], True);
  ColorCards([LibraryCard]);
end;

procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TSolarPanelBlock, '', sSolarPanel, SolarCategory);
  RegisterElement(TConverterBlock, '', sConverter, SolarCategory);
end;

{ a cable: an orange side line, the colour of the subject under every theme }
function TForm1.AddCable(ASource, ATarget: TTMSFNCBloxLinkPoint): TTMSFNCBloxLine;
begin
  Result := TTMSFNCBloxSideLine.Create;
  Result.SourceLinkPoint.AnchorLink := ASource;
  Result.TargetLinkPoint.AnchorLink := ATarget;
  Result.Stroke.Color := gcOrange;
  Result.Stroke.Width := 3;
  Blox.Blox.Add(Result);
end;

{ the panels in rows of three, each row the other way round, cabled one after the other: a cable leaves a panel on
  the side its row runs to; at the end of a row it goes down to the same side of the next. The converter stands under
  the last panel and takes the cable on that same side. }
procedure TForm1.BuildField(APanelCount: Integer);
const
  RunsTo: array[Boolean] of Integer = (PanelRight, PanelLeft);
var
  I, col, row: Integer;
  p, prev: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    SetLength(FPanels, APanelCount);
    for I := 0 to APanelCount - 1 do
    begin
      row := I div PanelsPerRow;
      col := I mod PanelsPerRow;
      if Odd(row) then
        col := PanelsPerRow - 1 - col;
      p := TSolarPanelBlock.Create;
      p.Width := PanelSize;
      p.Height := PanelSize;
      p.FontSize := 14;
      p.Left := FieldLeft + col * PanelStepX;
      p.Top := FieldTop + row * PanelStepY;
      p.Text := Format(sWatts, [PanelWatts[I]]);
      Blox.Blox.Add(p);
      FPanels[I] := p;
      if I = 0 then
        Continue;
      prev := FPanels[I - 1];
      if I mod PanelsPerRow <> 0 then
        AddCable(prev.LinkPoints[RunsTo[Odd(row)]], p.LinkPoints[RunsTo[not Odd(row)]])
      else
        AddCable(prev.LinkPoints[RunsTo[Odd(row - 1)]], p.LinkPoints[RunsTo[Odd(row - 1)]]);
    end;
    prev := FPanels[APanelCount - 1];
    FConverter := TConverterBlock.Create;
    FConverter.Width := ConverterSize;
    FConverter.Height := ConverterSize;
    FConverter.Left := prev.Left + (PanelSize - ConverterSize) / 2;
    FConverter.Top := prev.Top + PanelStepY;
    Blox.Blox.Add(FConverter);
    { the power under the converter: a caption that is not selected or moved on its own }
    FPower := TPictureBlock.Create;
    FPower.Width := PowerWidth;
    FPower.Height := PowerHeight;
    FPower.Left := FConverter.Left + (ConverterSize - PowerWidth) / 2;
    FPower.Top := FConverter.Top + ConverterSize + 4;
    FPower.FontSize := 16;
    FPower.FontStyle := [xsBold];
    FPower.Restrictions := FPower.Restrictions + [crNoSelect, crNoLink];
    FPower.LinkPointStyle := lptNone;
    Blox.Blox.Add(FPower);
    if Odd((APanelCount - 1) div PanelsPerRow) then
      AddCable(prev.LinkPoints[PanelLeft], FConverter.LinkPoints[ConverterLeft])
    else
      AddCable(prev.LinkPoints[PanelRight], FConverter.LinkPoints[ConverterRight]);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  ShowPower;
end;

{ the caption under the converter shows the sum of the panels, the buttons what can still be done }
procedure TForm1.ShowPower;
var
  I, watts: Integer;
begin
  watts := 0;
  for I := 0 to Length(FPanels) - 1 do
    watts := watts + PanelWatts[I];
  FPower.Text := Format(sKiloWatts, [watts / 1000]);
  AddPanelButton.Enabled := Length(FPanels) < MaxPanels;
  RemovePanelButton.Enabled := Length(FPanels) > 1;
  ShowLastAction(Format(sPower, [Length(FPanels), watts / 1000]));
end;

procedure TForm1.AddPanelButtonClick(Sender: TObject);
begin
  BuildField(Length(FPanels) + 1);
end;

procedure TForm1.RemovePanelButtonClick(Sender: TObject);
begin
  BuildField(Length(FPanels) - 1);
end;

end.
