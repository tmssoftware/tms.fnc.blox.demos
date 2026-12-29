unit UBloxStudioStart;

{ The start page of Blox Studio: a new diagram from a template (each with a small picture of it), from records, or a
  recent one, each in a window of its own. The page is built from the editor parts of TMS FNC Core, so it looks like the diagram
  windows it opens. The recent diagrams are kept in "TMS Blox Studio\recent.txt" in the application data folder of the user.
  The theme manager gives the application its theme, light or dark as the system. The editor parts of the page
  take their colours when they are built, so the page is built again when the theme changes; a diagram window
  (the Blox editor window) follows a theme change by itself. }

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.IOUtils, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Dialogs, FMX.Layouts, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCLooks,
  FMX.TMSFNCEditorsTools, FMX.TMSFNCEditorButton, FMX.TMSFNCEditorPanel, FMX.TMSFNCEditorListView,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxTemplates, UBloxStudioDiagram;

type
  TBloxStudioStartForm = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    FPage: TLayout;
    FChrome: TTMSFNCEditorChrome;
    FBody: TTMSFNCEditorScrollBody;
    FTemplates: array[TTMSFNCBloxDiagramTemplate] of TTMSFNCEditorButton;
    FPictures: array[TTMSFNCBloxDiagramTemplate] of TTMSFNCBloxControl;
    FFromData: TTMSFNCEditorButton;
    FOpen: TTMSFNCEditorButton;
    FRecentList: TTMSFNCEditorList;
    FRecent: TStringList;
    function RecentFile: string;
    procedure LoadRecent;
    procedure AddRecent(const AFileName: string);
    procedure DropRecent(const AFileName: string);
    procedure SaveRecent;
    procedure OpenDiagram(const AFileName: string);
    procedure ShowRecent;
    procedure BuildPage;
    procedure LayoutPage;
    procedure ThemeChanged(Sender: TObject);
    function NewWindow: TBloxStudioDiagramForm;
    function WindowOf(const AFileName: string): TBloxStudioDiagramForm;
    function NewPicture(ATemplate: TTMSFNCBloxDiagramTemplate): TTMSFNCBloxControl;
    procedure DoTemplateClick(Sender: TObject);
    procedure DoFromDataClick(Sender: TObject);
    procedure DoOpenClick(Sender: TObject);
    procedure DoRecentOpen(Sender: TObject; AIndex: Integer; AItem: TTMSFNCEditorListItem; X, Y: Single);
    procedure DoDiagramClosed(const AFileName: string);
  end;

var
  BloxStudioStartForm: TBloxStudioStartForm;

implementation

{$R *.fmx}

const
  RecentCount = 10;
  TileWidth = 216;
  TileHeight = 40;
  PictureHeight = 110;
  PictureMargin = 12;
  ListHeight = 140;
  { the recent diagrams, in a folder of the application data of the user }
  StudioFolder = 'TMS Blox Studio';
  RecentFileName = 'recent.txt';

resourcestring
  sStudio = 'Blox Studio';
  sStudioSubTitle = 'Start a diagram from a template, or open one';
  sNewDiagram = 'New diagram';
  sRecentDiagrams = 'Recent diagrams';
  sEmptyDiagram = 'Empty diagram';
  sFromData = 'From records';
  sFromDataHint = 'An org chart of the sample employees: the Data pane shows which field is what';
  sOpenDiagram = 'Open a diagram...';
  sNotOpened = '%s could not be opened: %s';
  sDiagramFilter = 'Diagrams (*.blox)|*.blox';

procedure TBloxStudioStartForm.FormCreate(Sender: TObject);
begin
  FRecent := TStringList.Create;
  LoadRecent;
  BuildPage;
  TTMSFNCTheme.AddChangeListener(ThemeChanged);
end;

{ the page in the theme in effect, on a layout of its own that is freed to build it again }
procedure TBloxStudioStartForm.BuildPage;
var
  t: TTMSFNCBloxDiagramTemplate;
  b: TTMSFNCEditorButton;
  theme: string;
