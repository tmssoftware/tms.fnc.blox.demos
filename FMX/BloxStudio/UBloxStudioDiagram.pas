unit UBloxStudioDiagram;

{ One diagram of Blox Studio: the diagram editor window of TMS FNC Blox (TTMSFNCBloxEditorWindow) on a form of its
  own, without a control, so New, Open and Save work on files. }

interface

uses
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.TMSFNCEditorsTools,
  FMX.TMSFNCBloxTemplates, FMX.TMSFNCBloxEditor;

type
  TBloxStudioDiagramClosed = procedure(const AFileName: string) of object;

  TBloxStudioDiagramForm = class(TForm)
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FWindow: TTMSFNCBloxEditorWindow;
    FOnClosed: TBloxStudioDiagramClosed;
  public
    constructor Create(AOwner: TComponent); override;
    procedure NewDiagram(ATemplate: TTMSFNCBloxDiagramTemplate);
    procedure OpenFile(const AFileName: string);
    property Window: TTMSFNCBloxEditorWindow read FWindow;
    { tells the start page which file the window had, to keep it in the recent diagrams }
    property OnClosed: TBloxStudioDiagramClosed read FOnClosed write FOnClosed;
  end;

implementation

{$R *.fmx}

constructor TBloxStudioDiagramForm.Create(AOwner: TComponent);
begin
  inherited;
  FWindow := TTMSFNCBloxEditorWindow.Create(Self);
  FWindow.Init(nil);
  FWindow.BuildOn(Self);
  TTMSFNCEditorTools.FitEditorFormToWorkArea(Self);
  FWindow.Layout;
end;

procedure TBloxStudioDiagramForm.NewDiagram(ATemplate: TTMSFNCBloxDiagramTemplate);
begin
  FWindow.NewDiagram(ATemplate);
  FWindow.Diagram.Presenter.ZoomMoveToFit(20);
end;

procedure TBloxStudioDiagramForm.OpenFile(const AFileName: string);
begin
  FWindow.OpenFile(AFileName);
  FWindow.Diagram.Presenter.ZoomMoveToFit(20);
end;

procedure TBloxStudioDiagramForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FOnClosed) then
    FOnClosed(FWindow.FileName);
  Action := TCloseAction.caFree;
end;

end.
