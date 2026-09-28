unit UDemo;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomScrollControl, FMX.TMSFNCBloxControl,
  FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreUtils, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxCorePolygon, FMX.TMSFNCBloxCoreTextCell,
  FMX.TMSFNCBloxCoreLineArrow, FMX.TMSFNCBloxCoreLinkPoint,
  FMX.TMSFNCBloxCoreHandle, FMX.TMSFNCBloxCoreGroup, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxUIRegistration,
  FMX.TMSFNCBloxUISnapGrid, FMX.TMSFNCBloxUIRenderer;

type
  TForm66 = class(TForm)
    TMSFNCBloxControl1: TTMSFNCBloxControl;
    Panel1: TPanel;
    Button1: TButton;
    CheckBox1: TCheckBox;
    TMSFNCBloxSelector1: TTMSFNCBloxSelector;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBox1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form66: TForm66;

implementation

{$R *.fmx}

uses
  FMX.TMSFNCBloxShapesFlowChart,
  FMX.TMSFNCBloxShapesDFD;

procedure TForm66.Button1Click(Sender: TObject);
var
  fn: string;
begin
  fn := TTMSFNCUtils.GetDocumentsPath + PthDel + 'Blox.png';
  TMSFNCBloxControl1.SaveToImage(fn);
  TTMSFNCUtils.OpenFile(fn, Button1);
end;

procedure TForm66.CheckBox1Change(Sender: TObject);
begin
  TMSFNCBloxSelector1.Visible := CheckBox1.IsChecked;
  if TMSFNCBloxSelector1.Visible then
    Width := Width + Round(TMSFNCBloxSelector1.Width)
  else
    Width := Width - Round(TMSFNCBloxSelector1.Width);
end;

procedure TForm66.FormCreate(Sender: TObject);
var
  tb: TTMSFNCBloxFlowTerminalBlock;
  ab, abf, abfx: TTMSFNCBloxFlowActionBlock;
  dcb: TTMSFNCBloxFlowDecisionBlock;
  l: TTMSFNCBloxDFDDataFlowLine;
  c1, c2, c3: TTMSFNCGraphicsColor;
