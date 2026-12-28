unit UDemo;

{ TMS FNC Blox - Mermaid and CSV

  Feature: a diagram from Mermaid or CSV text, and the text from the diagram (TTMSFNCBloxTextConverter). Edit the
  text and make the diagram again, or change the diagram and get its text. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesBPMN, VCL.TMSFNCBloxTextFormats,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, FMX.Memo, FMX.ScrollBox, FMX.TMSFNCTypes,
  FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxShapesBPMN, FMX.TMSFNCBloxTextFormats,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesBPMN, WEBLib.TMSFNCBloxTextFormats, WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FormatCaption: TDemoLabel;
    FormatCombo: TDemoComboBox;
    DiagramButton: TDemoButton;
    TextButton: TDemoButton;
    SourceMemo: TMemo;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormatComboChange(Sender: TObject);
    procedure DiagramButtonClick(Sender: TObject);
    procedure TextButtonClick(Sender: TObject);
  private
    procedure MakeDiagram;
    procedure ShowText;
  protected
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
  MermaidFormat = 0;
  Order =
    'flowchart TD' + #13#10 +
    '  A([Order]) --> B{In stock?}' + #13#10 +
    '  B -->|Yes| C[[Pack]]' + #13#10 +
    '  B -->|No| D(Order it)' + #13#10 +
    '  D --> C' + #13#10 +
    '  C --> E([Shipped])';

resourcestring
  sStart = 'Change the text and make the diagram again';
  sMade = 'Diagram made from the %s text';
  sNothing = 'The text holds no shapes';
  sWritten = 'Text made from the diagram';

procedure TForm1.FormCreate(Sender: TObject);
begin
  FormatCombo.ItemIndex := MermaidFormat;
  SourceMemo.Lines.Text := Order;
  MakeDiagram;
  Blox.Presenter.ClearUndoStack;
  ShowLastAction(sStart);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([FormatCaption]);
end;

{ the text takes the place of the diagram, as one undo step }
procedure TForm1.MakeDiagram;
var
  converter: TTMSFNCBloxTextConverter;
begin
  converter := TTMSFNCBloxTextConverter.Create(Blox);
  try
    if FormatCombo.ItemIndex = MermaidFormat then
      converter.LoadFromMermaid(SourceMemo.Lines.Text)
    else
      converter.LoadFromCSV(SourceMemo.Lines.Text);
    if converter.Diagram.ShapeCount = 0 then
      ShowLastAction(sNothing)
    else
      ShowLastAction(Format(sMade, [FormatCombo.Items[FormatCombo.ItemIndex]]));
  finally
    converter.Free;
  end;
  Blox.Presenter.ZoomMoveToFit(24);
end;

procedure TForm1.ShowText;
var
  converter: TTMSFNCBloxTextConverter;
begin
  converter := TTMSFNCBloxTextConverter.Create(Blox);
  try
    if FormatCombo.ItemIndex = MermaidFormat then
      SourceMemo.Lines.Text := converter.SaveToMermaid
    else
      SourceMemo.Lines.Text := converter.SaveToCSV;
  finally
    converter.Free;
  end;
end;

procedure TForm1.FormatComboChange(Sender: TObject);
begin
  if FormatCombo.ItemIndex >= 0 then
    ShowText;
end;

procedure TForm1.DiagramButtonClick(Sender: TObject);
begin
  MakeDiagram;
end;

procedure TForm1.TextButtonClick(Sender: TObject);
begin
  ShowText;
  ShowLastAction(sWritten);
end;

end.