begin
  { the chrome and every part of the page belong to the layout }
  FChrome := nil;
  FreeAndNil(FPage);
  theme := TTMSFNCEditorTools.EditorThemeName(nil);
  TTMSFNCEditorTools.SetEditorFormAppearance(Self, theme);
  FPage := TLayout.Create(Self);
  FPage.Parent := Self;
  FPage.Align := TAlignLayout.Client;
  FChrome := TTMSFNCEditorChrome.CreateChromeOn(FPage, FPage, sStudio, sStudioSubTitle, theme);
  FChrome.Footer.Visible := False;
  FBody := FChrome.CreateScrollBody;
  FBody.AddSection(sNewDiagram);
  FBody.AddSection(sRecentDiagrams);

  for t := Low(TTMSFNCBloxDiagramTemplate) to High(TTMSFNCBloxDiagramTemplate) do
  begin
    b := TTMSFNCEditorButton.Create(FPage);
    b.Parent := FBody.Sections[0];
    if t = dtEmpty then
      b.Text := sEmptyDiagram
    else
      b.Text := TTMSFNCBloxDiagramTemplates.Caption(t);
    b.Hint := TTMSFNCBloxDiagramTemplates.Description(t);
    b.ShowHint := b.Hint <> '';
    b.Tag := Ord(t);
    b.OnClick := DoTemplateClick;
    TTMSFNCEditorTools.SetEditorSecondaryButtonAppearance(b);
    FTemplates[t] := b;
    FPictures[t] := NewPicture(t);
  end;

  FFromData := TTMSFNCEditorButton.Create(FPage);
  FFromData.Parent := FBody.Sections[0];
  FFromData.Text := sFromData;
  FFromData.Hint := sFromDataHint;
  FFromData.ShowHint := True;
  FFromData.OnClick := DoFromDataClick;
  TTMSFNCEditorTools.SetEditorSecondaryButtonAppearance(FFromData);

  FOpen := TTMSFNCEditorButton.Create(FPage);
  FOpen.Parent := FBody.Sections[1];
  FOpen.Text := sOpenDiagram;
  FOpen.OnClick := DoOpenClick;
  TTMSFNCEditorTools.SetEditorPrimaryButtonAppearance(FOpen);

  FRecentList := TTMSFNCEditorList.Create(FPage);
  FRecentList.Parent := FBody.Sections[1];
  FRecentList.MultiSelect := False;
  FRecentList.ItemsReadOnly := True;
  FRecentList.DrawNoteText := True;
  FRecentList.OnDoubleClickItem := DoRecentOpen;
  { the list in the colours of the theme, framed so an empty list shows where the recent diagrams come }
  TTMSFNCEditorTools.SetEditorItemListAppearance(FRecentList);
  FRecentList.Appearance.Stroke.Kind := gskSolid;
  FRecentList.Appearance.Stroke.Color := TTMSFNCEditorTools.EditorColor(ecrDivider, FRecentList);
  ShowRecent;
  LayoutPage;
end;

{ the template in a diagram of its own, only to look at: a click on it is a click on its button }
function TBloxStudioStartForm.NewPicture(ATemplate: TTMSFNCBloxDiagramTemplate): TTMSFNCBloxControl;
var
  cover: TLayout;
begin
  Result := TTMSFNCBloxControl.Create(FPage);
  Result.Parent := FBody.Sections[0];
  Result.Look := lkModern;
  Result.SnapGrid.Visible := False;
  Result.TopRuler.Visible := False;
  Result.LeftRuler.Visible := False;
  TTMSFNCBloxDiagramTemplates.Build(Result.Blox, ATemplate);
  cover := TLayout.Create(FPage);
  cover.Parent := Result;
  cover.Align := TAlignLayout.Contents;
  cover.HitTest := True;
  cover.Cursor := crHandPoint;
  cover.Tag := Ord(ATemplate);
  cover.OnClick := DoTemplateClick;
end;

procedure TBloxStudioStartForm.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener(ThemeChanged);
  FRecent.Free;
end;

