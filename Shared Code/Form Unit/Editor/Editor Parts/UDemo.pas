unit UDemo;

{ TMS FNC Blox - Editor Parts

  Feature: an editor of your own, put together from separate components. Each one is linked to the same
  TTMSFNCBloxControl with BloxControl and follows it by itself: TTMSFNCBloxCommandBar with the commands,
  TTMSFNCBloxSelector with the shapes, TTMSFNCBloxPropertiesPanel with what is selected (the columns of a table too)
  and TTMSFNCBloxLayersPanel with the layers. TTMSFNCBloxCommands runs a command from a button of your own. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCEditorPanel, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxSelector, VCL.TMSFNCBloxCommandBar,
  VCL.TMSFNCBloxCommands, VCL.TMSFNCBloxProperties, VCL.TMSFNCBloxLayersPanel, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreLayer, VCL.TMSFNCBloxShapesFlowChart, VCL.TMSFNCBloxShapesDatabase,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCEditorPanel, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxSelector, FMX.TMSFNCBloxCommandBar, FMX.TMSFNCBloxCommands, FMX.TMSFNCBloxProperties,
  FMX.TMSFNCBloxLayersPanel, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLayer, FMX.TMSFNCBloxShapesFlowChart,
  FMX.TMSFNCBloxShapesDatabase,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCEditorPanel, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxSelector,
  WEBLib.TMSFNCBloxCommandBar, WEBLib.TMSFNCBloxCommands, WEBLib.TMSFNCBloxProperties,
  WEBLib.TMSFNCBloxLayersPanel, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLayer,
  WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCBloxShapesDatabase,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    GroupCaption: TDemoLabel;
    GroupText: TDemoLabel;
    GroupButton: TDemoButton;
    CommandBar: TTMSFNCBloxCommandBar;
    Shapes: TTMSFNCBloxSelector;
    SidePane: TDemoBox;
    PropertiesPanel: TTMSFNCBloxPropertiesPanel;
    LayersPanel: TTMSFNCBloxLayersPanel;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure GroupButtonClick(Sender: TObject);
    procedure BloxChange(Sender: TObject);
  private
    procedure BuildOrderProcess;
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

resourcestring
  sProcessLayer = 'Process';
  sDataLayer = 'Data';
  sStart = 'Change the table, or select two shapes and group them';
  sGrouped = 'The selection is one group';
  sCode = 'CommandBar.BloxControl := Blox;' + sLineBreak + 'PropertiesPanel.BloxControl := Blox;' + sLineBreak +
    'TTMSFNCBloxCommands.Execute(Blox, becGroup);';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildOrderProcess;
  ShowCode(sCode);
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
  ColorTexts([GroupCaption]);
  ColorTexts([GroupText], True);
end;

{ an order process on one layer, the table it writes to on another; the table is selected, so the columns page shows }
procedure TForm1.BuildOrderProcess;
var
  process, data: TTMSFNCBloxLayer;
  received, inStock, pack, ship, backorder: TTMSFNCBloxBlock;
  orders: TTMSFNCBloxTableBlock;

  function AddStep(const AText: string; ALeft, ATop, AWidth: Double; AClass: TTMSFNCBloxBlockClass = nil): TTMSFNCBloxBlock;
  begin
    Result := Blox.AddBlock(AText, ALeft, ATop, AWidth, 60, AClass);
    Result.LayerObj := process;
  end;

  procedure Link(ASource, ATarget: TTMSFNCBloxBlock; ALayer: TTMSFNCBloxLayer; const AText: string = '');
  begin
    Blox.Connect(ASource, ATarget, AText).LayerObj := ALayer;
  end;

begin
  Blox.BeginUpdate;
  try
    process := Blox.Blox.Layers.Add(sProcessLayer);
    data := Blox.Blox.Layers.Add(sDataLayer);
    received := AddStep('Order received', 40, 20, 160, TTMSFNCBloxFlowTerminalBlock);
    inStock := AddStep('In stock?', 40, 120, 160, TTMSFNCBloxFlowDecisionBlock);
    pack := AddStep('Pack', 40, 240, 160);
    backorder := AddStep('Order from supplier', 260, 120, 160);
    ship := AddStep('Ship', 40, 340, 160, TTMSFNCBloxFlowTerminalBlock);
    orders := TTMSFNCBloxTableBlock(Blox.AddBlock('Orders', 260, 240, 180, 100, TTMSFNCBloxTableBlock));
    orders.LayerObj := data;
    orders.Columns.AddColumn('Id', 'integer', bckPrimary);
    orders.Columns.AddColumn('Customer', 'string');
    orders.Columns.AddColumn('Status', 'string');
    orders.Columns.AddColumn('ShippedOn', 'date');
    Link(received, inStock, process);
    Link(inStock, pack, process, 'Yes');
    Link(inStock, backorder, process, 'No');
    Link(pack, ship, process);
    Link(pack, orders, data);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.AddSelected(orders);
  PropertiesPanel.ShowPage(bepMembers);
end;

procedure TForm1.BloxChange(Sender: TObject);
begin
  ShowGroupButton;
end;

procedure TForm1.ShowGroupButton;
begin
  GroupButton.Enabled := TTMSFNCBloxCommands.CanExecute(Blox, becGroup);
end;

procedure TForm1.GroupButtonClick(Sender: TObject);
begin
  TTMSFNCBloxCommands.Execute(Blox, becGroup);
  ShowGroupButton;
  ShowLastAction(sGrouped);
end;

end.
