unit UDemo;

{ TMS FNC Blox - Shape Gallery

  Feature: the registered shapes and lines and their look settings. The gallery is a TTMSFNCBloxSelector, which reads
  the registration (RegElementList) and groups it by category; its Filter property is the search. The chosen shape is
  shown on a TTMSFNCBloxControl, where the settings on the right change its fill, shadow, outline, line ends and text.
  The code under it is read from the shape itself, so it also follows what you change with the mouse or in the diagram
  editor. "As registered" keeps what the shape class sets; colours that are not set follow the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  Vcl.ExtCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector,
  VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLineArrow, VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Edit, FMX.Memo, FMX.Memo.Types, FMX.ScrollBox,
  FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxSelector, FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLineArrow, FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxEditor, WEBLib.TMSFNCBloxCoreTypes,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCBloxCoreLineArrow, WEBLib.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF FMX}
  TDemoScroll = TVertScrollBox;
  {$ELSE}
  TDemoScroll = TScrollBox;
  {$ENDIF}

  { the look of a shape: read from it, and given back to it by the settings }
  TShapeLook = record
    FillType: TTMSFNCBloxFillType;
    FillColor, FillColorTo: TTMSFNCGraphicsColor;
    GradientStyle: TTMSFNCBloxGradientStyle;
    ShadowVisible: Boolean;
    ShadowOffset: Integer;
    StrokeColor: TTMSFNCGraphicsColor;
    StrokeWidth: Double;
    StrokeStyle: TTMSFNCBloxStrokeStyle;
    SourceArrow, TargetArrow: TTMSFNCBloxArrowShape;
    FontSize: Double;
    TextColor: TTMSFNCGraphicsColor;
  end;

  TForm1 = class(TDemoFrameForm)
    SettingsScroll: TDemoScroll;
    LookRow: TDemoBox;
    LookLabel: TDemoLabel;
    LookCombo: TDemoComboBox;
    FillRow: TDemoBox;
    FillLabel: TDemoLabel;
    FillCombo: TDemoComboBox;
    FillColorRow: TDemoBox;
    FillColorLabel: TDemoLabel;
    FillColorCombo: TDemoComboBox;
    FillToRow: TDemoBox;
    FillToLabel: TDemoLabel;
    FillToCombo: TDemoComboBox;
    ShadowRow: TDemoBox;
    ShadowLabel: TDemoLabel;
    ShadowCombo: TDemoComboBox;
    StrokeRow: TDemoBox;
    StrokeLabel: TDemoLabel;
    StrokeColorCombo: TDemoComboBox;
    StrokeWidthRow: TDemoBox;
    StrokeWidthLabel: TDemoLabel;
    StrokeWidthCombo: TDemoComboBox;
    StrokeStyleRow: TDemoBox;
    StrokeStyleLabel: TDemoLabel;
    StrokeStyleCombo: TDemoComboBox;
    SourceArrowRow: TDemoBox;
    SourceArrowLabel: TDemoLabel;
    SourceArrowCombo: TDemoComboBox;
    TargetArrowRow: TDemoBox;
    TargetArrowLabel: TDemoLabel;
    TargetArrowCombo: TDemoComboBox;
    TextRow: TDemoBox;
    TextLabel: TDemoLabel;
    TextEdit: TEdit;
    TextSizeRow: TDemoBox;
    TextSizeLabel: TDemoLabel;
    TextSizeCombo: TDemoComboBox;
    TextColorRow: TDemoBox;
    TextColorLabel: TDemoLabel;
    TextColorCombo: TDemoComboBox;
    GalleryCard: TDemoCard;
    SearchEdit: TEdit;
    CountLabel: TDemoLabel;
    Gallery: TTMSFNCBloxSelector;
    ShapeBox: TDemoBox;
    CodeCard: TDemoCard;
    CodeHeader: TDemoBox;
    CopyButton: TDemoButton;
    CodeTitle: TDemoLabel;
    CodeMemo: TMemo;
    ShapeHeader: TDemoBox;
    EditButton: TDemoButton;
    ResetButton: TDemoButton;
    ShapeTitle: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure SearchEditChange(Sender: TObject);
    procedure GalleryItemClick(Sender: TObject; AItemIndex: Integer);
    procedure LookComboChange(Sender: TObject);
    procedure FillChange(Sender: TObject);
    procedure ShadowComboChange(Sender: TObject);
    procedure StrokeChange(Sender: TObject);
    procedure ArrowChange(Sender: TObject);
    procedure TextChange(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure CopyButtonClick(Sender: TObject);
    procedure BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxElementRemove(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxModified(Sender: TObject);
  private
    { the shape the settings and the code are about, and its look as it was registered }
    FShape: TTMSFNCBloxElement;
    FRegistered: TShapeLook;
    FUpdating: Boolean;
    procedure ShowShape(ARegistered: TTMSFNCBloxRegElement);
    procedure TakeShape(AElement: TTMSFNCBloxElement);
    procedure CenterShape;
    procedure ShowCount;
    procedure ShowCode;
    function CanChangeShape: Boolean;
    procedure ShapeChanged;
    procedure ResetSettings;
    procedure EnableSettings;
    procedure EditorClosed(AValue: TModalResult);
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
  { the colours of the combo boxes; a box that starts with "As registered" has them one item further }
  Colors: array[0..9] of string = ('#0F6CBD', '#A7D3F5', '#2A9D8F', '#4C9A2A', '#F2A900', '#D13438', '#8764B8',
    '#8A929C', '#FFFFFF', '#1F2328');
  { the items of FillCombo }
  FillRegistered = 0;
  FillSolid = 1;
  FillGradientAcross = 2;
  FillGradientDown = 3;
  FillNone = 4;
  { the first item of the other boxes }
  Registered = 0;
  { the items of ShadowCombo }
  ShadowNone = 1;
  ShadowOffsets: array[2..3] of Integer = (3, 8);
  { the size a shape gets on the diagram: as large as this allows in its own proportions }
  ShapeWidth = 260;
  ShapeHeight = 170;
  LineWidth = 280;
  LineHeight = 90;

  FillTypeNames: array[TTMSFNCBloxFillType] of string = ('ftNone', 'ftSolid', 'ftTexture', 'ftGradient');
  GradientNames: array[TTMSFNCBloxGradientStyle] of string = ('gsHorizontal', 'gsVertical');
  StrokeNames: array[TTMSFNCBloxStrokeStyle] of string = ('ssNone', 'ssSolid', 'ssDash', 'ssDot', 'ssDashDot',
    'ssDashDotDot');
  ArrowNames: array[TTMSFNCBloxArrowShape] of string = ('asNone', 'asSolidArrow', 'asLineArrow', 'asDiamond',
    'asRectangle', 'asEllipse', 'asHalfLine', 'asAngledDiamond');

resourcestring
  sCount = '%d of %d shapes and lines';
  sTitle = '%s (%s)';
  sChanged = 'The code follows the settings';
  sCopied = 'The code is on the clipboard';
  sEdited = 'The code shows the shape of the diagram editor';
  sNoShape = '{ choose a shape in the gallery }';

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

function ComboColor(AIndex: Integer): TTMSFNCGraphicsColor;
begin
  Result := TTMSFNCGraphics.HTMLToColor(Colors[AIndex]);
end;

function ReadLook(AElement: TTMSFNCBloxElement): TShapeLook;
var
  b: TTMSFNCBloxBlock;
  l: TTMSFNCBloxLine;
begin
  Result.FillType := AElement.FillType;
  Result.FillColor := AElement.FillColor;
  Result.FillColorTo := AElement.FillColorTo;
  Result.GradientStyle := AElement.GradientStyle;
  Result.StrokeColor := AElement.StrokeColor;
  Result.StrokeWidth := AElement.StrokeWidth;
  Result.StrokeStyle := AElement.StrokeStyle;
  Result.FontSize := AElement.FontSize;
  Result.TextColor := AElement.TextColor;
  Result.ShadowVisible := False;
  Result.ShadowOffset := 0;
  Result.SourceArrow := asNone;
  Result.TargetArrow := asNone;
  if AElement is TTMSFNCBloxBlock then
  begin
    b := AElement as TTMSFNCBloxBlock;
    Result.ShadowVisible := b.Shadow.Visible;
    Result.ShadowOffset := b.Shadow.HOffset;
  end
  else if AElement is TTMSFNCBloxLine then
  begin
    l := AElement as TTMSFNCBloxLine;
    Result.SourceArrow := l.SourceArrow.Shape;
    Result.TargetArrow := l.TargetArrow.Shape;
  end;
end;

{ the Delphi code that makes AElement: its class, place and text, and only the settings that differ from ARegistered }
procedure WriteCode(AElement: TTMSFNCBloxElement; const ARegistered: TShapeLook; ACode: TStrings);
var
  look: TShapeLook;

  procedure Put(const AProperty, AValue: string);
  begin
    ACode.Add('  Shape.' + AProperty + ' := ' + AValue + ';');
  end;

  procedure PutColor(const AProperty: string; AColor: TTMSFNCGraphicsColor);
  begin
    Put(AProperty, 'TTMSFNCGraphics.HTMLToColor(''' + TTMSFNCGraphics.ColorToHTML(AColor) + ''')');
  end;

  function PointText(const APoint: TTMSFNCBloxPoint): string;
  begin
    Result := Format('TMSFNCBloxPoint(%d, %d)', [Round(APoint.X), Round(APoint.Y)]);
  end;

  procedure PutBlock(ABlock: TTMSFNCBloxBlock);
  begin
    ACode.Add(Format('  Shape.SetBounds(%d, %d, %d, %d);', [Round(ABlock.Left), Round(ABlock.Top),
      Round(ABlock.Width), Round(ABlock.Height)]));
    if look.FillType <> ARegistered.FillType then
      Put('FillType', FillTypeNames[look.FillType]);
    if look.FillColor <> ARegistered.FillColor then
      PutColor('FillColor', look.FillColor);
    if look.FillType = ftGradient then
    begin
      PutColor('FillColorTo', look.FillColorTo);
      Put('GradientStyle', GradientNames[look.GradientStyle]);
    end;
    if look.ShadowVisible <> ARegistered.ShadowVisible then
      Put('Shadow.Visible', BoolToStr(look.ShadowVisible, True));
    if look.ShadowVisible and (look.ShadowOffset <> ARegistered.ShadowOffset) then
    begin
      Put('Shadow.HOffset', IntToStr(look.ShadowOffset));
      Put('Shadow.VOffset', IntToStr(look.ShadowOffset));
    end;
  end;

  procedure PutLine(ALine: TTMSFNCBloxLine);
  begin
    Put('SourceHandle.OrPoint', PointText(ALine.SourceHandle.OrPoint));
    Put('TargetHandle.OrPoint', PointText(ALine.TargetHandle.OrPoint));
    if look.SourceArrow <> ARegistered.SourceArrow then
      Put('SourceArrow.Shape', ArrowNames[look.SourceArrow]);
    if look.TargetArrow <> ARegistered.TargetArrow then
      Put('TargetArrow.Shape', ArrowNames[look.TargetArrow]);
  end;

begin
  look := ReadLook(AElement);
  ACode.Add('var');
  ACode.Add('  Shape: ' + AElement.ClassName + ';');
  ACode.Add('begin');
  ACode.Add('  Shape := ' + AElement.ClassName + '.Create;');
  if AElement.ElementId <> AElement.ClassName then
    Put('ElementId', QuotedStr(AElement.ElementId));
  ACode.Add('  BloxControl.Blox.Add(Shape);');
  if AElement is TTMSFNCBloxBlock then
    PutBlock(AElement as TTMSFNCBloxBlock)
  else if AElement is TTMSFNCBloxLine then
    PutLine(AElement as TTMSFNCBloxLine);
  if look.StrokeColor <> ARegistered.StrokeColor then
    PutColor('StrokeColor', look.StrokeColor);
  if look.StrokeWidth <> ARegistered.StrokeWidth then
    Put('StrokeWidth', IntToStr(Round(look.StrokeWidth)));
  if look.StrokeStyle <> ARegistered.StrokeStyle then
    Put('StrokeStyle', StrokeNames[look.StrokeStyle]);
  if AElement.HasDefaultTextCell and (AElement.Text <> '') then
    Put('Text', QuotedStr(AElement.Text));
  if look.FontSize <> ARegistered.FontSize then
    Put('FontSize', IntToStr(Round(look.FontSize)));
  if look.TextColor <> ARegistered.TextColor then
    PutColor('TextColor', look.TextColor);
  ACode.Add('end;');
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  ShowCount;
  ShowShape(RegElementList.Find('Decision', 'Flowchart'));
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  CenterShape;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  inherited;
  ColorTexts([ShapeTitle, CodeTitle, LookLabel, FillLabel, FillColorLabel, FillToLabel, ShadowLabel, StrokeLabel,
    StrokeWidthLabel, StrokeStyleLabel, SourceArrowLabel, TargetArrowLabel, TextLabel, TextSizeLabel, TextColorLabel]);
  ColorTexts([CountLabel], True);
  ColorCards([GalleryCard, CodeCard]);
  t := ThemeOf(Self);
  if not Assigned(t) then
    Exit;
  {$IFDEF FMX}
  CodeMemo.TextSettings.FontColor := t[ttText];
  {$ELSE}
  SettingsScroll.Color := SettingsPanel.Color;
  CodeMemo.Color := t[ttSurface];
  CodeMemo.Font.Color := t[ttText];
  {$ENDIF}
end;

{ the search looks in the caption, the category, the tags and the description of every registered shape }
procedure TForm1.SearchEditChange(Sender: TObject);
begin
  Gallery.Filter := SearchEdit.Text;
  ShowCount;
end;

procedure TForm1.ShowCount;
begin
  SetLabelText(CountLabel, Format(sCount, [Length(RegElementList.Search(SearchEdit.Text)), RegElementList.Count]));
end;

procedure TForm1.GalleryItemClick(Sender: TObject; AItemIndex: Integer);
begin
  if (AItemIndex >= 0) and Assigned(Gallery.Items[AItemIndex].RegistrationElement) then
    ShowShape(Gallery.Items[AItemIndex].RegistrationElement);
end;

{ a new shape of the registered class in the middle of the diagram, with the settings as they stand }
procedure TForm1.ShowShape(ARegistered: TTMSFNCBloxRegElement);
var
  e: TTMSFNCBloxElement;
  b: TTMSFNCBloxBlock;
  l: TTMSFNCBloxLine;
  scale: Double;
begin
  if not Assigned(ARegistered) then
    Exit;
  FUpdating := True;
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    e := ARegistered.ElementClass.Create;
    { more registered shapes can share a class: the id tells them apart }
    e.ElementId := ARegistered.ElementId;
    Blox.Blox.Add(e);
    if e is TTMSFNCBloxBlock then
    begin
      b := e as TTMSFNCBloxBlock;
      scale := Min(ShapeWidth / b.Width, ShapeHeight / b.Height);
      b.SetBounds(0, 0, b.Width * scale, b.Height * scale);
    end
    else if e is TTMSFNCBloxLine then
    begin
      l := e as TTMSFNCBloxLine;
      l.SourceHandle.OrPoint := TMSFNCBloxPoint(0, LineHeight);
      l.TargetHandle.OrPoint := TMSFNCBloxPoint(LineWidth, 0);
    end;
    FShape := e;
    FRegistered := ReadLook(e);
  finally
    Blox.EndUpdate;
    FUpdating := False;
  end;
  CenterShape;
  Blox.Presenter.ClearUndoStack;
  SetLabelText(ShapeTitle, Format(sTitle, [ARegistered.Caption, ARegistered.Category]));
  EnableSettings;
  FillChange(nil);
  ShadowComboChange(nil);
  StrokeChange(nil);
  ArrowChange(nil);
  TextChange(nil);
end;

{ a shape made in the diagram editor: the settings compare it with a new one of its class }
procedure TForm1.TakeShape(AElement: TTMSFNCBloxElement);
var
  reg: TTMSFNCBloxRegElement;
  e: TTMSFNCBloxElement;
begin
  FShape := AElement;
  if Assigned(AElement) then
  begin
    e := TTMSFNCBloxElementClass(AElement.ClassType).Create;
    try
      FRegistered := ReadLook(e);
    finally
      e.Free;
    end;
    reg := RegElementList.FindByID(AElement.ElementId);
    if Assigned(reg) then
      SetLabelText(ShapeTitle, Format(sTitle, [reg.Caption, reg.Category]));
    EnableSettings;
  end;
  ShowCode;
end;

procedure TForm1.CenterShape;
var
  area, r: TTMSFNCBloxRect;
begin
  if not Assigned(FShape) then
    Exit;
  FUpdating := True;
  try
    area := Blox.Presenter.VisibleArea;
    r := FShape.ElementRect;
    FShape.MovePosition((area.Left + area.Right - r.Left - r.Right) / 2,
      (area.Top + area.Bottom - r.Top - r.Bottom) / 2);
  finally
    FUpdating := False;
  end;
  ShowCode;
end;

{ a line has no fill and no shadow, a block no line ends; a fill colour is for the fills that use it }
procedure TForm1.EnableSettings;
var
  block: Boolean;
begin
  block := FShape is TTMSFNCBloxBlock;
  FillCombo.Enabled := block;
  FillColorCombo.Enabled := block and (FillCombo.ItemIndex in [FillSolid..FillGradientDown]);
  FillToCombo.Enabled := block and (FillCombo.ItemIndex in [FillGradientAcross, FillGradientDown]);
  ShadowCombo.Enabled := block;
  SourceArrowCombo.Enabled := not block;
  TargetArrowCombo.Enabled := not block;
end;

function TForm1.CanChangeShape: Boolean;
begin
  Result := Assigned(FShape) and not FUpdating;
end;

procedure TForm1.ShapeChanged;
begin
  FShape.Redraw;
  ShowCode;
  ShowLastAction(sChanged);
end;

procedure TForm1.LookComboChange(Sender: TObject);
begin
  if LookCombo.ItemIndex = 0 then
    Blox.Look := lkModern
  else
    Blox.Look := lkClassic;
  Gallery.Look := Blox.Look;
end;

procedure TForm1.FillChange(Sender: TObject);
begin
  if not CanChangeShape then
    Exit;
  EnableSettings;
  if FillCombo.ItemIndex = FillRegistered then
  begin
    FShape.FillType := FRegistered.FillType;
    FShape.FillColor := FRegistered.FillColor;
    FShape.FillColorTo := FRegistered.FillColorTo;
  end
  else if FillCombo.ItemIndex = FillNone then
    FShape.FillType := ftNone
  else
  begin
    FShape.FillColor := ComboColor(FillColorCombo.ItemIndex);
    FShape.FillColorTo := ComboColor(FillToCombo.ItemIndex);
    if FillCombo.ItemIndex = FillSolid then
      FShape.FillType := ftSolid
    else
    begin
      FShape.FillType := ftGradient;
      if FillCombo.ItemIndex = FillGradientDown then
        FShape.GradientStyle := gsVertical
      else
        FShape.GradientStyle := gsHorizontal;
    end;
  end;
  ShapeChanged;
end;

procedure TForm1.ShadowComboChange(Sender: TObject);
var
  s: TTMSFNCBloxShadow;
  offset: Integer;
begin
  if not CanChangeShape or not (FShape is TTMSFNCBloxBlock) then
    Exit;
  s := (FShape as TTMSFNCBloxBlock).Shadow;
  offset := FRegistered.ShadowOffset;
  if ShadowCombo.ItemIndex > ShadowNone then
    offset := ShadowOffsets[ShadowCombo.ItemIndex];
  s.HOffset := offset;
  s.VOffset := offset;
  s.Visible := (ShadowCombo.ItemIndex > ShadowNone) or
    ((ShadowCombo.ItemIndex = Registered) and FRegistered.ShadowVisible);
  ShapeChanged;
end;

procedure TForm1.StrokeChange(Sender: TObject);
begin
  if not CanChangeShape then
    Exit;
  FShape.StrokeColor := FRegistered.StrokeColor;
  FShape.StrokeWidth := FRegistered.StrokeWidth;
  FShape.StrokeStyle := FRegistered.StrokeStyle;
  if StrokeColorCombo.ItemIndex > Registered then
    FShape.StrokeColor := ComboColor(StrokeColorCombo.ItemIndex - 1);
  if StrokeWidthCombo.ItemIndex > Registered then
    FShape.StrokeWidth := StrToInt(StrokeWidthCombo.Items[StrokeWidthCombo.ItemIndex]);
  if StrokeStyleCombo.ItemIndex > Registered then
    FShape.StrokeStyle := TTMSFNCBloxStrokeStyle(StrokeStyleCombo.ItemIndex - 1);
  ShapeChanged;
end;

procedure TForm1.ArrowChange(Sender: TObject);
var
  l: TTMSFNCBloxLine;
begin
  if not CanChangeShape or not (FShape is TTMSFNCBloxLine) then
    Exit;
  l := FShape as TTMSFNCBloxLine;
  l.SourceArrow.Shape := FRegistered.SourceArrow;
  l.TargetArrow.Shape := FRegistered.TargetArrow;
  if SourceArrowCombo.ItemIndex > Registered then
    l.SourceArrow.Shape := TTMSFNCBloxArrowShape(SourceArrowCombo.ItemIndex - 1);
  if TargetArrowCombo.ItemIndex > Registered then
    l.TargetArrow.Shape := TTMSFNCBloxArrowShape(TargetArrowCombo.ItemIndex - 1);
  ShapeChanged;
end;

procedure TForm1.TextChange(Sender: TObject);
begin
  if not CanChangeShape then
    Exit;
  FShape.Text := TextEdit.Text;
  FShape.FontSize := FRegistered.FontSize;
  FShape.TextColor := FRegistered.TextColor;
  if TextSizeCombo.ItemIndex > Registered then
    FShape.FontSize := StrToInt(TextSizeCombo.Items[TextSizeCombo.ItemIndex]);
  if TextColorCombo.ItemIndex > Registered then
    FShape.TextColor := ComboColor(TextColorCombo.ItemIndex - 1);
  ShapeChanged;
end;

procedure TForm1.ResetSettings;
begin
  FUpdating := True;
  try
    FillCombo.ItemIndex := FillRegistered;
    ShadowCombo.ItemIndex := Registered;
    StrokeColorCombo.ItemIndex := Registered;
    StrokeWidthCombo.ItemIndex := Registered;
    StrokeStyleCombo.ItemIndex := Registered;
    SourceArrowCombo.ItemIndex := Registered;
    TargetArrowCombo.ItemIndex := Registered;
    TextSizeCombo.ItemIndex := Registered;
    TextColorCombo.ItemIndex := Registered;
  finally
    FUpdating := False;
  end;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  ResetSettings;
  if Assigned(FShape) then
    ShowShape(RegElementList.FindByID(FShape.ElementId));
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
  if Blox.Blox.ElementCount > 0 then
    TakeShape(Blox.Blox.Elements[0])
  else
    TakeShape(nil);
  ShowLastAction(sEdited);
end;

procedure TForm1.BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  if Element <> FShape then
    TakeShape(Element);
end;

procedure TForm1.BloxElementRemove(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  if Element = FShape then
    FShape := nil;
end;

{ moved, sized or typed in with the mouse }
procedure TForm1.BloxModified(Sender: TObject);
begin
  if not FUpdating then
    ShowCode;
end;

procedure TForm1.ShowCode;
var
  code: TStringList;
begin
  code := TStringList.Create;
  try
    if Assigned(FShape) then
      WriteCode(FShape, FRegistered, code)
    else
      code.Add(sNoShape);
    if CodeMemo.Lines.Text <> code.Text then
      CodeMemo.Lines.Text := code.Text;
  finally
    code.Free;
  end;
end;

procedure TForm1.CopyButtonClick(Sender: TObject);
begin
  TTMSFNCClipBoard.SetText(CodeMemo.Lines.Text);
  ShowLastAction(sCopied);
end;

end.
