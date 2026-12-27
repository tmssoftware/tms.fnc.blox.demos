unit UDemo;

{ TMS FNC Blox - Floor Planner

  A diagram drawn to scale: own shapes in centimetres, restrictions, a check of its own and a PDF at true scale.
  - One metre of the floor is one centimetre of the diagram (scale 1:100), so the rulers, which count centimetres,
    count metres of the floor, and the snap grid follows them.
  - A shape of the plan declares its size in centimetres and draws itself in them: TPlanBlock.SetPlanSize.
  - Restrictions lock the walls and keep the size of the furniture.
  - After each change CheckPlan compares the rotated outlines; OnElementPainted marks what overlaps. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, System.IOUtils, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCoreTypes,
  VCL.TMSFNCBloxCoreGraphics, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, System.IOUtils, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxEditor,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreGraphics, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  { a shape of the plan: its size and its drawing are in centimetres of the floor }
  TPlanBlock = class(TTMSFNCBloxTextBlock)
  protected
    procedure SetPlanSize(AWidth, ADepth: Double);
    { lines of the drawing on top of the outline, in centimetres }
    procedure AddDetails(APath: TTMSFNCBloxPath); virtual;
    procedure DrawBlock(AInfo: TTMSFNCBloxPaintInfo); override;
  public
    constructor Create; override;
    procedure PlaceAt(ALeft, ATop: Double; AAngle: Double = 0);
  end;

  { a wall of 15 cm: part of the building, so nothing of it can be changed }
  TWallBlock = class(TPlanBlock)
  protected
    procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
  public
    constructor Create; override;
  end;

  TDeskBlock = class(TPlanBlock)
  protected
    procedure AddDetails(APath: TTMSFNCBloxPath); override;
  public
    constructor Create; override;
  end;

  TChairBlock = class(TPlanBlock)
  protected
    procedure AddDetails(APath: TTMSFNCBloxPath); override;
  public
    constructor Create; override;
  end;

  TTableBlock = class(TPlanBlock)
  public
    constructor Create; override;
  end;

  TCabinetBlock = class(TPlanBlock)
  protected
    procedure AddDetails(APath: TTMSFNCBloxPath); override;
  public
    constructor Create; override;
  end;

  TPlanBlockClass = class of TPlanBlock;

  TForm1 = class(TDemoFrameForm)
    CheckCaption: TDemoLabel;
    CheckText: TDemoLabel;
    PlanCaption: TDemoLabel;
    RotateButton: TDemoButton;
    EditButton: TDemoButton;
    PDFCaption: TDemoLabel;
    PDFRow: TDemoBox;
    ScaleCombo: TDemoComboBox;
    PDFButton: TDemoButton;
    PDFNote: TDemoLabel;
    AddBar: TDemoBox;
    AddCaption: TDemoLabel;
    DeskButton: TDemoButton;
    ChairButton: TDemoButton;
    TableButton: TDemoButton;
    CabinetButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure RotateButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure ScaleComboChange(Sender: TObject);
    procedure PDFButtonClick(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure BloxModified(Sender: TObject);
    procedure BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
  private
    procedure BuildPlan;
    procedure CheckPlan;
    procedure ShowPages;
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
  { the plan is drawn at 1:100. A diagram unit is a pixel at 96 DPI, so a centimetre of the floor is }
  PlanScale = 100;
  UnitsPerInch = 96;
  UnitsPerCm = UnitsPerInch / 2.54 / PlanScale;
  WallThickness = 15;
  { colours of the plan itself, the same in a light and a dark theme }
  WallColor = gcSlategray;
  OutlineColor = gcDarkslategray;
  WoodColor = gcBurlywood;
  ChairColor = gcLightsteelblue;
  CabinetColor = gcDarkseagreen;
  { the items of ScaleCombo }
  PrintScales: array[0..2] of Integer = (50, 25, 20);
  { the Tag of an add button }
  FurnitureClasses: array[0..3] of TPlanBlockClass = (TDeskBlock, TChairBlock, TTableBlock, TCabinetBlock);
  FurnitureNames: array[0..3] of string = ('Desk', 'Chair', 'Table', 'Cabinet');
  { where a new piece lands, in centimetres: the free floor next to the entrance }
  NewLeft = 530;
  NewTop = 530;
  { a contact of less than this, in diagram units, is not an overlap }
  Touch = 0.5;
  RotateStep = 45;
  PDFName = 'Floor plan.pdf';

resourcestring
  sStart = 'Drag the furniture: the check follows each change. Undo with Ctrl+Z.';
  sNoOverlap = 'No overlaps. Drag a desk onto a wall to see the warning.';
  sOverlaps = 'Furniture that overlaps a wall or another piece: %d. It is marked in the plan.';
  sAdded = '%s added near the entrance: drag it to its place';
  sNoSelection = 'Select furniture first; walls cannot be selected.';
  sRotated = 'Rotated by 45 degrees: one undo step (Ctrl+Z)';
  sRotate = 'Rotate';
  sEdited = 'The diagram editor wrote its changes back.';
  sPages = '1 m of the floor is %d cm on paper: %d A4 pages.';
  sPage = '1 m of the floor is %d cm on paper: one A4 page.';
  sSaved = 'Saved %s in your documents folder';

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

{ whether the rotated outlines of two blocks overlap. Two rectangles are apart when they are apart along a side of one
  of them, so the corners of both are measured along the two directions of each }
function Overlap(ABlock1, ABlock2: TTMSFNCBloxBlock): Boolean;
var
  corners1, corners2: TTMSFNCBloxPointArray;

  procedure Measure(const ACorners: TTMSFNCBloxPointArray; ADirection: Double; out AMin, AMax: Double);
  var
    I: Integer;
    d: Double;
  begin
    AMin := MaxDouble;
    AMax := -MaxDouble;
    for I := 0 to Length(ACorners) - 1 do
    begin
      d := ACorners[I].X * Cos(ADirection) + ACorners[I].Y * Sin(ADirection);
      AMin := Min(AMin, d);
      AMax := Max(AMax, d);
    end;
  end;

  function Apart(ADirection: Double): Boolean;
  var
    min1, max1, min2, max2: Double;
  begin
    Measure(corners1, ADirection, min1, max1);
    Measure(corners2, ADirection, min2, max2);
    Result := (max1 < min2 + Touch) or (max2 < min1 + Touch);
  end;

begin
  corners1 := ABlock1.AngledSurroundRect(ABlock1.Angle);
  corners2 := ABlock2.AngledSurroundRect(ABlock2.Angle);
  Result := not (Apart(DegToRad(ABlock1.Angle)) or Apart(DegToRad(ABlock1.Angle + 90))
    or Apart(DegToRad(ABlock2.Angle)) or Apart(DegToRad(ABlock2.Angle + 90)));
end;

{ TPlanBlock }

constructor TPlanBlock.Create;
begin
  inherited;
  Text := '';
  StrokeColor := OutlineColor;
  LinkPoints.Clear;
  MinWidth := 1;
  MinHeight := 1;
  Restrictions := [crNoResize, crNoEdit, crNoLink];
end;

{ OriginalRect holds the centimetres the shape draws in, Width and Height the size in the diagram }
procedure TPlanBlock.SetPlanSize(AWidth, ADepth: Double);
begin
  OriginalRect := TMSFNCBloxRect(0, 0, AWidth, ADepth);
  UpdateBlockHandles;
  Width := AWidth * UnitsPerCm;
  Height := ADepth * UnitsPerCm;
end;

procedure TPlanBlock.PlaceAt(ALeft, ATop, AAngle: Double);
begin
  Left := ALeft * UnitsPerCm;
  Top := ATop * UnitsPerCm;
  Angle := AAngle;
end;

procedure TPlanBlock.AddDetails(APath: TTMSFNCBloxPath);
begin
end;

procedure TPlanBlock.DrawBlock(AInfo: TTMSFNCBloxPaintInfo);
var
  path: TTMSFNCBloxPath;
begin
  inherited;
  path := AInfo.Canvas.CreatePath;
  try
    AddDetails(path);
    if path.IsEmpty then
      Exit;
    AInfo.DgrDrawer.TransformPath(path);
    AInfo.Canvas.DrawPath(path);
  finally
    path.Free;
  end;
end;

{ TWallBlock }

constructor TWallBlock.Create;
begin
  inherited;
  SetPlanSize(100, WallThickness);
  FillColor := WallColor;
  StrokeColor := WallColor;
  Restrictions := [crNoMove, crNoResize, crNoRotation, crNoEdit, crNoDelete, crNoClipboard, crNoSelect, crNoLink];
end;

{ square corners, also in the Modern look, so the walls join }
procedure TWallBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
begin
  APath.Reset;
  APath.AddRectangle(ADrawer.SourceRect);
end;

{ TDeskBlock }

constructor TDeskBlock.Create;
begin
  inherited;
  SetPlanSize(160, 80);
  FillColor := WoodColor;
end;

{ a screen and a keyboard }
procedure TDeskBlock.AddDetails(APath: TTMSFNCBloxPath);
begin
  APath.AddRectangle(TMSFNCBloxRect(50, 12, 110, 18));
  APath.AddRectangle(TMSFNCBloxRect(58, 42, 102, 58));
end;

{ TChairBlock }

constructor TChairBlock.Create;
begin
  inherited;
  SetPlanSize(55, 55);
  FillColor := ChairColor;
  Shape := RoundRect;
end;

{ the back of the chair }
procedure TChairBlock.AddDetails(APath: TTMSFNCBloxPath);
begin
  APath.AddLine(8, 44, 47, 44);
end;

{ TTableBlock }

constructor TTableBlock.Create;
begin
  inherited;
  SetPlanSize(240, 110);
  FillColor := WoodColor;
  Shape := RoundRect;
end;

{ TCabinetBlock }

constructor TCabinetBlock.Create;
begin
  inherited;
  SetPlanSize(120, 45);
  FillColor := CabinetColor;
end;

{ the two doors }
procedure TCabinetBlock.AddDetails(APath: TTMSFNCBloxPath);
begin
  APath.AddLine(60, 0, 60, 45);
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildPlan;
  CheckPlan;
  ScaleComboChange(ScaleCombo);
  ShowLastAction(sStart);
end;

{ the form has its size now. BloxPI is the number of diagram units the rulers count as an inch: VCL raises it with the
  DPI of the screen, while the plan is made at 96 }
procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.BloxPI := UnitsPerInch;
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([CheckCaption, PlanCaption, PDFCaption, AddCaption]);
  ColorTexts([CheckText, PDFNote], True);
end;

{ the classes of the shapes, so a plan can be loaded, and their place in the shape library of the editor }
procedure TForm1.BloxRegisterElements(Sender: TObject);
var
  I: Integer;
begin
  RegisterElement(TWallBlock, '', 'Wall', 'Floor plan');
  for I := Low(FurnitureClasses) to High(FurnitureClasses) do
    RegisterElement(FurnitureClasses[I], '', FurnitureNames[I], 'Floor plan');
end;

{ an office of 12 x 8 metres with a meeting room; all numbers are centimetres }
procedure TForm1.BuildPlan;

  procedure AddWall(ALeft, ATop, AWidth, ADepth: Double);
  var
    w: TWallBlock;
  begin
    w := TWallBlock.Create;
    w.SetPlanSize(AWidth, ADepth);
    w.PlaceAt(ALeft, ATop);
    Blox.Blox.Add(w);
  end;

  procedure AddPiece(AClass: TPlanBlockClass; ALeft, ATop: Double; AAngle: Double = 0);
  var
    b: TPlanBlock;
  begin
    b := AClass.Create as TPlanBlock;
    b.PlaceAt(ALeft, ATop, AAngle);
    Blox.Blox.Add(b);
  end;

  { a desk with its chair in front of it }
  procedure AddWorkplace(ALeft, ATop: Double);
  begin
    AddPiece(TDeskBlock, ALeft, ATop);
    AddPiece(TChairBlock, ALeft + 52, ATop + 90);
  end;

begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    { the outer walls, with the entrance in the lower one }
    AddWall(20, 20, 1200, WallThickness);
    AddWall(20, 35, WallThickness, 770);
    AddWall(1205, 35, WallThickness, 770);
    AddWall(20, 805, 480, WallThickness);
    AddWall(620, 805, 600, WallThickness);
    { the meeting room, with its door }
    AddWall(790, 35, WallThickness, 270);
    AddWall(790, 410, WallThickness, 60);
    AddWall(805, 455, 400, WallThickness);

    AddWorkplace(80, 80);
    AddWorkplace(300, 80);
    AddWorkplace(520, 80);
    AddWorkplace(80, 370);
    AddWorkplace(300, 370);
    AddPiece(TTableBlock, 885, 190);
    AddPiece(TChairBlock, 920, 315);
    AddPiece(TChairBlock, 1030, 315);
    AddPiece(TChairBlock, 920, 120, 180);
    AddPiece(TChairBlock, 1030, 120, 180);
    AddPiece(TCabinetBlock, 830, 480);
    AddPiece(TCabinetBlock, 960, 480);
    { a rotated desk, as a reception }
    AddPiece(TDeskBlock, 950, 660, 45);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

{ marks each piece of furniture that overlaps a wall or another piece (DataBoolean, not saved with the plan) }
procedure TForm1.CheckPlan;
var
  I, J, count: Integer;
  b1, b2: TTMSFNCBloxBlock;
begin
  for I := 0 to Blox.Blox.BlockCount - 1 do
    Blox.Blox.Blocks[I].DataBoolean := False;

  for I := 0 to Blox.Blox.BlockCount - 1 do
    for J := I + 1 to Blox.Blox.BlockCount - 1 do
    begin
      b1 := Blox.Blox.Blocks[I];
      b2 := Blox.Blox.Blocks[J];
      if not (b1 is TPlanBlock) or not (b2 is TPlanBlock) or ((b1 is TWallBlock) and (b2 is TWallBlock)) then
        Continue;
      if not Overlap(b1, b2) then
        Continue;
      b1.DataBoolean := True;
      b2.DataBoolean := True;
    end;

  count := 0;
  for I := 0 to Blox.Blox.BlockCount - 1 do
    if Blox.Blox.Blocks[I].DataBoolean and not (Blox.Blox.Blocks[I] is TWallBlock) then
      Inc(count);
  if count = 0 then
    SetLabelText(CheckText, sNoOverlap)
  else
    SetLabelText(CheckText, Format(sOverlaps, [count]));
  Blox.Presenter.Redraw;
end;

{ after each change of the plan: a move, a rotation, an insert, a delete, undo and redo }
procedure TForm1.BloxModified(Sender: TObject);
begin
  CheckPlan;
  ShowPages;
end;

{ the outline of a piece that overlaps, in the error colour of the theme }
procedure TForm1.BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
var
  t: TTMSFNCResolvedTheme;
  path: TTMSFNCBloxPath;
begin
  t := ThemeOf(Blox);
  if not Assigned(t) or not Element.DataBoolean or (Element is TWallBlock) or not (Element is TPlanBlock) then
    Exit;
  path := Info.Canvas.CreatePath;
  try
    path.AddRectangle(TPlanBlock(Element).OriginalRect);
    Info.DgrDrawer.TransformPath(path);
    Info.Canvas.Pen.Style := pnSolid;
    Info.Canvas.Pen.Width := 3;
    Info.Canvas.Pen.Color := t[ttError];
    Info.Canvas.DrawPath(path);
  finally
    path.Free;
  end;
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  kind: Integer;
  b: TPlanBlock;
begin
  kind := TDemoButton(Sender).Tag;
  b := FurnitureClasses[kind].Create as TPlanBlock;
  b.PlaceAt(NewLeft, NewTop);
  Blox.Blox.Add(b);
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(b);
  Blox.Presenter.PushUndoStack(FurnitureNames[kind]);
  Blox.Arrange.ScrollIntoView(b);
  CheckPlan;
  ShowPages;
  ShowLastAction(Format(sAdded, [FurnitureNames[kind]]));
end;

procedure TForm1.RotateButtonClick(Sender: TObject);
var
  I: Integer;
begin
  if Blox.Presenter.SelectedCount = 0 then
  begin
    ShowLastAction(sNoSelection);
    Exit;
  end;
  for I := 0 to Blox.Presenter.SelectedCount - 1 do
    Blox.Presenter.Selecteds[I].Angle := Blox.Presenter.Selecteds[I].Angle + RotateStep;
  Blox.Presenter.PushUndoStack(sRotate);
  CheckPlan;
  ShowPages;
  ShowLastAction(sRotated);
end;

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  if BloxEditor.Execute <> mrOk then
    Exit;
  CheckPlan;
  ShowPages;
  ShowLastAction(sEdited);
end;

{ the diagram is 1:100, so 1:50 on paper is twice its actual size }
procedure TForm1.ScaleComboChange(Sender: TObject);
begin
  Blox.ExportOptions.Scale := PlanScale / PrintScales[ScaleCombo.ItemIndex];
  ShowPages;
end;

procedure TForm1.ShowPages;
var
  metre, pages: Integer;
begin
  metre := 100 div PrintScales[ScaleCombo.ItemIndex];
  pages := Blox.ExportPageCount;
  if pages = 1 then
    SetLabelText(PDFNote, Format(sPage, [metre]))
  else
    SetLabelText(PDFNote, Format(sPages, [metre, pages]));
end;

procedure TForm1.PDFButtonClick(Sender: TObject);
var
  fn: string;
begin
  fn := System.IOUtils.TPath.Combine(TTMSFNCUtils.GetDocumentsPath, PDFName);
  Blox.SaveToPDF(fn);
  ShowLastAction(Format(sSaved, [PDFName]));
  TTMSFNCUtils.OpenFile(fn);
end;

end.
