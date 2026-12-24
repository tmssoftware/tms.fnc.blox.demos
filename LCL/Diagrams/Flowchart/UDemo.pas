unit UDemo;

{ TMS FNC Blox - Flowchart (LCL)

  A video upload flowchart built in code: flowchart blocks (terminal, action, decision) added to Blox, linked with data
  flow lines between their link points (top, bottom, left, right), with a text on the lines out of the decision. The
  diagram is drawn in its own colours (fill, outline and text set on every shape) or in the default colours. The form
  has the layout of the other Blox demos: the header, the settings on the left, the shape library and the diagram. }

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, StdCtrls, ExtCtrls,
  LCLTMSFNCTypes, LCLTMSFNCUtils, LCLTMSFNCGraphics, LCLTMSFNCGraphicsTypes, LCLTMSFNCBloxControl,
  LCLTMSFNCBloxSelector, LCLTMSFNCBloxCoreTypes, LCLTMSFNCBloxCoreElement, LCLTMSFNCBloxCoreBlock,
  LCLTMSFNCBloxCoreLine;

type

  { TForm1 }

  TForm1 = class(TForm)
    DemoHeader: TPanel;
    DemoCrumb: TLabel;
    DemoTitle: TLabel;
    DemoDescription: TLabel;
    SettingsPanel: TPanel;
    ColorsCaption: TLabel;
    ColorsCombo: TComboBox;
    ViewCaption: TLabel;
    ViewRow: TPanel;
    FitButton: TButton;
    ActualSizeButton: TButton;
    LibraryCombo: TComboBox;
    ExportCaption: TLabel;
    SaveImageButton: TButton;
    LastActionCaption: TLabel;
    LastActionText: TLabel;
    LibraryPanel: TPanel;
    LibraryTitle: TLabel;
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
    procedure ShowLastAction(const AText: string);
  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

uses
  LCLTMSFNCBloxShapesFlowChart, LCLTMSFNCBloxShapesDFD;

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
  sDefaultColors = 'The shapes take the default colours';
  sSaved = 'Saved %s in your documents folder';

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildFlowchart(True);
  ShowLastAction(sOwnColors);
end;

procedure TForm1.ShowLastAction(const AText: string);
begin
  LastActionText.Caption := AText;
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
end;

procedure TForm1.ColorsComboChange(Sender: TObject);
begin
  BuildFlowchart(ColorsCombo.ItemIndex = OwnColors);
  if ColorsCombo.ItemIndex = OwnColors then
    ShowLastAction(sOwnColors)
  else
    ShowLastAction(sDefaultColors);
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
  LibraryPanel.Visible := LibraryCombo.ItemIndex = 0;
end;

procedure TForm1.SaveImageButtonClick(Sender: TObject);
var
  fn: string;
begin
  fn := IncludeTrailingPathDelimiter(TTMSFNCUtils.GetDocumentsPath) + ImageName;
  Blox.SaveToImage(fn);
  ShowLastAction(Format(sSaved, [ImageName]));
  TTMSFNCUtils.OpenFile(fn);
end;

end.
