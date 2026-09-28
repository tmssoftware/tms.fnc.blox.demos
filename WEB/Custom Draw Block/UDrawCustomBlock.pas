unit UDrawCustomBlock;

interface

uses
  System.SysUtils, System.Classes, JS, Web, WEBLib.Graphics, WEBLib.Controls,
  WEBLib.Forms, WEBLib.Dialogs, VCL.TMSFNCTypes, VCL.TMSFNCUtils,
  VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCBloxCoreTypes,
  VCL.TMSFNCBloxCoreUtils, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCorePolygon,
  VCL.TMSFNCBloxCoreTextCell, VCL.TMSFNCBloxCoreLineArrow,
  VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxCoreHandle,
  VCL.TMSFNCBloxCoreGroup, VCL.TMSFNCBloxUISnapGrid, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxUIRegistration,
  VCL.TMSFNCBloxUIRenderer, Vcl.Controls, Vcl.StdCtrls, WEBLib.StdCtrls,
  VCL.TMSFNCBloxSelector, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomScrollControl, VCL.TMSFNCBloxControl;

type
 TAndPortBlock = class(TTMSFNCBloxBlock)
 public
   constructor Create; override;
   procedure GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer); override;
 end;

  TForm1 = class(TWebForm)
    TMSFNCBloxControl1: TTMSFNCBloxControl;
    TMSFNCBloxSelector1: TTMSFNCBloxSelector;
    WebLabel1: TWebLabel;
    procedure WebLabel1Click(Sender: TObject);
    procedure TMSFNCBloxControl1RegisterElements(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.TMSFNCBloxControl1RegisterElements(Sender: TObject);
begin
  RegisterElement(TAndPortBlock, '', 'AND Port', 'All Port Blocks');
end;

procedure TForm1.WebLabel1Click(Sender: TObject);
begin
  TTMSFNCUtils.OpenURL('https://www.tmssoftware.com/site/tmsfncblox.asp');
end;

{ TAndPortBlock }

constructor TAndPortBlock.Create;
var
  w, h: Double;
begin
  inherited;

  w := OriginalRect.Right - OriginalRect.Left;
  h := OriginalRect.Bottom - OriginalRect.Top;

  LinkPoints.Clear;
  LinkPoints.AddLink(0, h / 4, aoLeft);
  LinkPoints.AddLink(0, 3 * h / 4, aoLeft);
  LinkPoints.AddLink(w, h / 2, aoRight);
end;

procedure TAndPortBlock.GetBlockPath(APath: TTMSFNCBloxPath; ADrawer: TTMSFNCBloxBlockDrawer);
var
  poly: TTMSFNCBloxPointArray;
  w, h: Double;
begin
  inherited;
  APath.Reset;

  w := OriginalRect.Right - OriginalRect.Left;
  h := OriginalRect.Bottom - OriginalRect.Top;

  APath.AddLine(0, h/4, w/4, h/4);
  APath.CloseFigure(False);

  APath.AddLine(0, 3 * h / 4, w/4, 3 * h / 4);
  APath.CloseFigure(False);

  APath.AddLine(w/4, 0, w/4, h);
  APath.AddLine(w/4, 0, w/2, 0);
  APath.AddArc(w/4, 0, w/2, h, 270, 180);
  APath.AddLine(w/2, h, w/4, h);
  APath.CloseFigure(False);

  APath.AddLine(3 * w / 4, h / 2, w, h / 2);
end;

end.