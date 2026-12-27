unit UDemo;

{ TMS FNC Blox - Flowchart

  An order flow built in code: a shape is created, placed and added to the diagram; a line is anchored to a link point
  of each of its two shapes, so it follows when a shape moves. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DiagramCaption: TDemoLabel;
    LibraryRow: TDemoBox;
    LibraryCheck: TCheckBox;
    LibraryLabel: TDemoLabel;
    ThemeColorsRow: TDemoBox;
    ThemeColorsCheck: TCheckBox;
    ThemeColorsLabel: TDemoLabel;
    ZoomCaption: TDemoLabel;
    ZoomCombo: TDemoComboBox;
    BuildButton: TDemoButton;
    ShapeLibrary: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure LibraryCheckChange(Sender: TObject);
    procedure ThemeColorsCheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ZoomComboChange(Sender: TObject);
    procedure BuildButtonClick(Sender: TObject);
  private
    procedure BuildFlowchart;
    procedure ColorShapes;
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
  { the shapes of the library }
  LibraryFilter = 'Flowchart';
  { the link points of a flowchart shape }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  { the items of ZoomCombo; the first one fits the diagram in the window }
  Zooms: array[0..3] of Double = (0, 0.75, 1, 1.5);

resourcestring
  sBuilt = 'Built %d shapes and %d lines';
  sYes = 'Yes';
  sNo = 'No';
  sZoom = 'Zoom %d %%';
  sThemeColors = 'The shapes have the colors of the theme';
  sOwnColors = 'The shapes have colors of their own';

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
  ShapeLibrary.Filter := LibraryFilter;
  BuildFlowchart;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([DiagramCaption, LibraryLabel, ThemeColorsLabel, ZoomCaption]);
end;

procedure TForm1.BuildFlowchart;

  function AddShape(AClass: TTMSFNCBloxElementClass; const AText: string;
    ALeft, ATop, AWidth, AHeight: Double): TTMSFNCBloxBlock;
  begin
    Result := AClass.Create as TTMSFNCBloxBlock;
    Result.SetBounds(ALeft, ATop, AWidth, AHeight);
    Result.Text := AText;
    Blox.Blox.Add(Result);
  end;

  procedure AddLine(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer; const AText: string = '');
  var
    l: TTMSFNCBloxLine;
  begin
    l := TTMSFNCBloxDFDDataFlowLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    l.Routing := lrOrthogonal;
    l.Text := AText;
    Blox.Blox.Add(l);
  end;

var
  order, check, stock, parts, ship, done: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    order := AddShape(TTMSFNCBloxFlowTerminalBlock, 'Order in', 20, 50, 120, 50);
    check := AddShape(TTMSFNCBloxFlowActionBlock, 'Check stock', 200, 50, 140, 50);
    stock := AddShape(TTMSFNCBloxFlowDecisionBlock, 'In stock?', 400, 30, 140, 90);
    parts := AddShape(TTMSFNCBloxFlowActionBlock, 'Order parts', 200, 230, 140, 50);
    ship := AddShape(TTMSFNCBloxFlowActionBlock, 'Ship order', 400, 230, 140, 50);
    done := AddShape(TTMSFNCBloxFlowTerminalBlock, 'Done', 410, 370, 120, 50);
    AddLine(order, check, lpRight, lpLeft);
    AddLine(check, stock, lpRight, lpLeft);
    AddLine(stock, ship, lpBottom, lpTop, sYes);
    AddLine(stock, parts, lpRight, lpTop, sNo);
    AddLine(parts, ship, lpRight, lpLeft);
    AddLine(ship, done, lpBottom, lpTop);
    ColorShapes;
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  ShowLastAction(Format(sBuilt, [Blox.Blox.BlockCount, Blox.Blox.LinkCount]));
end;

{ colors of their own stay under every theme; white and black, the defaults of a shape, take the colors of the theme }
procedure TForm1.ColorShapes;
var
  I: Integer;
  color, text: TTMSFNCGraphicsColor;
begin
  text := gcMidnightblue;
  if IsOn(ThemeColorsCheck) then
    text := gcBlack;
  Blox.BeginUpdate;
  try
    for I := 0 to Blox.Blox.BlockCount - 1 do
    begin
      if IsOn(ThemeColorsCheck) then
        color := gcWhite
      else if Blox.Blox.Blocks[I] is TTMSFNCBloxFlowTerminalBlock then
        color := gcLightgreen
      else if Blox.Blox.Blocks[I] is TTMSFNCBloxFlowDecisionBlock then
        color := gcMoccasin
      else
        color := gcLightskyblue;
      Blox.Blox.Blocks[I].FillColor := color;
      Blox.Blox.Blocks[I].TextColor := text;
    end;
  finally
    Blox.EndUpdate;
  end;
end;

procedure TForm1.LibraryCheckChange(Sender: TObject);
begin
  ShapeLibrary.Visible := IsOn(LibraryCheck);
end;

procedure TForm1.ThemeColorsCheckChange(Sender: TObject);
begin
  ColorShapes;
  if IsOn(ThemeColorsCheck) then
    ShowLastAction(sThemeColors)
  else
    ShowLastAction(sOwnColors);
end;

{ the text beside a check box switches it too }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  if Sender = LibraryLabel then
    SetOn(LibraryCheck, not IsOn(LibraryCheck))
  else
    SetOn(ThemeColorsCheck, not IsOn(ThemeColorsCheck));
end;

procedure TForm1.ZoomComboChange(Sender: TObject);
begin
  if ZoomCombo.ItemIndex = 0 then
    Blox.Presenter.ZoomToFit
  else
    Blox.Zoom := Zooms[ZoomCombo.ItemIndex];
  ShowLastAction(Format(sZoom, [Round(Blox.Zoom * 100)]));
end;

procedure TForm1.BuildButtonClick(Sender: TObject);
begin
  BuildFlowchart;
end;

end.