{ another theme: the page again, after the theme engine has told every listener (the page is freed in it) }
procedure TBloxStudioStartForm.ThemeChanged(Sender: TObject);
begin
  if not Assigned(FChrome) or SameText(TTMSFNCEditorTools.EditorThemeName(nil), FChrome.ThemeName) then
    Exit;
  TThread.ForceQueue(nil,
    procedure
    begin
      BuildPage;
    end);
end;

{ three template tiles a row, a picture above its button; From records under them; the Open button and the recent diagrams under it }
procedure TBloxStudioStartForm.LayoutPage;
var
  s, x, y: Single;
  t: TTMSFNCBloxDiagramTemplate;
  I: Integer;
begin
  s := TTMSFNCEditorTools.GetEditorScale(FChrome.Body);
  I := 0;
  for t := Low(TTMSFNCBloxDiagramTemplate) to High(TTMSFNCBloxDiagramTemplate) do
  begin
    x := TTMSFNCEditorTools.Padding + (I mod 3) * (TileWidth + TTMSFNCEditorTools.Gap);
    y := TTMSFNCEditorTools.Padding + (I div 3) * (PictureHeight + TileHeight + TTMSFNCEditorTools.Gap);
    TTMSFNCEditorTools.PlaceEditorControl(FPictures[t], s, x, y, TileWidth, PictureHeight);
    TTMSFNCEditorTools.PlaceEditorControl(FTemplates[t], s, x, y + PictureHeight, TileWidth, TileHeight);
    if t <> dtEmpty then
      FPictures[t].Presenter.ZoomMoveToFit(PictureMargin);
    Inc(I);
  end;
  y := TTMSFNCEditorTools.Padding + ((I + 2) div 3) * (PictureHeight + TileHeight + TTMSFNCEditorTools.Gap);
  TTMSFNCEditorTools.PlaceEditorControl(FFromData, s, TTMSFNCEditorTools.Padding, y, TileWidth, TileHeight);
  TTMSFNCEditorTools.PlaceEditorControl(FOpen, s, TTMSFNCEditorTools.Padding, TTMSFNCEditorTools.Padding, TileWidth, TTMSFNCEditorTools.ControlHeight);
  TTMSFNCEditorTools.PlaceEditorControl(FRecentList, s, TTMSFNCEditorTools.Padding,
    TTMSFNCEditorTools.Padding + TTMSFNCEditorTools.ControlHeight + TTMSFNCEditorTools.Gap, 3 * TileWidth + 2 * TTMSFNCEditorTools.Gap, ListHeight);
  FBody.UpdateLayout;
end;

{ the start page is the main form: closing it ends Blox Studio, so every diagram window asks to save its changes first;
  the first Cancel keeps Blox Studio open. The windows are not closed one by one then, so their files go to the recent
  diagrams here }
procedure TBloxStudioStartForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  I: Integer;
  f: TBloxStudioDiagramForm;
begin
  for I := 0 to Screen.FormCount - 1 do
    if Screen.Forms[I] is TBloxStudioDiagramForm then
    begin
      f := TBloxStudioDiagramForm(Screen.Forms[I]);
      CanClose := f.SaveChanges;
      if not CanClose then
        Exit;
      AddRecent(f.Window.FileName);
    end;
end;

function TBloxStudioStartForm.RecentFile: string;
begin
  Result := TPath.Combine(TPath.Combine(TPath.GetHomePath, StudioFolder), RecentFileName);
end;

procedure TBloxStudioStartForm.LoadRecent;
var
  I: Integer;
begin
  if TFile.Exists(RecentFile) then
    FRecent.LoadFromFile(RecentFile);
  for I := FRecent.Count - 1 downto 0 do
    if not TFile.Exists(FRecent[I]) then
      FRecent.Delete(I);
end;

procedure TBloxStudioStartForm.AddRecent(const AFileName: string);
var
  I: Integer;
begin
  if AFileName = '' then
    Exit;
  I := FRecent.IndexOf(AFileName);
  if I >= 0 then
    FRecent.Delete(I);
  FRecent.Insert(0, AFileName);
  while FRecent.Count > RecentCount do
    FRecent.Delete(FRecent.Count - 1);
  SaveRecent;
end;

procedure TBloxStudioStartForm.DropRecent(const AFileName: string);
var
  I: Integer;
