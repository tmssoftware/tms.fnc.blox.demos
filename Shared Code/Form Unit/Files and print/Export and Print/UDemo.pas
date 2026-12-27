unit UDemo;

{ TMS FNC Blox - Export and Print

  Feature: the diagram on paper and in a file. Blox.ExportOptions holds the paper, its direction and margin, and whether
  the diagram fits on one page or is spread over more pages; SaveToPDF and Print use them. SaveToSVG and SaveToImage
  make one picture of the diagram. ExportPage draws a page on any canvas: the preview is made with it, so the diagram
  itself (Blox) is not shown. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  Vcl.ExtCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPDFLib,
  VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxExport, VCL.TMSFNCBloxLayout,
  VCL.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, System.Math, FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms,
  FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPDFLib, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxExport, FMX.TMSFNCBloxLayout, FMX.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCPDFLib,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxExport,
  WEBLib.TMSFNCBloxLayout, WEBLib.TMSFNCBloxTemplates,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PaperCaption: TDemoLabel;
    PaperCombo: TDemoComboBox;
    DirectionCaption: TDemoLabel;
    DirectionCombo: TDemoComboBox;
    SizeCaption: TDemoLabel;
    SizeCombo: TDemoComboBox;
    MarginCaption: TDemoLabel;
    MarginCombo: TDemoComboBox;
    SaveButtons: TDemoBox;
    PDFButton: TDemoButton;
    SVGButton: TDemoButton;
    PNGButton: TDemoButton;
    PrintButton: TDemoButton;
    PreviewCard: TDemoCard;
    PagesLabel: TDemoLabel;
    Preview: TPaintBox;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure PaperChange(Sender: TObject);
    procedure PDFButtonClick(Sender: TObject);
    procedure SVGButtonClick(Sender: TObject);
    procedure PNGButtonClick(Sender: TObject);
    procedure PrintButtonClick(Sender: TObject);
    {$IFDEF FMX}
    procedure PreviewPaint(Sender: TObject; Canvas: TCanvas);
    {$ENDIF}
    {$IFNDEF FMX}
    procedure PreviewPaint(Sender: TObject);
    {$ENDIF}
  private
    procedure DrawPages(ACanvas: TCanvas);
    function AskFileName(const AExtension: string; out AFileName: string): Boolean;
    procedure ShowSaved(const AFileName: string);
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
  { the items of PaperCombo, with their width and height in points (1/72 inch) }
  PaperSizes: array[0..2] of TTMSFNCPDFLibPageSize = (psA4, psA3, psLetter);
  PaperSizeNames: array[0..2] of string = ('psA4', 'psA3', 'psLetter');
  PaperWidths: array[0..2] of Integer = (595, 842, 612);
  PaperHeights: array[0..2] of Integer = (842, 1191, 792);
  { the items of DirectionCombo, SizeCombo and MarginCombo }
  Directions: array[0..1] of TTMSFNCPDFLibPageOrientation = (poPortrait, poLandscape);
  DirectionNames: array[0..1] of string = ('poPortrait', 'poLandscape');
  Scalings: array[0..1] of TTMSFNCBloxExportScaling = (besFitToPage, besTiles);
  ScalingNames: array[0..1] of string = ('besFitToPage', 'besTiles');
  Millimetres: array[0..2] of Integer = (0, 10, 20);
  PointsPerMillimetre = 72 / 25.4;
  { the space between the pages of the preview }
  PageGap = 12;
  FirstFileName = 'orders';

resourcestring
  sCode = 'Blox.ExportOptions.PageSize := %s;' + sLineBreak + 'Blox.ExportOptions.PageOrientation := %s;' + sLineBreak +
    'Blox.ExportOptions.Scaling := %s;' + sLineBreak + 'Blox.SaveToPDF(''orders.pdf'');';
  sOnePage = '1 page, %s %s';
  sPages = '%d pages, %s %s';
  sSaved = 'Saved %s';
  sPrinted = 'Sent to the printer';

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  { a page saves a PDF }
  SVGButton.Visible := False;
  PNGButton.Visible := False;
  {$ENDIF}
  TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, dtFlowchart);
  PaperChange(nil);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([PaperCaption, DirectionCaption, SizeCaption, MarginCaption]);
  ColorTexts([PagesLabel], True);
  ColorCards([PreviewCard]);
end;

procedure TForm1.PaperChange(Sender: TObject);
var
  pages: Integer;
  paper, direction, s: string;
