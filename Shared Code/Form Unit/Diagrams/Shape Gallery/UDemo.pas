unit UDemo;

{ TMS FNC Blox - Shape Gallery

  The registered shapes and lines in a TTMSFNCBloxSelector, which its Filter searches on name, category and use. The
  shape that is clicked is made large in a TTMSFNCBloxControl, where the settings change its fill, line and shadow. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FindCaption: TDemoLabel;
    FindEdit: TEdit;
    CategoryCaption: TDemoLabel;
    CategoryCombo: TDemoComboBox;
    FillCaption: TDemoLabel;
    FillCombo: TDemoComboBox;
    ColorCaptions: TDemoBox;
    ColorCaption: TDemoLabel;
    LineCaption: TDemoLabel;
    ColorRow: TDemoBox;
    ColorCombo: TDemoComboBox;
    LineCombo: TDemoComboBox;
    ShadowRow: TDemoBox;
    ShadowCheck: TCheckBox;
    ShadowLabel: TDemoLabel;
    ShapeBox: TDemoBox;
    ShapeCaption: TDemoLabel;
    Blox: TTMSFNCBloxControl;
    GalleryBox: TDemoBox;
    CountCaption: TDemoLabel;
    Gallery: TTMSFNCBloxSelector;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FindEditChange(Sender: TObject);
    procedure CategoryComboChange(Sender: TObject);
    procedure GalleryItemClick(Sender: TObject; AItemIndex: Integer);
    procedure LookChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure ShowCategory;
    procedure ShowShape(ARegistered: TTMSFNCBloxRegElement);
    procedure CenterShape;
    procedure ApplyLook;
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
  { the items of FillCombo }
  FillTheme = 0;
  FillOneColor = 1;
  FillGradient = 2;
  FillNone = 3;
  FillTypes: array[FillTheme..FillNone] of TTMSFNCBloxFillType = (ftSolid, ftSolid, ftGradient, ftNone);
  FillNames: array[FillTheme..FillNone] of string = ('ftSolid', 'ftSolid', 'ftGradient', 'ftNone');
  { the items of ColorCombo }
  Colors: array[0..4] of TTMSFNCGraphicsColor = (gcSteelblue, gcSeagreen, gcChocolate, gcIndianred, gcSlateblue);
  ColorNames: array[0..4] of string = ('gcSteelblue', 'gcSeagreen', 'gcChocolate', 'gcIndianred', 'gcSlateblue');
  { the large shape }
  ShapeWidth = 180;
  ShapeHeight = 140;

resourcestring
  sCount = '%d of %d shapes and lines';
  sSelected = '%s selected';
  sLook = 'The look of the shape changed';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetOn(ACheck: TCheckBox; AOn: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AOn;
end;

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  ALabel.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := AText;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  ShowCategory;
  ShowShape(RegElementList.Find('Database', 'Flowchart'));
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  CenterShape;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([FindCaption, CategoryCaption, FillCaption, ColorCaption, LineCaption, ShadowLabel, ShapeCaption,
    CountCaption]);
end;

{ the text to find goes before the category }
procedure TForm1.ShowCategory;
begin
  if FindEdit.Text <> '' then
    Gallery.Filter := FindEdit.Text
  else if CategoryCombo.ItemIndex > 0 then
    Gallery.Filter := CategoryCombo.Items[CategoryCombo.ItemIndex]
  else
    Gallery.Filter := '';
  SetLabelText(CountCaption, Format(sCount, [Length(RegElementList.Search(Gallery.Filter)), RegElementList.Count]));
end;

procedure TForm1.FindEditChange(Sender: TObject);
begin
  ShowCategory;
end;

procedure TForm1.CategoryComboChange(Sender: TObject);
begin
  FindEdit.Text := '';
  ShowCategory;
end;

procedure TForm1.GalleryItemClick(Sender: TObject; AItemIndex: Integer);
begin
  if (AItemIndex >= 0) and Assigned(Gallery.Items[AItemIndex].RegistrationElement) then
    ShowShape(Gallery.Items[AItemIndex].RegistrationElement);
end;

procedure TForm1.ShowShape(ARegistered: TTMSFNCBloxRegElement);
var
  e: TTMSFNCBloxElement;
  b: TTMSFNCBloxBlock;
  scale: Double;
begin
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
      scale := ShapeWidth / b.Width;
      if b.Height * scale > ShapeHeight then
        scale := ShapeHeight / b.Height;
      b.SetBounds(0, 0, b.Width * scale, b.Height * scale);
    end
    else if e is TTMSFNCBloxLine then
    begin
      (e as TTMSFNCBloxLine).SourceHandle.OrPoint := TMSFNCBloxPoint(0, ShapeHeight);
      (e as TTMSFNCBloxLine).TargetHandle.OrPoint := TMSFNCBloxPoint(ShapeWidth, 0);
    end;
  finally
    Blox.EndUpdate;
  end;
  { a line has no fill and no shadow }
  FillCombo.Enabled := e.IsBlock;
  ShadowCheck.Enabled := e.IsBlock;
  CenterShape;
  ApplyLook;
  Blox.Presenter.ClearUndoStack;
  SetLabelText(ShapeCaption, ARegistered.Caption);
  ShowLastAction(Format(sSelected, [ARegistered.Caption]));
end;

procedure TForm1.CenterShape;
var
  area, r: TTMSFNCBloxRect;
begin
  if Blox.Blox.ElementCount = 0 then
    Exit;
  area := Blox.Presenter.VisibleArea;
  r := Blox.Blox.Elements[0].ElementRect;
  Blox.Blox.Elements[0].MovePosition((area.Left + area.Right - r.Left - r.Right) / 2,
    (area.Top + area.Bottom - r.Top - r.Bottom) / 2);
end;

{ the settings to the shape, and as lines of code }
procedure TForm1.ApplyLook;
var
  e: TTMSFNCBloxElement;
  b: TTMSFNCBloxBlock;
  code: string;
begin
  if Blox.Blox.ElementCount = 0 then
    Exit;
  e := Blox.Blox.Elements[0];
  ColorCombo.Enabled := e.IsBlock and (FillCombo.ItemIndex in [FillOneColor, FillGradient]);
  code := '';
  if e is TTMSFNCBloxBlock then
  begin
    e.FillType := FillTypes[FillCombo.ItemIndex];
    code := 'Shape.FillType := ' + FillNames[FillCombo.ItemIndex] + ';' + sLineBreak;
    if ColorCombo.Enabled then
    begin
      e.FillColor := Colors[ColorCombo.ItemIndex];
      e.FillColorTo := gcMidnightblue;
      code := code + 'Shape.FillColor := ' + ColorNames[ColorCombo.ItemIndex] + ';' + sLineBreak;
      if FillCombo.ItemIndex = FillGradient then
        code := code + 'Shape.FillColorTo := gcMidnightblue;' + sLineBreak;
    end
    else if FillCombo.ItemIndex = FillTheme then
    begin
      e.FillColor := gcWhite;
      code := code + 'Shape.FillColor := gcWhite; // the default: the theme colors it' + sLineBreak;
    end;
    b := e as TTMSFNCBloxBlock;
    b.Shadow.Visible := IsOn(ShadowCheck);
    { the Modern look draws a shadow in the default color as a thin soft line }
    b.Shadow.Color := gcDarkgray;
  end;
  e.StrokeWidth := StrToInt(LineCombo.Items[LineCombo.ItemIndex]);
  code := code + 'Shape.StrokeWidth := ' + LineCombo.Items[LineCombo.ItemIndex] + ';';
  if IsOn(ShadowCheck) and ShadowCheck.Enabled then
    code := code + sLineBreak + 'Shape.Shadow.Visible := True; Shape.Shadow.Color := gcDarkgray;';
  e.Redraw;
  ShowCode(code);
end;

procedure TForm1.LookChange(Sender: TObject);
begin
  ApplyLook;
  ShowLastAction(sLook);
end;

{ the text beside the check box switches it too }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  if ShadowCheck.Enabled then
    SetOn(ShadowCheck, not IsOn(ShadowCheck));
  LookChange(ShadowCheck);
end;

end.
