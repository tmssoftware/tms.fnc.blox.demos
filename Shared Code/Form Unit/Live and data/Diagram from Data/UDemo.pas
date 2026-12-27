unit UDemo;

{ TMS FNC Blox - Diagram from Data

  A diagram from records. The database adapter (TTMSFNCBloxDatabaseAdapter, set up in the designer) draws a block for
  every record of the dataset and a line to it from the block of its manager (DataOptions.ParentField); the control
  lays the blocks out as a tree. The adapter follows the dataset: a record that is changed, added or deleted
  changes the diagram. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Datasnap.DBClient, MidasLib, VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxDatabaseAdapter,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, Data.DB, Datasnap.DBClient,
  {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} // iOS and Android link midas statically; macOS deploys libmidas.dylib
  FMX.TMSFNCTypes,
  FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxDatabaseAdapter, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCLooks, DB,
  WEBLib.CDS, WEBLib.TMSFNCBloxUIUserPresenter, WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxDatabaseAdapter, WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxLayout,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ParentCaption: TDemoLabel;
    ParentCombo: TDemoComboBox;
    TextCaption: TDemoLabel;
    TextCombo: TDemoComboBox;
    ColorCaption: TDemoLabel;
    ColorCombo: TDemoComboBox;
    RecordCaption: TDemoLabel;
    RecordRow: TDemoBox;
    AddButton: TDemoButton;
    DeleteButton: TDemoButton;
    RecordsCard: TDemoCard;
    RecordsCaption: TDemoLabel;
    RecordsList: TListBox;
    Blox: TTMSFNCBloxControl;
    Adapter: TTMSFNCBloxDatabaseAdapter;
    People: TClientDataSet;
    PeopleSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FieldComboChange(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure RecordsListClick(Sender: TObject);
    {$IFDEF FMX}
    procedure RecordsListItemClick(const Sender: TCustomListBox; const Item: TListBoxItem);
    {$ENDIF}
    procedure BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure AdapterFieldsToElement(Sender: TObject; ADataSet: TDataSet; AElement: TTMSFNCBloxElement);
    procedure AdapterAfterUpdateDiagram(Sender: TObject);
  private
    { the Id of the next record }
    FNextId: Integer;
    procedure FillPeople;
    procedure AddPerson(AManager: Integer; const AName, ADepartment, AColor: string);
    procedure ShowRecords;
    procedure ShowCurrent;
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
  NoManager = 0;
  FitMargin = 24;

resourcestring
  sNone = '(none)';
  sNewPerson = 'Person %d';
  sAdded = '%s added';
  sDeleted = '%s deleted';
  sSelected = '%s selected';
  sNoRecord = 'There is no record to delete';
  sCode = 'Adapter.DataOptions.ParentField := ''%s'';' + sLineBreak + 'Adapter.DataOptions.TextField := ''%s'';' +
    sLineBreak + 'Adapter.DataOptions.ColorField := ''%s'';' + sLineBreak + 'Adapter.DataSource := PeopleSource;';

procedure TForm1.FormCreate(Sender: TObject);
begin
  { lines come from the records only: none is drawn from a link point }
  Blox.Presenter.ConnectionLineId := '';
  FillPeople;
  ShowRecords;
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ParentCaption, TextCaption, ColorCaption, RecordCaption, RecordsCaption]);
  ColorCards([RecordsCard]);
  ColorList(RecordsList);
end;

{ the records; a real application opens its own dataset here }
procedure TForm1.FillPeople;
begin
  People.FieldDefs.Add('Id', ftInteger);
  People.FieldDefs.Add('Name', ftString, 40);
  People.FieldDefs.Add('ManagerId', ftInteger);
  People.FieldDefs.Add('Department', ftString, 20);
  People.FieldDefs.Add('Color', ftString, 20);
  People.CreateDataSet;
  { TMS WEB Core does not open it with CreateDataSet }
  People.Open;
  FNextId := 1;
  People.DisableControls;
  try
    AddPerson(NoManager, 'Mara Holt', 'Board', 'RoyalBlue');
    AddPerson(1, 'Joris Vink', 'Design', 'Teal');
    AddPerson(1, 'Ana Reyes', 'Sales', 'Sienna');
    AddPerson(2, 'Li Chen', 'Design', 'Teal');
    AddPerson(2, 'Sam Ode', 'Design', 'Teal');
    AddPerson(3, 'Tim Falk', 'Sales', 'Sienna');
  finally
    People.EnableControls;
  end;
end;

procedure TForm1.AddPerson(AManager: Integer; const AName, ADepartment, AColor: string);
begin
  People.Append;
  People.FieldByName('Id').AsInteger := FNextId;
  People.FieldByName('Name').AsString := AName;
  if AManager <> NoManager then
    People.FieldByName('ManagerId').AsInteger := AManager;
  People.FieldByName('Department').AsString := ADepartment;
  People.FieldByName('Color').AsString := AColor;
  People.Post;
  Inc(FNextId);
