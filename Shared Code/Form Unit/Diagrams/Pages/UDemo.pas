unit UDemo;

{ TMS FNC Blox - Pages

  Feature: one diagram on several pages. TTMSFNCBloxPageTabs, linked with BloxControl, shows them as tabs under the
  diagram; the presenter adds, renames and deletes pages. A shape whose LinkTarget is 'page:' and the name of a page
  leads to that page (Interaction.AllowLinks). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreElement,
  VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxPageTabs, VCL.TMSFNCBloxLinkTarget,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxPageTabs, FMX.TMSFNCBloxLinkTarget,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxPageTabs,
  WEBLib.TMSFNCBloxLinkTarget, WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PageCaption: TDemoLabel;
    PageEdit: TEdit;
    PageRow: TDemoBox;
    AddButton: TDemoButton;
    RenameButton: TDemoButton;
    DeleteButton: TDemoButton;
    LinkCaption: TDemoLabel;
    LinkCombo: TDemoComboBox;
    FollowButton: TDemoButton;
    PageTabs: TTMSFNCBloxPageTabs;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure RenameButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure LinkComboChange(Sender: TObject);
    procedure FollowButtonClick(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
    procedure BloxPagesChange(Sender: TObject);
  private
    { True while the code fills the link combo box }
    FSyncing: Boolean;
    procedure BuildOrder;
    function SelectedShape: TTMSFNCBloxElement;
    procedure ShowPages;
    procedure ShowLink;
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
  PageLink = 'page:';

resourcestring
  sOverview = 'Order';
  sDelivery = 'Delivery';
  sNoLink = 'No link';
  sStart = 'Click a tab; Ctrl+click Delivery to follow its link';
  sShows = 'Page %s shows';
  { the name of the undo step of a change made here }
  sUndoName = 'change link';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildOrder;
  ShowPages;
  ShowLastAction(sStart);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([PageCaption, LinkCaption]);
end;

{ the order and, on a page of its own, what happens at Delivery }
procedure TForm1.BuildOrder;
var
  cart, payment, delivery, pack, send, back: TTMSFNCBloxBlock;
begin
  Blox.Presenter.RenamePage(0, sOverview);
  cart := Blox.AddBlock('Cart', 40, 80, 140, 60, TTMSFNCBloxFlowTerminalBlock);
  payment := Blox.AddBlock('Payment', 240, 80, 140, 60);
  delivery := Blox.AddBlock(sDelivery, 440, 80, 140, 60);
  delivery.LinkTarget := PageLink + sDelivery;
  Blox.Connect(cart, payment);
  Blox.Connect(payment, delivery);
  Blox.Presenter.AddPage(sDelivery);
  pack := Blox.AddBlock('Pack', 40, 80, 140, 60);
  send := Blox.AddBlock('Send', 240, 80, 140, 60);
  back := Blox.AddBlock('Back to the order', 440, 80, 160, 60, TTMSFNCBloxFlowTerminalBlock);
  back.LinkTarget := PageLink + sOverview;
  Blox.Connect(pack, send);
  Blox.Connect(send, back);
  Blox.Blox.ActivePage := 0;
  Blox.Presenter.ClearUndoStack;
end;

{ the one selected shape or line, nil without one }
function TForm1.SelectedShape: TTMSFNCBloxElement;
begin
  Result := nil;
  if Blox.Presenter.SelectedCount = 1 then
    Result := Blox.Presenter.Selecteds[0];
end;

{ the name of the page that shows and the pages a link can lead to }
procedure TForm1.ShowPages;
var
  I: Integer;
begin
  PageEdit.Text := Blox.Blox.Pages[Blox.Blox.ActivePage].Caption;
  FSyncing := True;
  try
    LinkCombo.Items.Clear;
    LinkCombo.Items.Add(sNoLink);
    for I := 0 to Blox.Blox.Pages.Count - 1 do
      LinkCombo.Items.Add(Blox.Blox.Pages[I].Caption);
  finally
    FSyncing := False;
  end;
  ShowLink;
end;

procedure TForm1.ShowLink;
var
  e: TTMSFNCBloxElement;
begin
  e := SelectedShape;
  LinkCombo.Enabled := Assigned(e);
  FSyncing := True;
  try
    if Assigned(e) then
      LinkCombo.ItemIndex := Blox.Blox.Pages.IndexOfName(BloxLinkPage(e.LinkTarget)) + 1
    else
      LinkCombo.ItemIndex := 0;
  finally
    FSyncing := False;
  end;
  { a link leads nowhere once its page has another name or is gone }
  FollowButton.Enabled := LinkCombo.ItemIndex > 0;
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
begin
  ShowLink;
end;

procedure TForm1.BloxPagesChange(Sender: TObject);
begin
  ShowPages;
  ShowLastAction(Format(sShows, [Blox.Blox.Pages[Blox.Blox.ActivePage].Caption]));
end;

procedure TForm1.LinkComboChange(Sender: TObject);
var
  e: TTMSFNCBloxElement;
begin
  e := SelectedShape;
  if FSyncing or not Assigned(e) then
    Exit;
  Blox.Presenter.UndoStack.BeginAction;
  try
    Blox.Presenter.UndoStack.Touch(e);
    if LinkCombo.ItemIndex > 0 then
      e.LinkTarget := PageLink + LinkCombo.Items[LinkCombo.ItemIndex]
    else
      e.LinkTarget := '';
  finally
    Blox.Presenter.UndoStack.EndAction(sUndoName);
  end;
  ShowLink;
end;

procedure TForm1.AddButtonClick(Sender: TObject);
begin
  Blox.Presenter.AddPage;
end;

procedure TForm1.RenameButtonClick(Sender: TObject);
begin
  Blox.Presenter.RenamePage(Blox.Blox.ActivePage, PageEdit.Text);
end;

procedure TForm1.DeleteButtonClick(Sender: TObject);
begin
  Blox.Presenter.DeletePage(Blox.Blox.ActivePage);
end;

procedure TForm1.FollowButtonClick(Sender: TObject);
var
  e: TTMSFNCBloxElement;
begin
  e := SelectedShape;
  if Assigned(e) then
    Blox.FollowLink(e);
end;

end.
