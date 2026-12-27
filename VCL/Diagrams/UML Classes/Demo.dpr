program Demo;

uses
  Vcl.Forms,
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDemo in '..\..\..\Shared Code\Form Unit\Diagrams\UML Classes\UDemo.pas' {Form1},
  UShopTypes in '..\..\..\Shared Code\Form Unit\Diagrams\UML Classes\UShopTypes.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
