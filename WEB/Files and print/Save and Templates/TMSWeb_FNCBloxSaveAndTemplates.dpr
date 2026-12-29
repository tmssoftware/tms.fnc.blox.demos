program TMSWeb_FNCBloxSaveAndTemplates;

uses
  WEBLib.Forms,
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm: TWebForm} {*.html},
  UDemo in '..\..\..\Shared Code\Form Unit\Files and print\Save and Templates\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