begin
  c1 := MakeGraphicsColor(246, 62, 74);
  c2 := MakeGraphicsColor(33, 183, 131);
  c3 := MakeGraphicsColor(23, 110, 168);

  TMSFNCBloxControl1.BeginUpdate;
  tb := TTMSFNCBloxFlowTerminalBlock.Create;
  tb.Left := 10;
  tb.Top := 10;
  tb.FillColor := c1;
  tb.StrokeColor := c1;
  tb.Text := 'Start';
  tb.FontSize := 12;
  tb.TextColor := gcWhite;
  tb.FontStyle := [xsBold];
  tb.Width := tb.Width + 20;
  tb.Height := tb.Height + 20;
  TMSFNCBloxControl1.Blox.Add(tb);

  ab := TTMSFNCBloxFlowActionBlock.Create;
  ab.Left := tb.Left;
  ab.Top := tb.Top + tb.Height + 100;
  ab.FillColor := c3;
  ab.StrokeColor := c3;
  ab.Text := 'Edit Video';
  ab.FontSize := 12;
  ab.TextColor := gcWhite;
  ab.FontStyle := [xsBold];
  ab.Width := ab.Width + 20;
  ab.Height := ab.Height + 20;
  TMSFNCBloxControl1.Blox.Add(ab);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := tb.LinkPoints[1];
  l.TargetLinkPoint.AnchorLink := ab.LinkPoints[0];
  TMSFNCBloxControl1.Blox.Add(l);

  dcb := TTMSFNCBloxFlowDecisionBlock.Create;
  dcb.Left := ab.Left + ab.Width + 100;
  dcb.Top := ab.Top;
  dcb.FillColor := c2;
  dcb.StrokeColor := c2;
  dcb.Text := 'Smaller'#13#10'than 2GB in size?';
  dcb.FontSize := 12;
  dcb.TextColor := gcWhite;
  dcb.FontStyle := [xsBold];
  dcb.Width := dcb.Width + 100;
  dcb.Height := dcb.Height + 75;
  dcb.Top := ab.Top + (ab.Height - dcb.Height) / 2;
  TMSFNCBloxControl1.Blox.Add(dcb);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := ab.LinkPoints[3];
  l.TargetLinkPoint.AnchorLink := dcb.LinkPoints[2];
  TMSFNCBloxControl1.Blox.Add(l);

  ab := TTMSFNCBloxFlowActionBlock.Create;
  ab.Left := dcb.Left + dcb.Width + 100;
  ab.FillColor := c3;
  ab.StrokeColor := c3;
  ab.Text := 'Click to upload';
  ab.FontSize := 12;
  ab.TextColor := gcWhite;
  ab.FontStyle := [xsBold];
  ab.Width := ab.Width + 20;
  ab.Height := ab.Height + 20;
  ab.Top := dcb.Top + (dcb.Height - ab.Height) / 2;
  TMSFNCBloxControl1.Blox.Add(ab);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := dcb.LinkPoints[3];
  l.TargetLinkPoint.AnchorLink := ab.LinkPoints[2];
  l.Text := 'YES';
  l.FontSize := 12;
  l.FontStyle := [xsBold];
  TMSFNCBloxControl1.Blox.Add(l);

  dcb := TTMSFNCBloxFlowDecisionBlock.Create;
  dcb.FillColor := c2;
  dcb.StrokeColor := c2;
  dcb.Text := 'Already have an account?';
  dcb.FontSize := 12;
  dcb.TextColor := gcWhite;
  dcb.FontStyle := [xsBold];
  dcb.Width := dcb.Width + 100;
  dcb.Height := dcb.Height + 75;
  dcb.Top := ab.Top + ab.Height + 100;
  dcb.Left := ab.Left + (ab.Width - dcb.Width) / 2;
  TMSFNCBloxControl1.Blox.Add(dcb);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := ab.LinkPoints[1];
  l.TargetLinkPoint.AnchorLink := dcb.LinkPoints[0];
  TMSFNCBloxControl1.Blox.Add(l);

  ab := TTMSFNCBloxFlowActionBlock.Create;
  ab.FillColor := c3;
  ab.StrokeColor := c3;
  ab.Text := 'Sign Up';
  ab.FontSize := 12;
  ab.TextColor := gcWhite;
  ab.FontStyle := [xsBold];
  ab.Width := ab.Width + 20;
  ab.Height := ab.Height + 20;
  ab.Left := dcb.Left - ab.Width - 100;
  ab.Top := dcb.Top + (dcb.Height - ab.Height) / 2;
  TMSFNCBloxControl1.Blox.Add(ab);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := dcb.LinkPoints[2];
  l.TargetLinkPoint.AnchorLink := ab.LinkPoints[3];
  l.Text := 'NO';
  l.FontSize := 12;
  l.FontStyle := [xsBold];
  TMSFNCBloxControl1.Blox.Add(l);

  ab := TTMSFNCBloxFlowActionBlock.Create;
  ab.FillColor := c3;
  ab.StrokeColor := c3;
  ab.Text := 'Login';
  ab.FontSize := 12;
  ab.TextColor := gcWhite;
  ab.FontStyle := [xsBold];
  ab.Width := ab.Width + 20;
  ab.Height := ab.Height + 20;
  ab.Left := dcb.Left + (dcb.Width - ab.Width) / 2;
  ab.Top := dcb.Top + dcb.Height + 100;
  TMSFNCBloxControl1.Blox.Add(ab);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := dcb.LinkPoints[1];
  l.TargetLinkPoint.AnchorLink := ab.LinkPoints[0];
  l.Text := 'YES';
  l.FontSize := 12;
  l.FontStyle := [xsBold];
  TMSFNCBloxControl1.Blox.Add(l);

  abf := TTMSFNCBloxFlowActionBlock.Create;
  abf.FillColor := c3;
  abf.StrokeColor := c3;
  abf.Text := 'Browse to upload';
  abf.FontSize := 12;
  abf.TextColor := gcWhite;
  abf.FontStyle := [xsBold];
  abf.Width := abf.Width + 20;
  abf.Height := abf.Height + 20;
  abf.Left := ab.Left + ab.Width + 100;
  abf.Top := ab.Top;
  TMSFNCBloxControl1.Blox.Add(abf);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := ab.LinkPoints[3];
  l.TargetLinkPoint.AnchorLink := abf.LinkPoints[2];
  TMSFNCBloxControl1.Blox.Add(l);

  abfx := TTMSFNCBloxFlowActionBlock.Create;
  abfx.FillColor := c3;
  abfx.StrokeColor := c3;
  abfx.Text := 'Assign tags to upload';
  abfx.FontSize := 12;
  abfx.TextColor := gcWhite;
  abfx.FontStyle := [xsBold];
  abfx.Width := abfx.Width + 20;
  abfx.Height := abfx.Height + 20;
  abfx.Left := abf.Left + abf.Width + 100;
  abfx.Top := abf.Top;
  TMSFNCBloxControl1.Blox.Add(abfx);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := abf.LinkPoints[3];
  l.TargetLinkPoint.AnchorLink := abfx.LinkPoints[2];
  TMSFNCBloxControl1.Blox.Add(l);

  tb := TTMSFNCBloxFlowTerminalBlock.Create;
  tb.FillColor := c1;
  tb.StrokeColor := c1;
  tb.Text := 'Click to save and upload';
  tb.FontSize := 12;
  tb.TextColor := gcWhite;
  tb.FontStyle := [xsBold];
  tb.Width := tb.Width + 20;
  tb.Height := tb.Height + 20;
  tb.Left := abfx.Left + (abfx.Width - tb.Width) / 2;
  tb.Top := abfx.Top + abfx.Height + 100;
  TMSFNCBloxControl1.Blox.Add(tb);

  l := TTMSFNCBloxDFDDataFlowLine.Create;
  l.StrokeColor := c3;
  l.StrokeWidth := 3;
  l.SourceLinkPoint.AnchorLink := abfx.LinkPoints[1];
  l.TargetLinkPoint.AnchorLink := tb.LinkPoints[0];
  TMSFNCBloxControl1.Blox.Add(l);

  TMSFNCBloxControl1.EndUpdate;
end;

end.
