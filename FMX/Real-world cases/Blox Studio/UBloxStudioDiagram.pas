unit UBloxStudioDiagram;

{ One diagram of Blox Studio: the diagram editor window of TMS FNC Blox (TTMSFNCBloxEditorWindow) on a form of its
  own, without a control, so New, Open and Save work on files. A changed diagram is not lost: closing the window, New
  and Open ask to save it first (Yes saves, No discards, Cancel keeps the window as it is).
  The Data pane of the window builds a diagram from records: the form gives it a data source with sample employees. }

interface

uses
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.DialogService.Sync,
  Data.DB, Datasnap.DBClient, {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} FMX.TMSFNCEditorsTools,
  FMX.TMSFNCBloxTemplates, FMX.TMSFNCBloxLayout, FMX.TMSFNCBloxCommands, FMX.TMSFNCBloxProperties, FMX.TMSFNCBloxEditor;

type
  TBloxStudioDiagramClosed = procedure(const AFileName: string) of object;

  TBloxStudioDiagramForm = class(TForm)
    Employees: TClientDataSet;
    EmployeesSource: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    FWindow: TTMSFNCBloxEditorWindow;
    FOnClosed: TBloxStudioDiagramClosed;
    procedure FillEmployees;
    procedure DoReplaceDiagram(Sender: TObject; var AAllow: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    procedure NewDiagram(ATemplate: TTMSFNCBloxDiagramTemplate);
    procedure OpenFile(const AFileName: string);
    { an org chart of the sample employees, with the Data pane open }
    procedure BuildFromData;
    { asks to save a changed diagram: True when the window may go on (saved or discarded), False on Cancel }
    function SaveChanges: Boolean;
    property Window: TTMSFNCBloxEditorWindow read FWindow;
    { tells the start page which file the window had, to keep it in the recent diagrams }
    property OnClosed: TBloxStudioDiagramClosed read FOnClosed write FOnClosed;
  end;

implementation

{$R *.fmx}

const
  { the room around the diagram of the records. ZoomMoveToFit moves the shapes, so a new or opened diagram is shown
    as it is: moved, it would count as changed }
  FitMargin = 20;

resourcestring
  sNewDiagramName = 'the new diagram';
  sSaveChanges = 'Save the changes to %s?';

constructor TBloxStudioDiagramForm.Create(AOwner: TComponent);
begin
  inherited;
  FWindow := TTMSFNCBloxEditorWindow.Create(Self);
  FWindow.Init(nil);
  FWindow.BuildOn(Self);
  FWindow.OnReplaceDiagram := DoReplaceDiagram;
  FillEmployees;
  FWindow.Data.AddSource(EmployeesSource);
  TTMSFNCEditorTools.FitEditorFormToWorkArea(Self);
  FWindow.Layout;
end;

procedure TBloxStudioDiagramForm.FillEmployees;
begin
  Employees.FieldDefs.Add('Id', ftInteger);
  Employees.FieldDefs.Add('ManagerId', ftInteger);
  Employees.FieldDefs.Add('Name', ftString, 40);
  Employees.FieldDefs.Add('Color', ftString, 20);
  Employees.CreateDataSet;
  Employees.AppendRecord([1, nil, 'Director', '#4F6BED']);
  Employees.AppendRecord([2, 1, 'Sales', '#13A10E']);
  Employees.AppendRecord([3, 1, 'Production', '#CA5010']);
  Employees.AppendRecord([4, 1, 'Finance', '#8764B8']);
  Employees.AppendRecord([5, 2, 'Domestic', '#13A10E']);
  Employees.AppendRecord([6, 2, 'Export', '#13A10E']);
  Employees.AppendRecord([7, 3, 'Workshop', '#CA5010']);
  Employees.AppendRecord([8, 3, 'Warehouse', '#CA5010']);
end;

procedure TBloxStudioDiagramForm.BuildFromData;
begin
  FWindow.Mode := bemData;
  FWindow.Diagram.Layout.Kind := blkOrgChart;
  FWindow.Properties.RunFieldAction(bfDataBuild, 0);
  FWindow.Diagram.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TBloxStudioDiagramForm.NewDiagram(ATemplate: TTMSFNCBloxDiagramTemplate);
begin
  FWindow.NewDiagram(ATemplate);
end;

procedure TBloxStudioDiagramForm.OpenFile(const AFileName: string);
begin
  FWindow.OpenFile(AFileName);
end;

{ a changed diagram: Yes saves it (Cancel in the save dialog keeps the window), No discards it, Cancel keeps the
  window as it is; True when the window may go on }
function TBloxStudioDiagramForm.SaveChanges: Boolean;
var
  name: string;
begin
  Result := not FWindow.Modified;
  if Result then
    Exit;
  name := ExtractFileName(FWindow.FileName);
  if name = '' then
    name := sNewDiagramName;
  case TDialogServiceSync.MessageDialog(Format(sSaveChanges, [name]), TMsgDlgType.mtConfirmation,
    [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo, TMsgDlgBtn.mbCancel], TMsgDlgBtn.mbYes, 0) of
    mrYes:
    begin
      if FWindow.FileName <> '' then
        FWindow.SaveFile(FWindow.FileName)
      else
        FWindow.ExecuteCommand(becSave);
      Result := not FWindow.Modified;
    end;
    mrNo: Result := True;
  end;
end;

procedure TBloxStudioDiagramForm.DoReplaceDiagram(Sender: TObject; var AAllow: Boolean);
begin
  AAllow := SaveChanges;
end;

procedure TBloxStudioDiagramForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := SaveChanges;
end;

procedure TBloxStudioDiagramForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FOnClosed) then
    FOnClosed(FWindow.FileName);
  Action := TCloseAction.caFree;
end;

end.