begin
  Blox.ExportOptions.PageSize := PaperSizes[PaperCombo.ItemIndex];
  Blox.ExportOptions.PageOrientation := Directions[DirectionCombo.ItemIndex];
  Blox.ExportOptions.Scaling := Scalings[SizeCombo.ItemIndex];
  Blox.ExportOptions.PageMargin := Millimetres[MarginCombo.ItemIndex] * PointsPerMillimetre;

  pages := Blox.ExportPageCount;
  paper := PaperCombo.Items[PaperCombo.ItemIndex];
  direction := LowerCase(DirectionCombo.Items[DirectionCombo.ItemIndex]);
  if pages = 1 then
    s := Format(sOnePage, [paper, direction])
  else
    s := Format(sPages, [pages, paper, direction]);
  PagesLabel.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := s;
  ShowCode(Format(sCode, [PaperSizeNames[PaperCombo.ItemIndex], DirectionNames[DirectionCombo.ItemIndex],
    ScalingNames[SizeCombo.ItemIndex]]));
  Preview.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

{ ---- the preview ---- }

{$IFDEF FMX}
procedure TForm1.PreviewPaint(Sender: TObject; Canvas: TCanvas);
begin
  DrawPages(Canvas);
end;
{$ENDIF}
{$IFNDEF FMX}
procedure TForm1.PreviewPaint(Sender: TObject);
begin
  DrawPages(Preview.Canvas);
end;
{$ENDIF}

{ every page as SaveToPDF and Print make it, side by side in the order of the diagram }
procedure TForm1.DrawPages(ACanvas: TCanvas);
var
  areas: TTMSFNCBloxRectArray;
  columns, rows, I: Integer;
  w, h, x, y, startX, startY, scale, margin: Double;
  g: TTMSFNCGraphics;
begin
  areas := Blox.ExportPageAreas;
  if Length(areas) = 0 then
    Exit;
  columns := 1;
  while (columns < Length(areas)) and (areas[columns].Left > areas[0].Left) do
    Inc(columns);
  rows := Length(areas) div columns;

  w := PaperWidths[PaperCombo.ItemIndex];
  h := PaperHeights[PaperCombo.ItemIndex];
  if Blox.ExportOptions.PageOrientation = poLandscape then
  begin
    w := PaperHeights[PaperCombo.ItemIndex];
    h := PaperWidths[PaperCombo.ItemIndex];
  end;
  scale := Min((Preview.Width - 1 - (columns - 1) * PageGap) / (columns * w),
    (Preview.Height - 1 - (rows - 1) * PageGap) / (rows * h));
  w := w * scale;
  h := h * scale;
  margin := Blox.ExportOptions.PageMargin * scale;
  startX := (Preview.Width - 1 - columns * w - (columns - 1) * PageGap) / 2;
  startY := (Preview.Height - 1 - rows * h - (rows - 1) * PageGap) / 2;

  g := TTMSFNCGraphics.Create(ACanvas);
  try
    for I := 0 to Length(areas) - 1 do
    begin
      x := startX + (I mod columns) * (w + PageGap);
      y := startY + (I div columns) * (h + PageGap);
      g.Fill.Color := gcWhite;
      g.Stroke.Color := gcSilver;
      g.DrawRectangle(x, y, x + w, y + h);
      Blox.ExportPage(g, I, RectF(x + margin, y + margin, x + w - margin, y + h - margin));
    end;
  finally
    g.Free;
  end;
end;

{ ---- the files ---- }

{ the save dialog; on WEB the file is downloaded under this name }
function TForm1.AskFileName(const AExtension: string; out AFileName: string): Boolean;
begin
  AFileName := FirstFileName + AExtension;
  Result := TTMSFNCUtils.SaveFile(AFileName, '*' + AExtension + '|*' + AExtension);
end;

procedure TForm1.ShowSaved(const AFileName: string);
begin
  ShowLastAction(Format(sSaved, [ExtractFileName(AFileName)]));
end;

procedure TForm1.PDFButtonClick(Sender: TObject);
var
  name: string;
begin
  if not AskFileName('.pdf', name) then
    Exit;
  Blox.SaveToPDF(name);
  ShowSaved(name);
end;

procedure TForm1.SVGButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  name: string;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  if not AskFileName('.svg', name) then
    Exit;
  Blox.SaveToSVG(name);
  ShowSaved(name);
  {$ENDIF}
end;

procedure TForm1.PNGButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  name: string;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  if not AskFileName('.png', name) then
    Exit;
  Blox.SaveToImage(name);
  ShowSaved(name);
  {$ENDIF}
end;

procedure TForm1.PrintButtonClick(Sender: TObject);
begin
  if Blox.Print then
    ShowLastAction(sPrinted);
end;

end.