end;

{ a block comes and goes with its record; it keeps the Id for a click on it. Black is the text colour of the theme }
procedure TForm1.AdapterFieldsToElement(Sender: TObject; ADataSet: TDataSet; AElement: TTMSFNCBloxElement);
begin
  AElement.StringData := ADataSet.FieldByName('Id').AsString;
  AElement.Restrictions := [crNoResize, crNoRotation, crNoDelete, crNoClipboard];
  if (Adapter.DataOptions.ColorField = '') or (ADataSet.FieldByName(Adapter.DataOptions.ColorField).AsString = '') then
    AElement.TextCells[0].FontColor := gcBlack
  else
    AElement.TextCells[0].FontColor := gcWhite;
end;

procedure TForm1.AdapterAfterUpdateDiagram(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxLine then
      (Blox.Blox.Elements[I] as TTMSFNCBloxLine).Restrictions := [crNoSelect];
  { the undo history starts again with the new diagram: here the shapes may move to fit }
  if Visible then
    Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

{ the records in the list, in the order of the dataset }
procedure TForm1.ShowRecords;
var
  current: Integer;
begin
  current := People.RecNo;
  People.DisableControls;
  RecordsList.Items.BeginUpdate;
  try
    RecordsList.Items.Clear;
    People.First;
    while not People.Eof do
    begin
      RecordsList.Items.Add(Format('%s, %s, %s, %s, %s', [People.FieldByName('Id').AsString,
        People.FieldByName('Name').AsString, People.FieldByName('ManagerId').AsString,
        People.FieldByName('Department').AsString, People.FieldByName('Color').AsString]));
      People.Next;
    end;
    if not People.IsEmpty then
      People.RecNo := current;
  finally
    RecordsList.Items.EndUpdate;
    People.EnableControls;
  end;
  ColorList(RecordsList);
  ShowCurrent;
end;

{ the current record, selected in the list and in the diagram }
procedure TForm1.ShowCurrent;
var
  b: TTMSFNCBloxBlock;
begin
  Blox.Presenter.UnselectAll;
  if People.IsEmpty then
    Exit;
  b := Adapter.FindBlock(People.FieldByName('Id').AsString);
  if Assigned(b) then
    Blox.Presenter.AddSelected(b);
  RecordsList.ItemIndex := People.RecNo - 1;
end;

procedure TForm1.RecordsListClick(Sender: TObject);
begin
  { the current record again: its shape can have lost the selection }
  if (RecordsList.ItemIndex < 0)
    or ((RecordsList.ItemIndex = People.RecNo - 1) and (Blox.Presenter.SelectedCount > 0)) then
    Exit;
  People.RecNo := RecordsList.ItemIndex + 1;
  ShowCurrent;
  ShowLastAction(Format(sSelected, [People.FieldByName('Name').AsString]));
end;

{$IFDEF FMX}
{ a click on the row that is current already is no change of the list }
procedure TForm1.RecordsListItemClick(const Sender: TCustomListBox; const Item: TListBoxItem);
begin
  RecordsListClick(Sender);
end;
{$ENDIF}

procedure TForm1.BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  if not (Element is TTMSFNCBloxBlock) or not People.Locate('Id', Element.StringData, []) then
    Exit;
  ShowCurrent;
  ShowLastAction(Format(sSelected, [People.FieldByName('Name').AsString]));
end;

{ a new person under the selected one }
procedure TForm1.AddButtonClick(Sender: TObject);
begin
  AddPerson(People.FieldByName('Id').AsInteger, Format(sNewPerson, [FNextId]),
    People.FieldByName('Department').AsString, People.FieldByName('Color').AsString);
  ShowRecords;
  ShowLastAction(Format(sAdded, [People.FieldByName('Name').AsString]));
end;

{ the people under a deleted person stay, without a line }
procedure TForm1.DeleteButtonClick(Sender: TObject);
var
  person: string;
begin
  if People.IsEmpty then
  begin
    ShowLastAction(sNoRecord);
    Exit;
  end;
  person := People.FieldByName('Name').AsString;
  People.Delete;
  ShowRecords;
  ShowLastAction(Format(sDeleted, [person]));
end;

procedure TForm1.FieldComboChange(Sender: TObject);

  function FieldOf(ACombo: TDemoComboBox): string;
  begin
    Result := ACombo.Items[ACombo.ItemIndex];
    if Result = sNone then
      Result := '';
  end;

begin
  Adapter.DataOptions.ParentField := FieldOf(ParentCombo);
  Adapter.DataOptions.TextField := FieldOf(TextCombo);
  Adapter.DataOptions.ColorField := FieldOf(ColorCombo);
  ShowCurrent;
  ShowCode(Format(sCode, [Adapter.DataOptions.ParentField, Adapter.DataOptions.TextField,
    Adapter.DataOptions.ColorField]));
end;

end.
