program DemoNavigator;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemoNavigator in 'UDemoNavigator.pas' {NavigatorDemoForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TNavigatorDemoForm, NavigatorDemoForm);
  Application.Run;
end.
