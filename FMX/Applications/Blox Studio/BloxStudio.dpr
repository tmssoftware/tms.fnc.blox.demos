program BloxStudio;

uses
  System.StartUpCopy,
  FMX.Forms,
  UBloxStudioStart in 'UBloxStudioStart.pas' {BloxStudioStartForm},
  UBloxStudioDiagram in 'UBloxStudioDiagram.pas' {BloxStudioDiagramForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TBloxStudioStartForm, BloxStudioStartForm);
  Application.Run;
end.
