unit UDemo;

{ TMS FNC Blox - Layers

  An office and a shop on a layer each, and the cables of the office on a third one. LayerActions shows, hides, locks
  and unlocks a layer and moves the selection to another one, each as one undo step (Ctrl+Z). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLayer,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreElement, FMX.TMSFNCBloxCoreBlock,
  FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLayer,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLayer,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    VisibleCaption: TDemoLabel;
    OfficeVisibleRow: TDemoBox;
    OfficeVisibleCheck: TCheckBox;
    OfficeVisibleLabel: TDemoLabel;
    ShopVisibleRow: TDemoBox;
    ShopVisibleCheck: TCheckBox;
    ShopVisibleLabel: TDemoLabel;
    CablesVisibleRow: TDemoBox;
    CablesVisibleCheck: TCheckBox;
    CablesVisibleLabel: TDemoLabel;
    LockedCaption: TDemoLabel;
    OfficeLockedRow: TDemoBox;
    OfficeLockedCheck: TCheckBox;
    OfficeLockedLabel: TDemoLabel;
    CablesLockedRow: TDemoBox;
    CablesLockedCheck: TCheckBox;
    CablesLockedLabel: TDemoLabel;
    ShapeLayerCaption: TDemoLabel;
    ShapeLayerCombo: TDemoComboBox;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure LayerCheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ShapeLayerComboChange(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
    procedure BloxUndoRedo(Sender: TObject);
  private
    FShowing: Boolean;
    procedure BuildNetwork;
    procedure SetVisible(ALayer: TTMSFNCBloxLayer; AVisible: Boolean);
    procedure SetLocked(ALayer: TTMSFNCBloxLayer; ALocked: Boolean);
    procedure ShowLayers;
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

uses
  {$IFDEF FMX}FMX.TMSFNCBloxTestsBasic, FMX.TMSFNCBloxCoreTextCell{$ENDIF}
  {$IFDEF VCL}VCL.TMSFNCBloxTestsBasic, VCL.TMSFNCBloxCoreTextCell{$ENDIF}
  {$IFDEF WEBLIB}WEBLib.TMSFNCBloxTestsBasic, WEBLib.TMSFNCBloxCoreTextCell{$ENDIF};

const
  { the layers, in the order of ShapeLayerCombo }
  OfficeLayer = 0;
  ShopLayer = 1;
  CablesLayer = 2;
  LayerNames: array[OfficeLayer..CablesLayer] of string = ('Office', 'Shop', 'Cables');
  { the link points of a block }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;

resourcestring
  sStart = 'Select a shape, or hide a layer';
  sShown = '%s shown';
  sHidden = '%s hidden';
  sLocked = '%s locked: its shapes cannot be selected';
  sUnlocked = '%s unlocked';
  sMoved = 'Moved to the layer %s';
  sUndoRedo = 'Undo or redo: the settings follow';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetOn(ACheck: TCheckBox; AOn: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AOn;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildNetwork;
  ShowLayers;
  ShowLastAction(sStart);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([VisibleCaption, OfficeVisibleLabel, ShopVisibleLabel, CablesVisibleLabel, LockedCaption,
    OfficeLockedLabel, CablesLockedLabel, ShapeLayerCaption]);
end;

procedure TForm1.BuildNetwork;

  function AddShape(const AText: string; ALayer: Integer; ALeft, ATop, AWidth, AHeight: Double): TTMSFNCBloxBlock;
  begin
    Result := TTMSFNCBloxLinkableBlock.Create;
    Result.SetBounds(ALeft, ATop, AWidth, AHeight);
    Result.Shape := TTMSFNCBloxShapeType.RoundRect;
    Result.Text := AText;
    Blox.Blox.Add(Result);
    Result.LayerName := LayerNames[ALayer];
  end;

  procedure AddRoom(const AText: string; ALayer: Integer; ALeft, AWidth: Double);
  begin
    TTMSFNCBloxLinkableBlock(AddShape(AText, ALayer, ALeft, 40, AWidth, 400)).VertAlign :=
      TTMSFNCBloxVertAlign.vaTop;
  end;

  function AddDevice(const AText: string; ALayer: Integer; ALeft, ATop: Double): TTMSFNCBloxBlock;
  begin
    Result := AddShape(AText, ALayer, ALeft, ATop, 130, 70);
    TTMSFNCBloxLinkableBlock(Result).VertAlign := TTMSFNCBloxVertAlign.vaCenter;
  end;

  procedure AddCable(ASource, ATarget: TTMSFNCBloxBlock; ASourcePoint, ATargetPoint: Integer;
    ALayer: Integer = CablesLayer);
  var
    l: TTMSFNCBloxLine;
  begin
    l := TTMSFNCBloxLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    Blox.Blox.Add(l);
    l.LayerName := LayerNames[ALayer];
  end;

var
  I: Integer;
  router, switch, shopRouter: TTMSFNCBloxBlock;
begin
  Blox.BeginUpdate;
  try
    for I := Low(LayerNames) to High(LayerNames) do
      Blox.Blox.Layers.Add(LayerNames[I]);
    AddRoom(LayerNames[OfficeLayer], OfficeLayer, 40, 400);
    AddRoom(LayerNames[ShopLayer], ShopLayer, 500, 264);
    router := AddDevice('Router', OfficeLayer, 270, 110);
    switch := AddDevice('Switch', OfficeLayer, 80, 110);
    shopRouter := AddDevice('Shop router', ShopLayer, 567, 110);
    AddCable(switch, router, lpRight, lpLeft);
    AddCable(switch, AddDevice('File server', OfficeLayer, 80, 290), lpBottom, lpTop);
    AddCable(router, AddDevice('Front desk', OfficeLayer, 270, 290), lpBottom, lpTop);
    AddCable(shopRouter, AddDevice('Till', ShopLayer, 567, 290), lpBottom, lpTop, ShopLayer);
  finally
    Blox.EndUpdate;
  end;
  Blox.Blox.Layers[CablesLayer].Locked := True;
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.AddSelected(switch);
end;

{ the check boxes to the layers }
procedure TForm1.LayerCheckChange(Sender: TObject);
begin
  if FShowing then
    Exit;
  SetVisible(Blox.Blox.Layers[OfficeLayer], IsOn(OfficeVisibleCheck));
  SetVisible(Blox.Blox.Layers[ShopLayer], IsOn(ShopVisibleCheck));
  SetVisible(Blox.Blox.Layers[CablesLayer], IsOn(CablesVisibleCheck));
  SetLocked(Blox.Blox.Layers[OfficeLayer], IsOn(OfficeLockedCheck));
  SetLocked(Blox.Blox.Layers[CablesLayer], IsOn(CablesLockedCheck));
end;

procedure TForm1.SetVisible(ALayer: TTMSFNCBloxLayer; AVisible: Boolean);
begin
  if ALayer.Visible = AVisible then
    Exit;
  Blox.LayerActions.SetLayerVisible(ALayer, AVisible);
  if AVisible then
    ShowLastAction(Format(sShown, [ALayer.LayerName]))
  else
    ShowLastAction(Format(sHidden, [ALayer.LayerName]));
end;

procedure TForm1.SetLocked(ALayer: TTMSFNCBloxLayer; ALocked: Boolean);
begin
  if ALayer.Locked = ALocked then
    Exit;
  Blox.LayerActions.SetLayerLocked(ALayer, ALocked);
  if ALocked then
    ShowLastAction(Format(sLocked, [ALayer.LayerName]))
  else
    ShowLastAction(Format(sUnlocked, [ALayer.LayerName]));
end;

{ the text beside a check box switches it too }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := FindComponent(StringReplace(TComponent(Sender).Name, 'Label', 'Check', [])) as TCheckBox;
  SetOn(check, not IsOn(check));
  LayerCheckChange(check);
end;

procedure TForm1.ShapeLayerComboChange(Sender: TObject);
begin
  if FShowing or (Blox.Presenter.SelectedCount = 0) then
    Exit;
  Blox.LayerActions.MoveSelectionToLayer(Blox.Blox.Layers[ShapeLayerCombo.ItemIndex]);
  ShowLastAction(Format(sMoved, [LayerNames[ShapeLayerCombo.ItemIndex]]));
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
begin
  ShowLayers;
end;

procedure TForm1.BloxUndoRedo(Sender: TObject);
begin
  ShowLayers;
  ShowLastAction(sUndoRedo);
end;

{ the layers and the selection to the settings }
procedure TForm1.ShowLayers;
begin
  FShowing := True;
  try
    SetOn(OfficeVisibleCheck, Blox.Blox.Layers[OfficeLayer].Visible);
    SetOn(ShopVisibleCheck, Blox.Blox.Layers[ShopLayer].Visible);
    SetOn(CablesVisibleCheck, Blox.Blox.Layers[CablesLayer].Visible);
    SetOn(OfficeLockedCheck, Blox.Blox.Layers[OfficeLayer].Locked);
    SetOn(CablesLockedCheck, Blox.Blox.Layers[CablesLayer].Locked);
    ShapeLayerCombo.Enabled := Blox.Presenter.SelectedCount > 0;
    if ShapeLayerCombo.Enabled then
      ShapeLayerCombo.ItemIndex := ShapeLayerCombo.Items.IndexOf(Blox.Presenter.Selecteds[0].LayerName);
  finally
    FShowing := False;
  end;
end;

end.
