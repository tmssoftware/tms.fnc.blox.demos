unit UDemo;

{ TMS FNC Blox - SVG Custom Block

  A solar field drawn with two blocks written for this demo: a solar panel and a converter. Each is a TTMSFNCBloxBlock
  that shows an SVG picture (Picture, loaded from the SVG file next to the project) instead of an outline, keeps its
  proportions (crKeepRatio) and sets its own link points where the cables connect. RegisterElement puts both in the
  shape library under "Solar energy". The caption under the converter shows the sum of the panels in the diagram: the
  demo counts them again whenever the diagram changes (OnElementInsert, OnElementRemove and OnModified). The power of
  a panel is the number its text starts with; a panel without one counts as a standard panel. The cables keep their
  orange colour under every theme: it is the colour of the subject (demo-colors: the cable lines). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxCoreTextCell,
  VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxCoreTextCell, FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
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
    FBuilding: Boolean;
    FPanelCount: Integer;
    FSummary: string;
    procedure BloxElementsChange(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxModified(Sender: TObject);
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
  { the power of a panel dragged from the shape library }
  StandardPanelWatts = 400;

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
  Text := Format(sWatts, [StandardPanelWatts]);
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
  Blox.OnElementInsert := BloxElementsChange;
  Blox.OnElementRemove := BloxElementsChange;
  Blox.OnModified := BloxModified;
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
  p, prev, converter, power: TTMSFNCBloxBlock;
  panels: array of TTMSFNCBloxBlock;
begin
  FBuilding := True;
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    SetLength(panels, APanelCount);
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
      panels[I] := p;
      if I = 0 then
        Continue;
      prev := panels[I - 1];
      if I mod PanelsPerRow <> 0 then
        AddCable(prev.LinkPoints[RunsTo[Odd(row)]], p.LinkPoints[RunsTo[not Odd(row)]])
      else
        AddCable(prev.LinkPoints[RunsTo[Odd(row - 1)]], p.LinkPoints[RunsTo[Odd(row - 1)]]);
    end;
    prev := panels[APanelCount - 1];
    converter := TConverterBlock.Create;
    converter.Width := ConverterSize;
    converter.Height := ConverterSize;
    converter.Left := prev.Left + (PanelSize - ConverterSize) / 2;
    converter.Top := prev.Top + PanelStepY;
    Blox.Blox.Add(converter);
    { the power under the converter: a caption that is not selected or moved on its own }
    power := TPictureBlock.Create;
    power.Width := PowerWidth;
    power.Height := PowerHeight;
    power.Left := converter.Left + (ConverterSize - PowerWidth) / 2;
    power.Top := converter.Top + ConverterSize + 4;
    power.FontSize := 16;
    power.FontStyle := [xsBold];
    power.Restrictions := power.Restrictions + [crNoSelect, crNoLink];
    power.LinkPointStyle := lptNone;
    Blox.Blox.Add(power);
    if Odd((APanelCount - 1) div PanelsPerRow) then
      AddCable(prev.LinkPoints[PanelLeft], converter.LinkPoints[ConverterLeft])
    else
      AddCable(prev.LinkPoints[PanelRight], converter.LinkPoints[ConverterRight]);
  finally
    Blox.EndUpdate;
    FBuilding := False;
  end;
  Blox.Presenter.ClearUndoStack;
  ShowPower;
end;

{ the caption under the converter shows the sum of the panels in the diagram, the buttons what can still be done. The
  panels and the caption are looked up each time: an undo or a paste gives other instances. }
procedure TForm1.ShowPower;
var
  I, watts: Integer;
  b, power: TTMSFNCBloxBlock;
  summary: string;
begin
  if FBuilding or (csDestroying in ComponentState) then
    Exit;
  FPanelCount := 0;
  watts := 0;
  power := nil;
  for I := 0 to Blox.Blox.BlockCount - 1 do
  begin
    b := Blox.Blox.Blocks[I];
    if b.ClassType = TPictureBlock then
      power := b;
    if not (b is TSolarPanelBlock) then
      Continue;
    Inc(FPanelCount);
    watts := watts + StrToIntDef(Copy(b.Text, 1, Pos(' ', b.Text + ' ') - 1), StandardPanelWatts);
  end;
  if Assigned(power) and (power.Text <> Format(sKiloWatts, [watts / 1000])) then
    power.Text := Format(sKiloWatts, [watts / 1000]);
  AddPanelButton.Enabled := FPanelCount < MaxPanels;
  RemovePanelButton.Enabled := FPanelCount > 1;
  summary := Format(sPower, [FPanelCount, watts / 1000]);
  if summary = FSummary then
    Exit;
  FSummary := summary;
  ShowLastAction(summary);
end;

procedure TForm1.BloxElementsChange(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  ShowPower;
end;

procedure TForm1.BloxModified(Sender: TObject);
begin
  ShowPower;
end;

{ the buttons cable the field again with one panel more or less than the diagram holds }
procedure TForm1.AddPanelButtonClick(Sender: TObject);
begin
  BuildField(Min(FPanelCount + 1, MaxPanels));
end;

procedure TForm1.RemovePanelButtonClick(Sender: TObject);
begin
  BuildField(Min(FPanelCount - 1, MaxPanels));
end;

end.
