program NavigatorDemo;

uses
  Vcl.Forms,
  UNavigatorDemo in 'UNavigatorDemo.pas' {BloxNavigatorForm};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TBloxNavigatorForm, BloxNavigatorForm);
  Application.Run;
end.
