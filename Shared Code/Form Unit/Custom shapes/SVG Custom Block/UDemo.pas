unit UDemo;

{ TMS FNC Blox - SVG Custom Block

  Solar panels and a converter: two blocks written for this demo that show an SVG picture instead of an outline
  (Picture, loaded from the file next to the project; on WEB deployed next to the page). They keep their proportions
  (crKeepRatio) and have one link point, where the cable connects. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, System.Math,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine,
  VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxCoreTextCell, VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, System.Math, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxCoreTextCell,
  FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCLooks, Math,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLinkPoint, WEBLib.TMSFNCBloxCoreTextCell,
  WEBLib.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  { a block that shows an SVG picture instead of an outline }
  TPictureBlock = class(TTMSFNCBloxBlock)
  protected
    procedure LoadPicture(const AFileName: string);
  public
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  end;

  { a solar panel: its cable leaves at the bottom }
  TSolarPanelBlock = class(TPictureBlock)
  public
    constructor Create; override;
  end;

  { the converter: the cables come in at the top, its text stands beside the picture }
  TConverterBlock = class(TPictureBlock)
  public
    constructor Create; override;
  end;

  TForm1 = class(TDemoFrameForm)
    PanelsCaption: TDemoLabel;
    PanelsRow: TDemoBox;
    RemoveButton: TDemoButton;
    AddButton: TDemoButton;
    RatioRow: TDemoBox;
    RatioCheck: TCheckBox;
    RatioLabel: TDemoLabel;
    PowerNote: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure BloxElementsChange(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxModified(Sender: TObject);
    procedure BloxUndoRedo(Sender: TObject);
    procedure RemoveButtonClick(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure SetProportions(Sender: TObject);
    procedure RatioLabelClick(Sender: TObject);
  private
    procedure BuildField(APanels: Integer);
    function PanelCount: Integer;
    procedure ShowPower;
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

const
  SolarCategory = 'Solar energy';
  StartPanels = 4;
  MaxPanels = 8;
  { the power of a panel in kilowatt }
  PanelPower = 0.4;
  { the panel ends at this part of the height of its picture }
  PanelBottom = 0.7;
  PanelSize = 90;
  PanelStep = 130;
  FieldLeft = 15;
  PanelTop = 15;
  ConverterTop = 145;

resourcestring
  sConverter = 'Converter: %.1f kW';
  sPanels = 'Panels: %d';

{ TPictureBlock }

procedure TPictureBlock.LoadPicture(const AFileName: string);
var
  f: string;
begin
  f := DemoFile(AFileName);
  if f <> '' then
    Picture.{$IFDEF WEBLIB}LoadFromURL{$ELSE}LoadFromFile{$ENDIF}(f);
end;

{ the picture is the shape: no outline }
procedure TPictureBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
begin
  inherited;
  APath.Reset;
end;

{ TSolarPanelBlock }

constructor TSolarPanelBlock.Create;
begin
  inherited;
  Restrictions := [crKeepRatio];
  LoadPicture('solar-panel.svg');
  LinkPoints.Clear;
  LinkPoints.AddLink((OriginalRect.Left + OriginalRect.Right) / 2, OriginalRect.Bottom * PanelBottom, aoDown);
end;

{ TConverterBlock }

constructor TConverterBlock.Create;
begin
  inherited;
  Restrictions := [crKeepRatio];
  LoadPicture('electric-meter.svg');
  { in percent of the block: beside the picture }
  TextCells[0].SetBounds(105, 0, 200, 100);
  TextCells[0].Alignment := TTMSFNCBloxAlignment.taLeftJustify;
  TextCells[0].VertAlign := TTMSFNCBloxVertAlign.vaCenter;
  LinkPoints.Clear;
  LinkPoints.AddLink((OriginalRect.Left + OriginalRect.Right) / 2, OriginalRect.Top, aoUp);
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildField(StartPanels);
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
  ColorTexts([PanelsCaption, RatioLabel]);
  ColorTexts([PowerNote], True);
end;

{ a registered block can be copied, undone and loaded with a diagram; a selector lists it in its category }
procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TSolarPanelBlock, '', 'Solar panel', SolarCategory);
  RegisterElement(TConverterBlock, '', 'Converter', SolarCategory);
end;

{ a row of panels, each with a cable to the converter under the middle of the row }
procedure TForm1.BuildField(APanels: Integer);
var
  I: Integer;
  converter, panel: TTMSFNCBloxBlock;
  cable: TTMSFNCBloxSideLine;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    converter := TConverterBlock.Create;
    converter.Width := PanelSize;
    converter.Height := PanelSize;
    converter.Left := FieldLeft + (APanels - 1) * PanelStep / 2;
    converter.Top := ConverterTop;
    Blox.Blox.Add(converter);
    for I := 0 to APanels - 1 do
    begin
      panel := TSolarPanelBlock.Create;
      panel.Width := PanelSize;
      panel.Height := PanelSize;
      panel.Left := FieldLeft + I * PanelStep;
      panel.Top := PanelTop;
      Blox.Blox.Add(panel);
      cable := TTMSFNCBloxSideLine.Create;
      cable.SourceLinkPoint.AnchorLink := panel.LinkPoints[0];
      cable.TargetLinkPoint.AnchorLink := converter.LinkPoints[0];
      Blox.Blox.Add(cable);
    end;
  finally
    Blox.EndUpdate;
  end;
  SetProportions(nil);
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.ZoomToFit;
  ShowPower;
  ShowLastAction(Format(sPanels, [APanels]));
end;

function TForm1.PanelCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Blox.Blox.BlockCount - 1 do
    if Blox.Blox.Blocks[I] is TSolarPanelBlock then
      Inc(Result);
end;

{ the text of the converter and the buttons: the panels in the diagram, also after a copy or a delete by the user }
procedure TForm1.ShowPower;
var
  I: Integer;
  b: TTMSFNCBloxBlock;
  power: string;
begin
  if csDestroying in ComponentState then
    Exit;
  RemoveButton.Enabled := PanelCount > 1;
  AddButton.Enabled := PanelCount < MaxPanels;
  power := Format(sConverter, [PanelCount * PanelPower]);
  for I := 0 to Blox.Blox.BlockCount - 1 do
  begin
    b := Blox.Blox.Blocks[I];
    if (b is TConverterBlock) and (b.Text <> power) then
      b.Text := power;
  end;
end;

procedure TForm1.BloxElementsChange(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  ShowPower;
end;

procedure TForm1.BloxModified(Sender: TObject);
begin
  ShowPower;
end;

{ the buttons cable the field again with one panel more or less }
procedure TForm1.AddButtonClick(Sender: TObject);
begin
  BuildField(Min(PanelCount + 1, MaxPanels));
end;

procedure TForm1.RemoveButtonClick(Sender: TObject);
begin
  BuildField(Max(Min(PanelCount - 1, MaxPanels), 1));
end;

{ an undo and a redo can bring back a shape with the other setting, and the converter with the power it had then }
procedure TForm1.BloxUndoRedo(Sender: TObject);
begin
  SetProportions(Sender);
  ShowPower;
end;

{ off: a picture can be stretched }
procedure TForm1.SetProportions(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to Blox.Blox.BlockCount - 1 do
    if IsOn(RatioCheck) then
      Blox.Blox.Blocks[I].Restrictions := [crKeepRatio]
    else
      Blox.Blox.Blocks[I].Restrictions := [];
end;

procedure TForm1.RatioLabelClick(Sender: TObject);
begin
  SetOn(RatioCheck, not IsOn(RatioCheck));
  SetProportions(Sender);
end;

end.
