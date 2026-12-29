unit UDemo;

{ TMS FNC Blox - Write Back

  Feature: a diagram of the records of a dataset that writes its changes back. The database adapter
  (TTMSFNCBloxDatabaseAdapter, set up in the designer) draws a block for every task and a line from its parent.
  With WriteBack on, the text of a block, a line that gives it another parent and a deleted block change the
  records, at once or on save. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Datasnap.DBClient, MidasLib, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxDatabaseAdapter,
  VCL.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, Data.DB, Datasnap.DBClient,
  {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} FMX.TMSFNCTheme,
  FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxDatabaseAdapter, FMX.TMSFNCBloxLayout,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, DB, WEBLib.CDS,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine,
  WEBLib.TMSFNCBloxDatabaseAdapter, WEBLib.TMSFNCBloxLayout, WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    WhenCaption: TDemoLabel;
    WhenCombo: TDemoComboBox;
    SaveRow: TDemoBox;
    SaveButton: TDemoButton;
    DiscardButton: TDemoButton;
    ChangesLabel: TDemoLabel;
    DeleteRow: TDemoBox;
    DeleteCheck: TCheckBox;
    DeleteLabel: TDemoLabel;
    LinesRow: TDemoBox;
    LinesCheck: TCheckBox;
    LinesLabel: TDemoLabel;
    TaskCaption: TDemoLabel;
    TaskEdit: TEdit;
    RenameButton: TDemoButton;
    RecordsCard: TDemoCard;
    RecordsCaption: TDemoLabel;
    RecordsList: TListBox;
    Blox: TTMSFNCBloxControl;
    Adapter: TTMSFNCBloxDatabaseAdapter;
    Tasks: TClientDataSet;
    TaskSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure WhenComboChange(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure DiscardButtonClick(Sender: TObject);
    procedure OptionChange(Sender: TObject);
    procedure OptionLabelClick(Sender: TObject);
    procedure RenameButtonClick(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
    procedure AdapterAfterUpdateDiagram(Sender: TObject);
    procedure AdapterChangesChange(Sender: TObject);
    procedure AdapterWriteError(Sender: TObject; const AKey, AMessage: string; var AHandled: Boolean);
    procedure TasksChanged(DataSet: TDataSet);
  private
    procedure FillTasks;
    procedure AddTask(AId, AParent: Integer; const ATask: string);
    procedure ShowRecords;
    procedure ShowChanges;
    function SelectedBlock: TTMSFNCBloxBlock;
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
  NoParent = 0;

resourcestring
  sStart = 'Change the text of a task, or delete one';
  sWait = '%d changes wait';
  sNoWait = 'No changes wait';
  sSaved = 'Changes saved';
  sDiscarded = 'Changes taken back';
  sTextChanged = 'Task changed';
  sRecord = '%s, %s, parent %s';

procedure TForm1.FormCreate(Sender: TObject);
begin
  WhenCombo.ItemIndex := 0;
  { lines come from the records only: none is drawn from a link point }
  Blox.Presenter.ConnectionLineId := '';
  FillTasks;
  ShowRecords;
  ShowChanges;
  ShowLastAction(sStart);
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomMoveToFit(24);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([WhenCaption, ChangesLabel, DeleteLabel, LinesLabel, TaskCaption, RecordsCaption]);
  ColorCards([RecordsCard]);
  ColorList(RecordsList);
end;

{ the records; a real application opens its own dataset here }
procedure TForm1.FillTasks;
begin
  Tasks.FieldDefs.Add('Id', ftInteger);
  Tasks.FieldDefs.Add('Task', ftString, 40);
  Tasks.FieldDefs.Add('ParentId', ftInteger);
  Tasks.CreateDataSet;
  { TMS WEB Core does not open it with CreateDataSet }
  Tasks.Open;
  Tasks.DisableControls;
  try
    AddTask(1, NoParent, 'Open the shop');
    AddTask(2, 1, 'Fit out');
    AddTask(3, 1, 'Stock');
    AddTask(4, 2, 'Paint');
    AddTask(5, 2, 'Shelves');
    AddTask(6, 3, 'Order goods');
  finally
    Tasks.EnableControls;
  end;
end;

procedure TForm1.AddTask(AId, AParent: Integer; const ATask: string);
begin
  Tasks.Append;
  Tasks.FieldByName('Id').AsInteger := AId;
  Tasks.FieldByName('Task').AsString := ATask;
  if AParent <> NoParent then
    Tasks.FieldByName('ParentId').AsInteger := AParent;
  Tasks.Post;
end;

procedure TForm1.ShowRecords;
var
  current: TBookmark;
begin
  current := Tasks.Bookmark;
  Tasks.DisableControls;
  RecordsList.Items.BeginUpdate;
  try
    RecordsList.Items.Clear;
    Tasks.First;
    while not Tasks.Eof do
    begin
      RecordsList.Items.Add(Format(sRecord, [Tasks.FieldByName('Id').AsString, Tasks.FieldByName('Task').AsString,
        Tasks.FieldByName('ParentId').AsString]));
      Tasks.Next;
    end;
    if not Tasks.IsEmpty and Tasks.BookmarkValid(current) then
      Tasks.Bookmark := current;
  finally
    RecordsList.Items.EndUpdate;
    Tasks.EnableControls;
  end;
  ColorList(RecordsList);
end;

procedure TForm1.ShowChanges;
begin
  if Adapter.ChangeCount = 0 then
    SetLabelText(ChangesLabel, sNoWait)
  else
    SetLabelText(ChangesLabel, Format(sWait, [Adapter.ChangeCount]));
  SaveButton.Enabled := Adapter.ChangeCount > 0;
  DiscardButton.Enabled := Adapter.ChangeCount > 0;
end;

function TForm1.SelectedBlock: TTMSFNCBloxBlock;
begin
  Result := nil;
  if (Blox.Presenter.SelectedCount = 1) and (Blox.Presenter.Selecteds[0] is TTMSFNCBloxBlock) then
    Result := TTMSFNCBloxBlock(Blox.Presenter.Selecteds[0]);
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
var
  b: TTMSFNCBloxBlock;
begin
  b := SelectedBlock;
  RenameButton.Enabled := Assigned(b);
  if Assigned(b) then
    TaskEdit.Text := b.Text;
end;

procedure TForm1.AdapterAfterUpdateDiagram(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomMoveToFit(24);
end;

procedure TForm1.AdapterChangesChange(Sender: TObject);
begin
  ShowChanges;
end;

procedure TForm1.AdapterWriteError(Sender: TObject; const AKey, AMessage: string; var AHandled: Boolean);
begin
  ShowLastAction(AMessage);
  AHandled := True;
end;

{ the adapter posted or deleted a record }
procedure TForm1.TasksChanged(DataSet: TDataSet);
begin
  ShowRecords;
end;

procedure TForm1.WhenComboChange(Sender: TObject);
begin
  if WhenCombo.ItemIndex = 0 then
    Adapter.WriteBack := bwbAtOnce
  else
    Adapter.WriteBack := bwbOnSave;
  ShowChanges;
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  Adapter.SaveChanges;
  { a change the database refused still waits, with its message as the last action }
  if Adapter.ChangeCount = 0 then
    ShowLastAction(sSaved);
end;

procedure TForm1.DiscardButtonClick(Sender: TObject);
begin
  Adapter.DiscardChanges;
  ShowChanges;
  ShowLastAction(sDiscarded);
end;

procedure TForm1.OptionChange(Sender: TObject);
begin
  Adapter.DataOptions.DeleteRecords := IsOn(DeleteCheck);
  Adapter.DataOptions.LinesSetParent := IsOn(LinesCheck);
end;

{ on WEB a change in code gives no event }
procedure TForm1.OptionLabelClick(Sender: TObject);
begin
  OptionChange(ToggleCheck(Sender));
end;

{ the same change a user makes by typing in the block }
procedure TForm1.RenameButtonClick(Sender: TObject);
var
  b: TTMSFNCBloxBlock;
begin
  b := SelectedBlock;
  if not Assigned(b) then
    Exit;
  b.Text := TaskEdit.Text;
  { a change made in code is told to the diagram, that the adapter sees it }
  Blox.Presenter.Modified;
  ShowLastAction(sTextChanged);
end;

end.
