unit UBloxStudioDiagram;

{ One diagram of Blox Studio: the diagram editor window of TMS FNC Blox (TTMSFNCBloxEditorWindow) on a form of its
  own, without a control, so New, Open and Save work on files. A changed diagram is not lost: closing the window, New
  and Open ask to save it first (Yes saves, No discards, Cancel keeps the window as it is). }

interface

uses
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.DialogService.Sync,
  FMX.TMSFNCEditorsTools, FMX.TMSFNCBloxTemplates, FMX.TMSFNCBloxEditor;

type
  TBloxStudioDiagramClosed = procedure(const AFileName: string) of object;

  TBloxStudioDiagramForm = class(TForm)
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    FWindow: TTMSFNCBloxEditorWindow;
    FOnClosed: TBloxStudioDiagramClosed;
    procedure DoReplaceDiagram(Sender: TObject; var AAllow: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    procedure NewDiagram(ATemplate: TTMSFNCBloxDiagramTemplate);
    procedure OpenFile(const AFileName: string);
    { asks to save a changed diagram: True when the window may go on (saved or discarded), False on Cancel }
    function SaveChanges: Boolean;
    property Window: TTMSFNCBloxEditorWindow read FWindow;
    { tells the start page which file the window had, to keep it in the recent diagrams }
    property OnClosed: TBloxStudioDiagramClosed read FOnClosed write FOnClosed;
  end;

implementation

{$R *.fmx}

const
  { the room around a diagram that is fitted in the window }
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
  TTMSFNCEditorTools.FitEditorFormToWorkArea(Self);
  FWindow.Layout;
end;

procedure TBloxStudioDiagramForm.NewDiagram(ATemplate: TTMSFNCBloxDiagramTemplate);
begin
  FWindow.NewDiagram(ATemplate);
  FWindow.Diagram.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TBloxStudioDiagramForm.OpenFile(const AFileName: string);
begin
  FWindow.OpenFile(AFileName);
  FWindow.Diagram.Presenter.ZoomMoveToFit(FitMargin);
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
