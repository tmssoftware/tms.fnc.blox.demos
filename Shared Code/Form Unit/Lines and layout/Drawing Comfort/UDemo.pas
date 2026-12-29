unit UDemo;

{ TMS FNC Blox - Drawing Comfort

  Feature: the drawing aids of the diagram, each switched in Interaction: the shape shows under the pointer before it
  is placed, a shape dropped on a line goes between its ends, the text of a line is dragged along it, and a group
  collapses to one shape. Presenter.StartFormatPainter gives the look of one shape to another. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxSelector,
  VCL.TMSFNCBloxCommands, VCL.TMSFNCBloxCoreGroup,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit,
  FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxShapesFlowChart, FMX.TMSFNCBloxSelector,
  FMX.TMSFNCBloxCommands, FMX.TMSFNCBloxCoreGroup,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxShapesFlowChart,
  WEBLib.TMSFNCBloxSelector, WEBLib.TMSFNCBloxCommands, WEBLib.TMSFNCBloxCoreGroup, WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PreviewRow: TDemoBox;
    PreviewCheck: TCheckBox;
    PreviewLabel: TDemoLabel;
    DropRow: TDemoBox;
    DropCheck: TCheckBox;
    DropLabel: TDemoLabel;
    DragTextRow: TDemoBox;
    DragTextCheck: TCheckBox;
    DragTextLabel: TDemoLabel;
    CollapseRow: TDemoBox;
    CollapseCheck: TCheckBox;
    CollapseLabel: TDemoLabel;
    PainterButton: TDemoButton;
    GroupButton: TDemoButton;
    HintLabel: TDemoLabel;
    Shapes: TTMSFNCBloxSelector;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure OptionChange(Sender: TObject);
    procedure OptionLabelClick(Sender: TObject);
    procedure PainterButtonClick(Sender: TObject);
    procedure GroupButtonClick(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
  private
    procedure BuildOrder;
    function PaymentGroup: TTMSFNCBloxGroup;
    procedure ShowGroupButton;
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
  { the shape whose look the painter takes when nothing is selected }
  StyledId = 'CheckCredit';

resourcestring
  sNoStyled = 'Select a shape to copy its look';
  sStart = 'Drop "Check credit" on a line';
  sPainting = 'Click a shape to give it the look';
  sCollapsed = 'The group is one shape';
  sOpened = 'The group is open';
  sCollapseGroup = 'Collapse the group';
  sOpenGroup = 'Open the group';
  sPayment = 'Payment';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildOrder;
  ShowGroupButton;
  ShowLastAction(sStart);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([PreviewLabel, DropLabel, DragTextLabel, CollapseLabel]);
  ColorTexts([HintLabel], True);
end;

{ an order with its payment steps in a group, a loose shape to drop on a line and one with a look to copy }
procedure TForm1.BuildOrder;
var
  order, check, invoice, pay, ship, credit: TTMSFNCBloxBlock;
  group: TTMSFNCBloxGroup;
begin
  Blox.BeginUpdate;
  try
    order := Blox.AddBlock('Order', 40, 40, 130, 56, TTMSFNCBloxFlowTerminalBlock);
    check := Blox.AddBlock('In stock?', 40, 180, 130, 76, TTMSFNCBloxFlowDecisionBlock);
    invoice := Blox.AddBlock('Invoice', 290, 60, 130, 56);
    pay := Blox.AddBlock('Receive money', 290, 150, 130, 56);
    ship := Blox.AddBlock('Ship', 40, 340, 130, 56, TTMSFNCBloxFlowTerminalBlock);
    credit := Blox.AddBlock('Check credit', 290, 340, 130, 56);
    Blox.Connect(order, check);
    Blox.Connect(check, ship, 'yes');
    Blox.Connect(invoice, pay);
    credit.Id := StyledId;
    credit.Fill.Color := gcLightskyblue;
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.AddSelected(invoice);
  Blox.Presenter.AddSelected(pay);
  TTMSFNCBloxCommands.Execute(Blox, becGroup);
  group := PaymentGroup;
  if Assigned(group) then
    group.Caption := sPayment;
  Blox.Presenter.UnselectAll;
  Blox.Presenter.ClearUndoStack;
end;

function TForm1.PaymentGroup: TTMSFNCBloxGroup;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Blox.Blox.ElementCount - 1 do
    if Blox.Blox.Elements[I] is TTMSFNCBloxGroup then
      Exit(TTMSFNCBloxGroup(Blox.Blox.Elements[I]));
end;

procedure TForm1.ShowGroupButton;
var
  group: TTMSFNCBloxGroup;
begin
  group := PaymentGroup;
  GroupButton.Enabled := Assigned(group);
  if Assigned(group) and group.Collapsed then
    GroupButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := sOpenGroup
  else
    GroupButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := sCollapseGroup;
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
begin
  ShowGroupButton;
end;

procedure TForm1.OptionChange(Sender: TObject);
begin
  Blox.Interaction.ShowPlacementPreview := IsOn(PreviewCheck);
  Blox.Interaction.AllowDropOnLine := IsOn(DropCheck);
  Blox.Interaction.AllowDragLineText := IsOn(DragTextCheck);
  Blox.Interaction.AllowCollapseGroups := IsOn(CollapseCheck);
end;

{ on WEB a change in code gives no event }
procedure TForm1.OptionLabelClick(Sender: TObject);
begin
  OptionChange(ToggleCheck(Sender));
end;

procedure TForm1.PainterButtonClick(Sender: TObject);
var
  styled: TTMSFNCBloxElement;
begin
  if Blox.Presenter.SelectedCount = 0 then
  begin
    styled := Blox.Blox.FindElement(StyledId);
    if not Assigned(styled) then
    begin
      ShowLastAction(sNoStyled);
      Exit;
    end;
    Blox.Presenter.AddSelected(styled);
  end;
  Blox.Presenter.StartFormatPainter;
  { an open group has no look to copy }
  if Blox.FormatPainterActive then
    ShowLastAction(sPainting)
  else
    ShowLastAction(sNoStyled);
end;

procedure TForm1.GroupButtonClick(Sender: TObject);
var
  group: TTMSFNCBloxGroup;
  collapse: Boolean;
begin
  group := PaymentGroup;
  if not Assigned(group) then
    Exit;
  collapse := not group.Collapsed;
  Blox.CollapseGroup(group, collapse);
  ShowGroupButton;
  if collapse then
    ShowLastAction(sCollapsed)
  else
    ShowLastAction(sOpened);
end;

end.
