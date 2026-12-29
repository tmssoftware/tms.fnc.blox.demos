unit UDemo;

{ TMS FNC Blox - Database Tables

  Feature: database tables (TTMSFNCBloxTableBlock) with their columns, and crow's-foot lines
  (TTMSFNCBloxOneToManyLine) that run from one column to another. The column has a link point on each side. Choose a
  table, give it a new column or take one away. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesDatabase,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxShapesDatabase,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxShapesDatabase, WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TableCaption: TDemoLabel;
    TableCombo: TDemoComboBox;
    ColumnCaption: TDemoLabel;
    ColumnEdit: TEdit;
    TypeCombo: TDemoComboBox;
    KeyCombo: TDemoComboBox;
    AddButton: TDemoButton;
    RemoveCaption: TDemoLabel;
    ColumnCombo: TDemoComboBox;
    RemoveButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure TableComboChange(Sender: TObject);
    procedure OptionComboChange(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure RemoveButtonClick(Sender: TObject);
    procedure BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
    procedure BloxModified(Sender: TObject);
  private
    { True while the code fills the table combo box }
    FSyncing: Boolean;
    { the chosen table: its name can change }
    FTableId: string;
    procedure BuildSchema;
    function TableAt(AIndex: Integer): TTMSFNCBloxTableBlock;
    function Table: TTMSFNCBloxTableBlock;
    procedure ShowTables;
    procedure ShowColumns;
    procedure ShowColumnCode;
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
  TableWidth = 200;
  TableHeight = 100;
  KeyNames: array[TTMSFNCBloxColumnKey] of string = ('bckNone', 'bckPrimary', 'bckForeign');

resourcestring
  sStart = 'Click a table, then add a column';
  sAdded = '%s.%s added';
  sRemoved = '%s.%s removed';
  sExists = '%s has a column %s already';
  sNoName = 'A column needs a name';
  { the name of the undo step of a change made here }
  sUndoName = 'change columns';
  sCode = 'Orders := TTMSFNCBloxTableBlock(Blox.AddBlock(''Orders'', 340, 60, 200, 100, TTMSFNCBloxTableBlock));' +
    sLineBreak + 'Orders.Columns.AddColumn(''%s'', ''%s'', %s);' + sLineBreak +
    'Line := Blox.Connect(Customers, Orders, '''', TTMSFNCBloxOneToManyLine);' + sLineBreak +
    'Line.TargetLinkPoint.AnchorLink := Orders.Columns.Find(''CustomerId'').LeftLinkPoint;';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildSchema;
  TypeCombo.ItemIndex := 0;
  KeyCombo.ItemIndex := 0;
  ShowTables;
  ShowColumnCode;
  ShowLastAction(sStart);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([TableCaption, ColumnCaption, RemoveCaption]);
end;

{ customers order, an order has lines }
procedure TForm1.BuildSchema;
var
  customers, orders, lines: TTMSFNCBloxTableBlock;

  function AddTable(const AName: string; ALeft: Double): TTMSFNCBloxTableBlock;
  begin
    Result := TTMSFNCBloxTableBlock(Blox.AddBlock(AName, ALeft, 60, TableWidth, TableHeight,
      TTMSFNCBloxTableBlock));
  end;

  { from the key of the one table to the column of the other that holds it }
  procedure Relate(AOne, AMany: TTMSFNCBloxTableBlock; const AColumn: string);
  var
    line: TTMSFNCBloxLine;
  begin
    line := Blox.Connect(AOne, AMany, '', TTMSFNCBloxOneToManyLine);
    line.SourceLinkPoint.AnchorLink := AOne.Columns.Find('Id').RightLinkPoint;
    line.TargetLinkPoint.AnchorLink := AMany.Columns.Find(AColumn).LeftLinkPoint;
  end;

begin
  Blox.BeginUpdate;
  try
    customers := AddTable('Customers', 20);
    customers.Columns.AddColumn('Id', 'integer', bckPrimary);
    customers.Columns.AddColumn('Name', 'string');
    customers.Columns.AddColumn('City', 'string');
    orders := AddTable('Orders', 300);
    orders.Columns.AddColumn('Id', 'integer', bckPrimary);
    orders.Columns.AddColumn('CustomerId', 'integer', bckForeign);
    orders.Columns.AddColumn('OrderDate', 'date');
    lines := AddTable('OrderLines', 580);
    lines.Columns.AddColumn('Id', 'integer', bckPrimary);
    lines.Columns.AddColumn('OrderId', 'integer', bckForeign);
    lines.Columns.AddColumn('Product', 'string');
    lines.Columns.AddColumn('Quantity', 'integer');
    Relate(customers, orders, 'CustomerId');
    Relate(orders, lines, 'OrderId');
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

{ the table of the diagram at that place in the combo box; nil when the user deleted it }
function TForm1.TableAt(AIndex: Integer): TTMSFNCBloxTableBlock;
var
  I, n: Integer;
begin
  n := AIndex;
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxTableBlock then
    begin
      if n = 0 then
        Exit(TTMSFNCBloxTableBlock(Blox.Blox.Elements[I]));
      Dec(n);
    end;
  Result := nil;
end;

function TForm1.Table: TTMSFNCBloxTableBlock;
begin
  Result := TableAt(TableCombo.ItemIndex);
end;

{ the tables the diagram has now; the chosen one stays chosen }
procedure TForm1.ShowTables;
var
  I, chosen: Integer;
begin
  FSyncing := True;
  try
    TableCombo.Items.Clear;
    chosen := 0;
    I := 0;
    while TableAt(I) <> nil do
    begin
      TableCombo.Items.Add(TableAt(I).Text);
      if TableAt(I).Id = FTableId then
        chosen := I;
      Inc(I);
    end;
    if I = 0 then
      chosen := -1;
    TableCombo.ItemIndex := chosen;
  finally
    FSyncing := False;
  end;
  ShowColumns;
end;

procedure TForm1.ShowColumns;
var
  I: Integer;
  chosen: TTMSFNCBloxTableBlock;
begin
  chosen := Table;
  ColumnCombo.Items.Clear;
  AddButton.Enabled := Assigned(chosen);
  RemoveButton.Enabled := Assigned(chosen) and (chosen.Columns.Count > 0);
  if not Assigned(chosen) then
    Exit;
  FTableId := chosen.Id;
  for I := 0 to chosen.Columns.Count - 1 do
    ColumnCombo.Items.Add(chosen.Columns[I].Name);
  ColumnCombo.ItemIndex := chosen.Columns.Count - 1;
end;

{ the call that adds the column the settings describe }
procedure TForm1.ShowColumnCode;
begin
  ShowCode(Format(sCode, [ColumnEdit.Text, TypeCombo.Items[TypeCombo.ItemIndex],
    KeyNames[TTMSFNCBloxColumnKey(KeyCombo.ItemIndex)]]));
end;

procedure TForm1.TableComboChange(Sender: TObject);
begin
  if FSyncing or (Table = nil) then
    Exit;
  ShowColumns;
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(Table);
end;

{ a table deleted, brought back or renamed }
procedure TForm1.BloxModified(Sender: TObject);
begin
  ShowTables;
end;

procedure TForm1.OptionComboChange(Sender: TObject);
begin
  if (TypeCombo.ItemIndex >= 0) and (KeyCombo.ItemIndex >= 0) then
    ShowColumnCode;
end;

procedure TForm1.BloxElementClick(Sender: TObject; Element: TTMSFNCBloxElement);
var
  I: Integer;
begin
  for I := 0 to TableCombo.Items.Count - 1 do
    if TableAt(I) = Element then
    begin
      TableCombo.ItemIndex := I;
      ShowColumns;
    end;
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  chosen: TTMSFNCBloxTableBlock;
begin
  chosen := Table;
  if not Assigned(chosen) then
    Exit;
  if Trim(ColumnEdit.Text) = '' then
    ShowLastAction(sNoName)
  else if Assigned(chosen.Columns.Find(ColumnEdit.Text)) then
    ShowLastAction(Format(sExists, [chosen.Text, ColumnEdit.Text]))
  else
  begin
    chosen.Columns.AddColumn(ColumnEdit.Text, TypeCombo.Items[TypeCombo.ItemIndex],
      TTMSFNCBloxColumnKey(KeyCombo.ItemIndex));
    Blox.Presenter.PushUndoStack(sUndoName);
    ShowColumns;
    ShowColumnCode;
    Blox.Presenter.ZoomToFit;
    ShowLastAction(Format(sAdded, [chosen.Text, ColumnEdit.Text]));
  end;
end;

procedure TForm1.RemoveButtonClick(Sender: TObject);
var
  chosen: TTMSFNCBloxTableBlock;
  name: string;
begin
  chosen := Table;
  if not Assigned(chosen) or (ColumnCombo.ItemIndex < 0) or (ColumnCombo.ItemIndex >= chosen.Columns.Count) then
    Exit;
  name := chosen.Columns[ColumnCombo.ItemIndex].Name;
  chosen.Columns.Delete(ColumnCombo.ItemIndex);
  Blox.Presenter.PushUndoStack(sUndoName);
  ShowColumns;
  ShowLastAction(Format(sRemoved, [chosen.Text, name]));
end;

end.
