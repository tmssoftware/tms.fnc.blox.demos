unit UDemo;

{ TMS FNC Blox - Flowchart

  A video upload flowchart built in code: flowchart blocks (terminal, action, decision) added to Blox, linked with data
  flow lines between their link points (top, bottom, left, right), with a text on the lines out of the decision. The
  diagram is drawn in its own colours (fill, outline and text set on every shape) or in the colours of the theme,
  which every shape without colours of its own takes (demo-colors: the shapes and lines of "Own colours"). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.IOUtils, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  Vcl.ExtCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxCoreTypes,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.IOUtils, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ColorsCaption: TDemoLabel;
    ColorsCombo: TDemoComboBox;
    ViewCaption: TDemoLabel;
    ViewRow: TDemoBox;
    FitButton: TDemoButton;
    ActualSizeButton: TDemoButton;
    LibraryCombo: TDemoComboBox;
    ExportCaption: TDemoLabel;
    SaveImageButton: TDemoButton;
    LibraryCard: TDemoCard;
    LibraryTitle: TDemoLabel;
    Selector: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure ColorsComboChange(Sender: TObject);
    procedure FitButtonClick(Sender: TObject);
    procedure ActualSizeButtonClick(Sender: TObject);
    procedure LibraryComboChange(Sender: TObject);
    procedure SaveImageButtonClick(Sender: TObject);
  private
    procedure BuildFlowchart(AOwnColors: Boolean);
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
  {$IFDEF VCL}VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDFD{$ENDIF};

const
  { the items of ColorsCombo }
  OwnColors = 0;
  { the flowchart blocks link at the middle of their top, bottom, left and right side }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  FitMargin = 24;
  ImageName = 'Blox Flowchart.png';

resourcestring
  sYes = 'Yes';
  sNo = 'No';
  sOwnColors = 'Every shape and line has colours of its own';
  sThemeColors = 'The shapes take the colours of the theme';
  sSaved = 'Saved %s in your documents folder';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildFlowchart(True);
  ShowLastAction(sOwnColors);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ColorsCaption, ViewCaption, ExportCaption, LibraryTitle]);
  ColorCards([LibraryCard]);
end;

{ start, edit, a decision on the size (too large: compress and edit again), choose the file, add a title, upload }
procedure TForm1.BuildFlowchart(AOwnColors: Boolean);
var
  terminalColor, actionColor, decisionColor: TTMSFNCGraphicsColor;

  function AddStep(AClass: TTMSFNCBloxElementClass; const AText: string; ALeft, ATop: Double;
    AColor: TTMSFNCGraphicsColor): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Width := 170;
    Result.Height := 56;
    Result.Text := AText;
    if AOwnColors then
    begin
      Result.FillColor := AColor;
      Result.StrokeColor := AColor;
      Result.TextColor := gcWhite;
      Result.FontStyle := [xsBold];
    end;
    Blox.Blox.Add(Result);
  end;

  procedure AddFlow(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer; const AText: string = '');
  var
    l: TTMSFNCBloxLine;
  begin
    l := TTMSFNCBloxDFDDataFlowLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    l.Text := AText;
    if AOwnColors then
    begin
      l.StrokeColor := actionColor;
      l.StrokeWidth := 3;
      l.FontStyle := [xsBold];
    end;
    Blox.Blox.Add(l);
  end;

var
  start, edit, size, compress, choose, title, upload: TTMSFNCBloxBlock;
begin
  terminalColor := MakeGraphicsColor(246, 62, 74);
  actionColor := MakeGraphicsColor(23, 110, 168);
  decisionColor := MakeGraphicsColor(33, 183, 131);
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    start := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Start', 60, 20, terminalColor);
    edit := AddStep(TTMSFNCBloxFlowActionBlock, 'Edit the video', 60, 110, actionColor);
    size := AddStep(TTMSFNCBloxFlowDecisionBlock, 'Smaller than 2 GB?', 60, 190, decisionColor);
    compress := AddStep(TTMSFNCBloxFlowActionBlock, 'Compress the video', 310, 200, actionColor);
    choose := AddStep(TTMSFNCBloxFlowActionBlock, 'Choose the file', 60, 310, actionColor);
    title := AddStep(TTMSFNCBloxFlowActionBlock, 'Add a title and tags', 60, 400, actionColor);
    upload := AddStep(TTMSFNCBloxFlowTerminalBlock, 'Upload', 60, 490, terminalColor);
    size.Height := 76;
    AddFlow(start, edit, lpBottom, lpTop);
    AddFlow(edit, size, lpBottom, lpTop);
    AddFlow(size, compress, lpRight, lpLeft, sNo);
    AddFlow(compress, edit, lpTop, lpRight);
    AddFlow(size, choose, lpBottom, lpTop, sYes);
    AddFlow(choose, title, lpBottom, lpTop);
    AddFlow(title, upload, lpBottom, lpTop);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

procedure TForm1.ColorsComboChange(Sender: TObject);
begin
  BuildFlowchart(ColorsCombo.ItemIndex = OwnColors);
  if ColorsCombo.ItemIndex = OwnColors then
    ShowLastAction(sOwnColors)
  else
    ShowLastAction(sThemeColors);
end;

procedure TForm1.FitButtonClick(Sender: TObject);
begin
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ActualSizeButtonClick(Sender: TObject);
begin
  Blox.Zoom := 1;
end;

{ the shape library comes and goes; the diagram takes the room }
procedure TForm1.LibraryComboChange(Sender: TObject);
begin
  LibraryCard.Visible := LibraryCombo.ItemIndex = 0;
end;

procedure TForm1.SaveImageButtonClick(Sender: TObject);
var
  fn: string;
begin
  fn := System.IOUtils.TPath.Combine(TTMSFNCUtils.GetDocumentsPath, ImageName);
  Blox.SaveToImage(fn);
  ShowLastAction(Format(sSaved, [ImageName]));
  TTMSFNCUtils.OpenFile(fn);
end;

end.
