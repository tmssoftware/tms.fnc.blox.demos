unit UDemo;

{ TMS FNC Blox - Layout and Export

  Features: the automatic layout and the routing of lines, then the diagram on paper. Blox.Layout holds the kind, the
  direction and the spacing, ApplyLayout arranges the shapes as one undo step and RouteLines leads the lines around
  them. Blox.ExportOptions holds the range, the scaling and the paper; ExportPage draws a page of it on any canvas
  (here the preview on the right), SaveToPDF, SaveToSVG and Print use the same pages. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, System.IOUtils, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCPDFLib, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxExport, VCL.TMSFNCBloxLayout, VCL.TMSFNCBloxCoreTypes,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesFlowChart,
  VCL.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, System.IOUtils, FMX.Types, FMX.Graphics,
  FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPDFLib,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxExport, FMX.TMSFNCBloxLayout, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesDFD,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCPDFLib, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor, WEBLib.TMSFNCBloxExport,
  WEBLib.TMSFNCBloxLayout, WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDFD,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF FMX}
  TDemoScroll = TVertScrollBox;
  {$ELSE}
  TDemoScroll = TScrollBox;
  {$ENDIF}

  TForm1 = class(TDemoFrameForm)
    SettingsScroll: TDemoScroll;
    LayoutTitle: TDemoLabel;
    DiagramRow: TDemoBox;
    DiagramLabel: TDemoLabel;
    DiagramCombo: TDemoComboBox;
    KindRow: TDemoBox;
    KindLabel: TDemoLabel;
    KindCombo: TDemoComboBox;
    DirectionRow: TDemoBox;
    DirectionLabel: TDemoLabel;
    DirectionCombo: TDemoComboBox;
    SpacingRow: TDemoBox;
    SpacingLabel: TDemoLabel;
    SpacingCombo: TDemoComboBox;
    LinesRow: TDemoBox;
    LinesLabel: TDemoLabel;
    LinesCombo: TDemoComboBox;
    LayoutButtons: TDemoBox;
    MixButton: TDemoButton;
    LayoutButton: TDemoButton;
    UndoButton: TDemoButton;
    PaperTitle: TDemoLabel;
    RangeRow: TDemoBox;
    RangeLabel: TDemoLabel;
    RangeCombo: TDemoComboBox;
    ScalingRow: TDemoBox;
    ScalingLabel: TDemoLabel;
    ScalingCombo: TDemoComboBox;
    PaperRow: TDemoBox;
    PaperLabel: TDemoLabel;
    PaperCombo: TDemoComboBox;
    OrientationRow: TDemoBox;
    OrientationLabel: TDemoLabel;
    OrientationCombo: TDemoComboBox;
    PaperCard: TDemoCard;
    PageHeader: TDemoBox;
    NextButton: TDemoButton;
    PreviousButton: TDemoButton;
    PageLabel: TDemoLabel;
    ExportButtons: TDemoBox;
    PDFButton: TDemoButton;
    ImageButton: TDemoButton;
    SVGButton: TDemoButton;
    PrintButton: TDemoButton;
    Preview: TPaintBox;
    DiagramBox: TDemoBox;
    DiagramHeader: TDemoBox;
    EditButton: TDemoButton;
    DiagramTitle: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure DiagramComboChange(Sender: TObject);
    procedure LayoutChange(Sender: TObject);
    procedure MixButtonClick(Sender: TObject);
    procedure LayoutButtonClick(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
    procedure PaperChange(Sender: TObject);
    procedure PreviousButtonClick(Sender: TObject);
    procedure NextButtonClick(Sender: TObject);
    procedure PDFButtonClick(Sender: TObject);
    procedure ImageButtonClick(Sender: TObject);
    procedure SVGButtonClick(Sender: TObject);
    procedure PrintButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure BloxChanged(Sender: TObject);
    {$IFDEF FMX}
    procedure PreviewPaint(Sender: TObject; Canvas: TCanvas);
    {$ENDIF}
    {$IFNDEF FMX}
    procedure PreviewPaint(Sender: TObject);
    {$ENDIF}
  private
    { the page of the preview, from 0 }
    FPage: Integer;
    FUpdating: Boolean;
    procedure BuildDiagram(const ALinks: array of string);
    procedure MixShapes;
    procedure LayOutDiagram;
    procedure SetLines(ARouting: TTMSFNCBloxLineRouting; AStyle: TTMSFNCBloxLineStyle);
    procedure ShowDiagram;
    procedure ShowState;
    procedure DrawPreview(ACanvas: TCanvas);
    procedure EditorClosed(AValue: TModalResult);
    {$IFNDEF WEBLIB}
    function ExportFile(const AExtension: string): string;
    procedure FileSaved(const AFileName: string);
    {$ENDIF}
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
  { the two diagrams: every line links two shapes; a shape is made where its name comes first }
  SoftwareLinks: array[0..18] of string = ('Web shop>Orders', 'Web shop>Search', 'Web shop>Sign in',
    'Mobile app>Orders', 'Mobile app>Sign in', 'Mobile app>Messages', 'Back office>Orders', 'Back office>Reports',
    'Orders>Payments', 'Orders>Stock', 'Orders>Messages', 'Search>Stock', 'Reports>Stock', 'Reports>Archive',
    'Payments>Order data', 'Stock>Product data', 'Archive>Order data', 'Sign in>Customer data',
    'Messages>Customer data');
  BicycleLinks: array[0..15] of string = ('Bicycle>Frame', 'Bicycle>Wheels', 'Bicycle>Drive', 'Bicycle>Steering',
    'Frame>Seat post', 'Frame>Fork', 'Wheels>Rim', 'Wheels>Hub', 'Wheels>Tyre', 'Drive>Crank', 'Drive>Chain',
    'Drive>Gears', 'Steering>Handlebar', 'Steering>Brakes', 'Seat post>Saddle', 'Crank>Pedals');
  LinkSeparator = '>';
  DataName = 'data';
  ShapeWidth = 116;
  ShapeHeight = 48;
  { the grid of Mix up }
  MixColumns = 5;
  MixStepX = 170;
  MixStepY = 110;
  FitMargin = 24;

  { the item of DiagramCombo }
  DiagramBicycle = 1;
  { the items of KindCombo, DirectionCombo and SpacingCombo }
  Kinds: array[0..2] of TTMSFNCBloxLayoutKind = (blkTree, blkLayered, blkOrgChart);
  Directions: array[0..3] of TTMSFNCBloxLayoutDirection = (ldDown, ldRight, ldUp, ldLeft);
  LayerSpacings: array[0..2] of Integer = (28, 48, 90);
  ShapeSpacings: array[0..2] of Integer = (16, 32, 64);
  { the first item of LinesCombo }
  LinesAround = 0;
  { the items of RangeCombo, ScalingCombo, PaperCombo and OrientationCombo }
  Ranges: array[0..1] of TTMSFNCBloxExportRange = (berAll, berSelection);
  Scalings: array[0..2] of TTMSFNCBloxExportScaling = (besFitToPage, besActualSize, besTiles);
  PaperSizes: array[0..2] of TTMSFNCPDFLibPageSize = (psA4, psA3, psLetter);
  { their width and height in points (1/72 inch), as PageMargin }
  PaperWidths: array[0..2] of Integer = (595, 842, 612);
  PaperHeights: array[0..2] of Integer = (842, 1191, 792);
  Landscape = 1;

  ExportName = 'Blox Layout and Export';

resourcestring
  sState = '%d shapes, %d lines';
  sPage = 'Page %d of %d';
  sNoPage = 'Nothing selected';
  sLaidOut = 'Laid out as %s: one undo step';
  sLayered = 'Laid out with %d crossing lines';
  sMix = 'Mix up';
  sMixed = 'Mixed up: now lay it out';
  sUndone = 'One step back';
  sEdited = 'The diagram editor wrote its changes back';
  {$IFDEF WEBLIB}
  sDownloaded = '%s is downloaded';
  {$ELSE}
  sSaved = 'Saved %s in your documents folder';
  {$ENDIF}

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  { a page downloads a PDF }
  ImageButton.Visible := False;
  SVGButton.Visible := False;
  {$ENDIF}
  PaperChange(nil);
  ShowDiagram;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([LayoutTitle, DiagramLabel, KindLabel, DirectionLabel, SpacingLabel, LinesLabel, PaperTitle, RangeLabel,
    ScalingLabel, PaperLabel, OrientationLabel, PageLabel, DiagramTitle]);
  ColorCards([PaperCard]);
  {$IFNDEF FMX}
  SettingsScroll.Color := SettingsPanel.Color;
  {$ENDIF}
end;

{ ---- the diagram ---- }

procedure TForm1.DiagramComboChange(Sender: TObject);
begin
  if DiagramCombo.ItemIndex = DiagramBicycle then
    KindCombo.ItemIndex := 0
  else
    KindCombo.ItemIndex := 1;
  ShowDiagram;
end;

{ a new diagram, mixed up and laid out: Undo shows it as it was before the layout }
procedure TForm1.ShowDiagram;
begin
  FUpdating := True;
  try
    if DiagramCombo.ItemIndex = DiagramBicycle then
      BuildDiagram(BicycleLinks)
    else
      BuildDiagram(SoftwareLinks);
    MixShapes;
    Blox.Presenter.ClearUndoStack;
  finally
    FUpdating := False;
  end;
  LayoutChange(nil);
end;

procedure TForm1.BuildDiagram(const ALinks: array of string);
var
  I, p: Integer;
  names: TStringList;
  l: TTMSFNCBloxLine;

  { the shape of AName: a root is a terminal, data a database, the rest an action }
  function ShapeOf(const AName: string; AIsSource: Boolean): TTMSFNCBloxBlock;
  var
    n: Integer;
  begin
    n := names.IndexOf(AName);
    if n >= 0 then
    begin
      Result := names.Objects[n] as TTMSFNCBloxBlock;
      Exit;
    end;
    if Pos(DataName, AName) > 0 then
      Result := TTMSFNCBloxFlowDatabaseBlock.Create
    else if AIsSource then
      Result := TTMSFNCBloxFlowTerminalBlock.Create
    else
      Result := TTMSFNCBloxFlowActionBlock.Create;
    Result.SetBounds(0, 0, ShapeWidth, ShapeHeight);
    Result.Text := AName;
    Blox.Blox.Add(Result);
    names.AddObject(AName, Result);
  end;

begin
  names := TStringList.Create;
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    for I := 0 to Length(ALinks) - 1 do
    begin
      p := Pos(LinkSeparator, ALinks[I]);
      l := TTMSFNCBloxDFDDataFlowLine.Create;
      { the layout moves both ends to the sides that suit its direction }
      l.SourceLinkPoint.AnchorLink := ShapeOf(Copy(ALinks[I], 1, p - 1), True).LinkPoints[0];
      l.TargetLinkPoint.AnchorLink := ShapeOf(Copy(ALinks[I], p + 1, MaxInt), False).LinkPoints[0];
      Blox.Blox.Add(l);
    end;
  finally
    Blox.EndUpdate;
    names.Free;
  end;
end;

{ the shapes in an order that has nothing to do with their lines }
procedure TForm1.MixShapes;
var
  I, j, n, place: Integer;
  places: array of Integer;
begin
  n := Blox.Blox.BlockCount;
  SetLength(places, n);
  for I := 0 to n - 1 do
    places[I] := I;
  Blox.BeginUpdate;
  try
    for I := n - 1 downto 0 do
    begin
      j := Random(I + 1);
      place := places[j];
      places[j] := places[I];
      Blox.Blox.Blocks[I].Left := (place mod MixColumns) * MixStepX;
      Blox.Blox.Blocks[I].Top := (place div MixColumns) * MixStepY;
    end;
  finally
    Blox.EndUpdate;
  end;
end;

procedure TForm1.LayoutChange(Sender: TObject);
begin
  if FUpdating then
    Exit;
  Blox.Layout.Kind := Kinds[KindCombo.ItemIndex];
  Blox.Layout.Direction := Directions[DirectionCombo.ItemIndex];
  Blox.Layout.LayerSpacing := LayerSpacings[SpacingCombo.ItemIndex];
  Blox.Layout.ShapeSpacing := ShapeSpacings[SpacingCombo.ItemIndex];
  Blox.Layout.RouteAfterLayout := LinesCombo.ItemIndex = LinesAround;
  LayOutDiagram;
end;

procedure TForm1.LayoutButtonClick(Sender: TObject);
begin
  LayOutDiagram;
end;

procedure TForm1.LayOutDiagram;
begin
  if LinesCombo.ItemIndex = LinesAround then
    SetLines(lrOrthogonal, lsSideLine)
  else
    SetLines(lrNone, lsLine);
  Blox.ApplyLayout;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  { the layered layout looks for the order with the fewest crossings }
  if Blox.Layout.Kind = blkLayered then
    ShowLastAction(Format(sLayered, [Blox.Layout.Crossings]))
  else
    ShowLastAction(Format(sLaidOut, [KindCombo.Items[KindCombo.ItemIndex]]));
  ShowState;
end;

procedure TForm1.SetLines(ARouting: TTMSFNCBloxLineRouting; AStyle: TTMSFNCBloxLineStyle);
var
  I: Integer;
  l: TTMSFNCBloxLine;
begin
  Blox.BeginUpdate;
  try
    for I := 0 to Blox.Blox.ElementCount - 1 do
      if Blox.Blox.Elements[I] is TTMSFNCBloxLine then
      begin
        l := Blox.Blox.Elements[I] as TTMSFNCBloxLine;
        { a routed line ignores its style: the style first when the routing goes on, last when it goes off }
        if ARouting = lrNone then
          l.Routing := lrNone;
        l.LineStyle := AStyle;
        l.Routing := ARouting;
      end;
  finally
    Blox.EndUpdate;
  end;
end;

procedure TForm1.MixButtonClick(Sender: TObject);
begin
  MixShapes;
  Blox.Presenter.PushUndoStack(sMix);
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(sMixed);
  ShowState;
end;

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  Blox.Presenter.Undo;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(sUndone);
end;

procedure TForm1.BloxChanged(Sender: TObject);
begin
  if not FUpdating then
    ShowState;
end;

{ the editor window works on a copy; OK writes the diagram back }
procedure TForm1.EditButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  BloxEditor.Execute(@EditorClosed);
  {$ELSE}
  EditorClosed(BloxEditor.Execute);
  {$ENDIF}
end;

procedure TForm1.EditorClosed(AValue: TModalResult);
begin
  if AValue <> mrOk then
    Exit;
  ShowLastAction(sEdited);
  ShowState;
end;

{ ---- the paper ---- }

procedure TForm1.PaperChange(Sender: TObject);
begin
  Blox.ExportOptions.Range := Ranges[RangeCombo.ItemIndex];
  Blox.ExportOptions.Scaling := Scalings[ScalingCombo.ItemIndex];
  Blox.ExportOptions.PageSize := PaperSizes[PaperCombo.ItemIndex];
  if OrientationCombo.ItemIndex = Landscape then
    Blox.ExportOptions.PageOrientation := poLandscape
  else
    Blox.ExportOptions.PageOrientation := poPortrait;
  FPage := 0;
  ShowState;
end;

procedure TForm1.PreviousButtonClick(Sender: TObject);
begin
  Dec(FPage);
  ShowState;
end;

procedure TForm1.NextButtonClick(Sender: TObject);
begin
  Inc(FPage);
  ShowState;
end;

{ the figures of the diagram, the page of the preview and the buttons that have something to do }
procedure TForm1.ShowState;
var
  pages, shapes: Integer;
begin
  shapes := Blox.Blox.BlockCount;
  SetLabelText(DiagramTitle, Format(sState, [shapes, Blox.Blox.ElementCount - shapes]));
  UndoButton.Enabled := Blox.Presenter.CanUndo;

  pages := 0;
  if (RangeCombo.ItemIndex = 0) or (Blox.Presenter.SelectedCount > 0) then
    pages := Blox.ExportPageCount;
  FPage := Max(0, Min(FPage, pages - 1));
  if pages = 0 then
    SetLabelText(PageLabel, sNoPage)
  else
    SetLabelText(PageLabel, Format(sPage, [FPage + 1, pages]));
  PreviousButton.Enabled := FPage > 0;
  NextButton.Enabled := FPage < pages - 1;
  PDFButton.Enabled := pages > 0;
  SVGButton.Enabled := pages > 0;
  PrintButton.Enabled := pages > 0;
  Preview.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

{$IFDEF FMX}
procedure TForm1.PreviewPaint(Sender: TObject; Canvas: TCanvas);
begin
  DrawPreview(Canvas);
end;
{$ENDIF}
{$IFNDEF FMX}
procedure TForm1.PreviewPaint(Sender: TObject);
begin
  DrawPreview(Preview.Canvas);
end;
{$ENDIF}

{ the page as SaveToPDF and Print make it: the paper in proportion, and on it the page within its margins }
procedure TForm1.DrawPreview(ACanvas: TCanvas);
var
  g: TTMSFNCGraphics;
  w, h, x, y, scale, margin: Double;
begin
  w := PaperWidths[PaperCombo.ItemIndex];
  h := PaperHeights[PaperCombo.ItemIndex];
  if OrientationCombo.ItemIndex = Landscape then
  begin
    w := PaperHeights[PaperCombo.ItemIndex];
    h := PaperWidths[PaperCombo.ItemIndex];
  end;
  scale := Min((Preview.Width - 1) / w, (Preview.Height - 1) / h);
  w := w * scale;
  h := h * scale;
  x := (Preview.Width - 1 - w) / 2;
  y := (Preview.Height - 1 - h) / 2;
  margin := Blox.ExportOptions.PageMargin * scale;
  g := TTMSFNCGraphics.Create(ACanvas);
  try
    g.Fill.Color := gcWhite;
    g.Stroke.Color := gcSilver;
    g.DrawRectangle(x, y, x + w, y + h);
    if PDFButton.Enabled then
      Blox.ExportPage(g, FPage, RectF(x + margin, y + margin, x + w - margin, y + h - margin));
  finally
    g.Free;
  end;
end;

{$IFNDEF WEBLIB}
function TForm1.ExportFile(const AExtension: string): string;
begin
  Result := System.IOUtils.TPath.Combine(TTMSFNCUtils.GetDocumentsPath, ExportName + AExtension);
end;

procedure TForm1.FileSaved(const AFileName: string);
begin
  ShowLastAction(Format(sSaved, [ExtractFileName(AFileName)]));
  TTMSFNCUtils.OpenFile(AFileName);
end;
{$ENDIF}

procedure TForm1.PDFButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  Blox.SaveToPDF(ExportName + '.pdf');
  ShowLastAction(Format(sDownloaded, [ExportName + '.pdf']));
  {$ELSE}
  Blox.SaveToPDF(ExportFile('.pdf'));
  FileSaved(ExportFile('.pdf'));
  {$ENDIF}
end;

{ the picture is the diagram itself, without the paper }
procedure TForm1.ImageButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Blox.SaveToImage(ExportFile('.png'));
  FileSaved(ExportFile('.png'));
  {$ENDIF}
end;

procedure TForm1.SVGButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Blox.SaveToSVG(ExportFile('.svg'));
  FileSaved(ExportFile('.svg'));
  {$ENDIF}
end;

procedure TForm1.PrintButtonClick(Sender: TObject);
begin
  Blox.Print;
end;

end.
