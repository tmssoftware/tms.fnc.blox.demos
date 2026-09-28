program SVGCustomBlock;

uses
  Vcl.Forms,
  WEBLib.Forms,
  USVGCustomBlock in 'USVGCustomBlock.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