begin
  I := FRecent.IndexOf(AFileName);
  if I < 0 then
    Exit;
  FRecent.Delete(I);
  SaveRecent;
end;

procedure TBloxStudioStartForm.SaveRecent;
begin
  ForceDirectories(ExtractFilePath(RecentFile));
  FRecent.SaveToFile(RecentFile, TEncoding.UTF8);
  ShowRecent;
end;

procedure TBloxStudioStartForm.ShowRecent;
var
  I: Integer;
  it: TTMSFNCEditorListItem;
begin
  FRecentList.BeginUpdate;
  try
    FRecentList.Items.Clear;
    for I := 0 to FRecent.Count - 1 do
    begin
      it := FRecentList.Items.Add;
      it.Name := ExtractFileName(FRecent[I]);
      it.NoteText := ExtractFileDir(FRecent[I]);
      it.DataString := FRecent[I];
    end;
  finally
    FRecentList.EndUpdate;
  end;
end;

function TBloxStudioStartForm.NewWindow: TBloxStudioDiagramForm;
begin
  Result := TBloxStudioDiagramForm.Create(Application);
  Result.OnClosed := DoDiagramClosed;
end;

procedure TBloxStudioStartForm.DoTemplateClick(Sender: TObject);
var
  f: TBloxStudioDiagramForm;
begin
  f := NewWindow;
  f.NewDiagram(TTMSFNCBloxDiagramTemplate(TComponent(Sender).Tag));
  f.Show;
end;

procedure TBloxStudioStartForm.DoFromDataClick(Sender: TObject);
var
  f: TBloxStudioDiagramForm;
begin
  f := NewWindow;
  f.BuildFromData;
  f.Show;
end;

{ the diagram window that has the file, nil when none has it }
function TBloxStudioStartForm.WindowOf(const AFileName: string): TBloxStudioDiagramForm;
var
  I: Integer;
begin
  for I := 0 to Screen.FormCount - 1 do
    if Screen.Forms[I] is TBloxStudioDiagramForm then
    begin
      Result := TBloxStudioDiagramForm(Screen.Forms[I]);
      if SameText(ExpandFileName(Result.Window.FileName), ExpandFileName(AFileName)) then
        Exit;
    end;
  Result := nil;
end;

{ a diagram in a window of its own, or the window that has it already brought to the front; a file that cannot be
  opened is said, and leaves the recent diagrams }
procedure TBloxStudioStartForm.OpenDiagram(const AFileName: string);
var
  f: TBloxStudioDiagramForm;
begin
  f := WindowOf(AFileName);
  if Assigned(f) then
  begin
    AddRecent(AFileName);
    if f.WindowState = TWindowState.wsMinimized then
      f.WindowState := TWindowState.wsNormal;
    f.Show;
    f.BringToFront;
    Exit;
  end;
  f := NewWindow;
  try
    f.OpenFile(AFileName);
  except
    on E: Exception do
    begin
      f.Free;
      DropRecent(AFileName);
      ShowMessage(Format(sNotOpened, [ExtractFileName(AFileName), E.Message]));
      Exit;
    end;
  end;
  AddRecent(AFileName);
  f.Show;
end;

procedure TBloxStudioStartForm.DoOpenClick(Sender: TObject);
var
  od: TOpenDialog;
begin
  od := TOpenDialog.Create(nil);
  try
    od.Filter := sDiagramFilter;
    if od.Execute then
      OpenDiagram(od.FileName);
  finally
    od.Free;
  end;
end;

// a double-click on a recent diagram opens it, after the click: a file that cannot be opened leaves the list
procedure TBloxStudioStartForm.DoRecentOpen(Sender: TObject; AIndex: Integer; AItem: TTMSFNCEditorListItem; X, Y: Single);
var
  f: string;
begin
  f := AItem.DataString;
  TThread.ForceQueue(nil,
    procedure
    begin
      OpenDiagram(f);
    end);
end;

procedure TBloxStudioStartForm.DoDiagramClosed(const AFileName: string);
begin
  AddRecent(AFileName);
end;

end.
