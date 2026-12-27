unit UDemo;

{ TMS FNC Blox - Diagram from Data

  A diagram from records. The database adapter (TTMSFNCBloxDatabaseAdapter, set up in the designer) draws a block for
  every record of the dataset, a line to it from the block of its manager (DataOptions.ParentField) and fills it with
  the colour of the field "Color" (DataOptions.ColorField); the control lays the blocks out as an org chart. The adapter
  follows the dataset: a record that is changed, added or deleted changes the chart. The other way round, dragging the
  upper end of a line to another block writes the new manager to the record. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  Vcl.ExtCtrls, Data.DB, Datasnap.DBClient, MidasLib, VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor,
  VCL.TMSFNCBloxDatabaseAdapter, VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine,
  VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.StdCtrls, FMX.Edit,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, Data.DB, Datasnap.DBClient,
  {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} // iOS and Android link midas statically; macOS deploys libmidas.dylib
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxDatabaseAdapter, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLinkPoint, FMX.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor,
  WEBLib.TMSFNCBloxDatabaseAdapter,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCBloxCoreLinkPoint, WEBLib.TMSFNCBloxUIUserPresenter, WEBLib.TMSFNCBloxLayout,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    NameBox: TDemoBox;
    NameCaption: TDemoLabel;
    NameEdit: TEdit;
    TitleBox: TDemoBox;
    TitleCaption: TDemoLabel;
    TitleEdit: TEdit;
    DepartmentBox: TDemoBox;
    DepartmentCaption: TDemoLabel;
    DepartmentCombo: TDemoComboBox;
    ManagerBox: TDemoBox;
    ManagerCaption: TDemoLabel;
    ManagerCombo: TDemoComboBox;
    ButtonsBox: TDemoBox;
    ButtonRow1: TDemoBox;
    SaveButton: TDemoButton;
    AddButton: TDemoButton;
    ButtonRow2: TDemoBox;
    RemoveButton: TDemoButton;
    EditorButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    PeopleAdapter: TTMSFNCBloxDatabaseAdapter;
    People: TClientDataSet;
    PeopleSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PeopleAdapterFieldsToElement(Sender: TObject; ADataSet: TDataSet; AElement: TTMSFNCBloxElement);
    procedure PeopleAdapterAfterUpdateDiagram(Sender: TObject);
    procedure PeopleSourceDataChange(Sender: TObject; Field: TField);
    procedure BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxAfterResize(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure RemoveButtonClick(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
    procedure BloxEditorClose(Sender: TObject; AResult: TModalResult);
  private
    { the ids behind the items of ManagerCombo; the first item is nobody }
    FManagerIds: TStringList;
    FNextId: Integer;
    procedure FillPeople;
    procedure AddPerson(AId, AManager: Integer; const AName, ATitle, ADepartment: string);
    procedure SetManager(AManager: Integer);
    procedure ShowPerson;
    procedure ShowWholeChart;
    function ManagerOf(APerson: Integer): Integer;
    function ReportsTo(APerson, AManager: Integer): Boolean;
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
  { the departments, as the items of DepartmentCombo, and their colours }
  Departments: array[0..4] of string = ('Board', 'Sales', 'Operations', 'Engineering', 'Finance');
  DepartmentColors: array[0..4] of string = ('#44546A', '#B4480F', '#0B7A75', '#2458B8', '#7A3E9D');
  NoManager = 0;
  FitMargin = 24;

resourcestring
  sNobody = '(nobody)';
  sSaved = 'Saved %s: the chart follows the record.';
  sNewPerson = 'New colleague';
  sNewTitle = 'Job title';
  sAdded = 'Added a record under %s.';
  sRemoved = 'Deleted the record of %s.';
  sHasReports = 'Give the people who report to %s another manager first.';
  sMoved = '%s now reports to %s: the field ManagerId is changed.';
  sNotBelow = 'A person cannot report to someone below.';

function DepartmentIndex(const ADepartment: string): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to High(Departments) do
    if Departments[I] = ADepartment then
      Result := I;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FManagerIds := TStringList.Create;
  { lines come from the records only: none is drawn from a link point }
  Blox.Presenter.ConnectionLineId := '';
  FillPeople;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FManagerIds.Free;
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  ShowWholeChart;
end;

{ after a change of the window or of the chart }
procedure TForm1.ShowWholeChart;
begin
  if Visible then
    Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([NameCaption, TitleCaption, DepartmentCaption, ManagerCaption]);
end;

{ the records: Id, the Id of the manager (empty at the top), the name, the title, the department and its colour }
procedure TForm1.FillPeople;
begin
  People.FieldDefs.Add('Id', ftInteger);
  People.FieldDefs.Add('ManagerId', ftInteger);
  People.FieldDefs.Add('Name', ftString, 40);
  People.FieldDefs.Add('Title', ftString, 40);
  People.FieldDefs.Add('Department', ftString, 20);
  People.FieldDefs.Add('Color', ftString, 10);
  People.CreateDataSet;
  People.DisableControls;
  try
    AddPerson(1, NoManager, 'Emma Peeters', 'Chief executive', 'Board');
    AddPerson(2, 1, 'Lucas Janssens', 'Head of sales', 'Sales');
    AddPerson(3, 1, 'Olivia Maes', 'Head of operations', 'Operations');
    AddPerson(4, 1, 'Noah Jacobs', 'Head of engineering', 'Engineering');
    AddPerson(5, 1, 'Marie Dupont', 'Head of finance', 'Finance');
    AddPerson(6, 2, 'Mila Wouters', 'Account manager', 'Sales');
    AddPerson(7, 2, 'Liam Claes', 'Inside sales', 'Sales');
    AddPerson(8, 3, 'Elena Goossens', 'Logistics', 'Operations');
    AddPerson(9, 3, 'Arthur Dubois', 'Purchasing', 'Operations');
    AddPerson(10, 3, 'Nora Willems', 'Customer service', 'Operations');
    AddPerson(11, 4, 'Victor Lambert', 'Platform', 'Engineering');
    AddPerson(12, 4, 'Julia Martens', 'Product', 'Engineering');
    AddPerson(13, 4, 'Louis Hermans', 'Quality', 'Engineering');
    AddPerson(14, 5, 'Sofie Aerts', 'Payroll', 'Finance');
    People.First;
  finally
    People.EnableControls;
  end;
  FNextId := 15;
end;

procedure TForm1.AddPerson(AId, AManager: Integer; const AName, ATitle, ADepartment: string);
begin
  People.Append;
  People.FieldByName('Id').AsInteger := AId;
  SetManager(AManager);
  People.FieldByName('Name').AsString := AName;
  People.FieldByName('Title').AsString := ATitle;
  People.FieldByName('Department').AsString := ADepartment;
  People.FieldByName('Color').AsString := DepartmentColors[DepartmentIndex(ADepartment)];
  People.Post;
end;

{ the manager of the record that is edited }
procedure TForm1.SetManager(AManager: Integer);
begin
  if AManager = NoManager then
    People.FieldByName('ManagerId').Clear
  else
    People.FieldByName('ManagerId').AsInteger := AManager;
end;

{ the adapter set the text (the name) and the fill; the block also shows the title in a second text cell and keeps the
  ids of its record. The text and the size come from the record, so the user cannot change them in the chart }
procedure TForm1.PeopleAdapterFieldsToElement(Sender: TObject; ADataSet: TDataSet; AElement: TTMSFNCBloxElement);
begin
  if AElement.TextCells.Count = 1 then
  begin
    AElement.TextCells[0].SetBounds(4, 10, 92, 42);
    AElement.TextCells[0].Font.Bold := True;
    AElement.TextCells[0].FontColor := gcWhite;
    AElement.TextCells[0].WordWrap := False;
    AElement.TextCells.AddTextCell;
    AElement.TextCells[1].SetBounds(4, 52, 92, 38);
    AElement.TextCells[1].FontColor := gcWhite;
    AElement.TextCells[1].WordWrap := False;
    AElement.Restrictions := [crNoResize, crNoRotation, crNoEdit, crNoDelete, crNoClipboard];
  end;
  AElement.TextCells[1].Text := ADataSet.FieldByName('Title').AsString;
  AElement.StringData := ADataSet.FieldByName('Id').AsString;
  AElement.DataInteger := ADataSet.FieldByName('ManagerId').AsInteger;
end;

{ everybody in the chart can be a manager }
procedure TForm1.PeopleAdapterAfterUpdateDiagram(Sender: TObject);
var
  I: Integer;
begin
  FManagerIds.Clear;
  ManagerCombo.Items.Clear;
  FManagerIds.Add('');
  ManagerCombo.Items.Add(sNobody);
  for I := 0 to Blox.Blox.BlockCount - 1 do
  begin
    FManagerIds.Add(Blox.Blox.Blocks[I].StringData);
    ManagerCombo.Items.Add(Blox.Blox.Blocks[I].TextCells[0].Text);
  end;
  ShowPerson;
  ShowWholeChart;
end;

procedure TForm1.PeopleSourceDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FManagerIds) and People.Active and (People.State = dsBrowse) then
    ShowPerson;
end;

{ the current record in the controls, its block selected in the chart }
procedure TForm1.ShowPerson;
var
  b: TTMSFNCBloxBlock;
begin
  NameEdit.Text := People.FieldByName('Name').AsString;
  TitleEdit.Text := People.FieldByName('Title').AsString;
  DepartmentCombo.ItemIndex := DepartmentIndex(People.FieldByName('Department').AsString);
  ManagerCombo.ItemIndex := FManagerIds.IndexOf(People.FieldByName('ManagerId').AsString);
  b := PeopleAdapter.FindBlock(People.FieldByName('Id').AsString);
  if Assigned(b) then
  begin
    Blox.Presenter.UnselectAll;
    Blox.Presenter.AddSelected(b);
  end;
end;

procedure TForm1.BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
begin
  if Element is TTMSFNCBloxBlock then
    People.Locate('Id', Element.StringData, []);
end;

{ the user dragged an end of a line, which goes from the block of the manager to the block of the person: the record
  gets the new manager. The update puts back a line that was dropped elsewhere or changed nothing }
procedure TForm1.BloxAfterResize(Sender: TObject);

  function RecordId(ALinkPoint: TTMSFNCBloxLinkPoint): Integer;
  begin
    Result := NoManager;
    if Assigned(ALinkPoint.AnchorLink) then
      Result := StrToIntDef((ALinkPoint.AnchorLink.Element as TTMSFNCBloxElement).StringData, NoManager);
  end;

var
  I, person, manager: Integer;
  l: TTMSFNCBloxLine;
begin
  for I := 0 to Blox.Blox.ElementCount - 1 do
  begin
    if not (Blox.Blox.Elements[I] is TTMSFNCBloxLine) then
      Continue;
    l := Blox.Blox.Elements[I] as TTMSFNCBloxLine;
    manager := RecordId(l.SourceLinkPoint);
    person := RecordId(l.TargetLinkPoint);
    { compared without a move of the cursor: that would update the diagram first and undo the drag }
    if (manager <> NoManager) and (ManagerOf(person) <> manager) then
    begin
      if ReportsTo(person, manager) then
        ShowLastAction(sNotBelow)
      else
      begin
        People.Locate('Id', person, []);
        People.Edit;
        SetManager(manager);
        People.Post;
        ShowLastAction(Format(sMoved, [NameEdit.Text, ManagerCombo.Items[ManagerCombo.ItemIndex]]));
      end;
      Break;
    end;
  end;
  PeopleAdapter.UpdateDiagram;
end;

{ the manager in the record, which the block of the person keeps }
function TForm1.ManagerOf(APerson: Integer): Integer;
begin
  Result := PeopleAdapter.FindBlock(IntToStr(APerson)).DataInteger;
end;

{ True when AManager is APerson or somebody below: APerson is found on the way from AManager to the top }
function TForm1.ReportsTo(APerson, AManager: Integer): Boolean;
begin
  Result := False;
  while not Result and (AManager <> NoManager) do
  begin
    Result := AManager = APerson;
    AManager := ManagerOf(AManager);
  end;
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
var
  manager: Integer;
begin
  manager := StrToIntDef(FManagerIds[ManagerCombo.ItemIndex], NoManager);
  if ReportsTo(People.FieldByName('Id').AsInteger, manager) then
  begin
    ShowLastAction(sNotBelow);
    Exit;
  end;
  People.Edit;
  People.FieldByName('Name').AsString := NameEdit.Text;
  People.FieldByName('Title').AsString := TitleEdit.Text;
  People.FieldByName('Department').AsString := Departments[DepartmentCombo.ItemIndex];
  People.FieldByName('Color').AsString := DepartmentColors[DepartmentCombo.ItemIndex];
  SetManager(manager);
  People.Post;
  ShowLastAction(Format(sSaved, [NameEdit.Text]));
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  manager: string;
begin
  manager := People.FieldByName('Name').AsString;
  AddPerson(FNextId, People.FieldByName('Id').AsInteger, sNewPerson, sNewTitle,
    People.FieldByName('Department').AsString);
  Inc(FNextId);
  ShowLastAction(Format(sAdded, [manager]));
end;

procedure TForm1.RemoveButtonClick(Sender: TObject);
var
  person: string;
  id: Integer;
begin
  person := People.FieldByName('Name').AsString;
  id := People.FieldByName('Id').AsInteger;
  if People.Locate('ManagerId', id, []) then
  begin
    People.Locate('Id', id, []);
    ShowLastAction(Format(sHasReports, [person]));
    Exit;
  end;
  People.Delete;
  ShowLastAction(Format(sRemoved, [person]));
end;

procedure TForm1.EditorButtonClick(Sender: TObject);
begin
  BloxEditor.Execute;
end;

{ the look of the edited chart stays; its texts, colours and lines are those of the records again }
procedure TForm1.BloxEditorClose(Sender: TObject; AResult: TModalResult);
begin
  PeopleAdapter.UpdateDiagram;
  ShowWholeChart;
end;

end.
