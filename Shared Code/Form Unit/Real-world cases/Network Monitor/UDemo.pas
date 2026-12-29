unit UDemo;

{ TMS FNC Blox - Network Monitor

  Layers, own painting and live status in one diagram.
  - Each site is a layer: a button sets Layer.Visible and the devices, lines and frame of the site go with it.
  - TDeviceBlock is a shape of its own: DrawBlock draws the picture of its Kind, so the picture is part of the shape
    (also in the editor and in an export).
  - The live marks are not part of the diagram: OnElementPainted paints them over a device (status) and over a line
    (load). The values are in DataInteger, which is not saved with the diagram.
  - A click on an alarm selects the device and scrolls it into view. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCLooks, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCoreTypes, VCL.TMSFNCBloxCoreGraphics,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxCoreBlock, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLayer,
  VCL.TMSFNCBloxCoreLinkPoint, VCL.TMSFNCBloxCoreTextCell, VCL.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxCoreTypes, FMX.TMSFNCBloxCoreGraphics, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxCoreLayer, FMX.TMSFNCBloxCoreLinkPoint,
  FMX.TMSFNCBloxCoreTextCell, FMX.TMSFNCBloxUIRegistration,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor,
  WEBLib.TMSFNCBloxCoreTypes, WEBLib.TMSFNCBloxCoreGraphics, WEBLib.TMSFNCBloxCoreElement,
  WEBLib.TMSFNCBloxCoreBlock, WEBLib.TMSFNCBloxCoreLine, WEBLib.TMSFNCBloxCoreLayer, WEBLib.TMSFNCBloxCoreLinkPoint,
  WEBLib.TMSFNCBloxCoreTextCell, WEBLib.TMSFNCBloxUIRegistration,
  {$ENDIF}
  UDemoFrame;

type
  TDeviceKind = (dkRouter, dkSwitch, dkServer, dkComputer);

  { the status of a device, kept in its DataInteger }
  TDeviceStatus = (dsOnline, dsSlow, dsDown);

  { a device: its picture above its name. Kind is published, so it is saved with the diagram }
  TDeviceBlock = class(TTMSFNCBloxTextBlock)
  private
    FKind: TDeviceKind;
  protected
    procedure DrawBlock(AInfo: TTMSFNCBloxPaintInfo); override;
  public
    constructor Create; override;
  published
    property Kind: TDeviceKind read FKind write FKind;
  end;

  TForm1 = class(TDemoFrameForm)
    LayersCaption: TDemoLabel;
    OfficeButton: TDemoButton;
    WarehouseButton: TDemoButton;
    ShopButton: TDemoButton;
    LiveCaption: TDemoLabel;
    LiveRow: TDemoBox;
    LiveButton: TDemoButton;
    ChangeButton: TDemoButton;
    LiveNote: TDemoLabel;
    EditCaption: TDemoLabel;
    EditButton: TDemoButton;
    AlarmCard: TDemoCard;
    AlarmCaption: TDemoLabel;
    AlarmNote: TDemoLabel;
    AlarmList: TListBox;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    LiveTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure LayerButtonClick(Sender: TObject);
    procedure LiveButtonClick(Sender: TObject);
    procedure ChangeButtonClick(Sender: TObject);
    procedure LiveTimerTimer(Sender: TObject);
    procedure AlarmListClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure BloxRegisterElements(Sender: TObject);
    procedure BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
  private
    { the ids of the devices in AlarmList: a device can be deleted or replaced by the editor at any time }
    FAlarmIds: TStringList;
    FFilling: Boolean;
    { the live values ran when the editor opened }
    FLive: Boolean;
    procedure BuildNetwork;
    function LayerButton(ASite: Integer): TDemoButton;
    procedure ShowLayer(ASite: Integer; AShow: Boolean);
    procedure MeasureLoad;
    procedure ChangeStatus;
    procedure FillAlarms;
    procedure EditorClosed(AValue: TModalResult);
  protected
    procedure ThemeChanged(Sender: TObject); override;
  public
    destructor Destroy; override;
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
  { the sites, each a layer; the Tag of a layer button is the index }
  Sites: array[0..2] of string = ('Office', 'Warehouse', 'Shop');
  siOffice = 0;
  siWarehouse = 1;
  siShop = 2;
  { the size of a device, also the coordinates it is drawn in }
  DeviceWidth = 110;
  DeviceHeight = 72;
  { the link points of a device }
  lpTop = 0;
  lpBottom = 1;
  lpLeft = 2;
  lpRight = 3;
  { the load of a line in percent, kept in its DataInteger }
  LoadMedium = 50;
  LoadHigh = 80;
  { a status changes at every fourth tick of the timer, and no more devices than this have an alarm }
  StatusTicks = 4;
  MaxAlarms = 4;

resourcestring
  sStart = 'The network is live: watch the dots and the line colours.';
  sShow = 'Show %s';
  sHide = 'Hide %s';
  sShown = 'The layer %s is visible';
  sHidden = 'The layer %s is hidden: its frame, devices and lines with it';
  sPause = 'Pause';
  sResume = 'Resume';
  sPaused = 'The live values are paused.';
  sLive = 'The live values change every second.';
  sAlarm = '%s: %s';
  sSlow = 'slow';
  sDown = 'down';
  sOnline = 'online again';
  sSelected = '%s is selected and in view';
  sEdited = 'The diagram editor wrote its changes back.';

procedure SetButtonText(AButton: TDemoButton; const AText: string);
begin
  {$IFDEF FMX}
  AButton.Text := AText;
  {$ELSE}
  AButton.Caption := AText;
  {$ENDIF}
end;

function StatusText(AStatus: TDeviceStatus): string;
begin
  case AStatus of
    dsSlow: Result := sSlow;
    dsDown: Result := sDown;
  else
    Result := sOnline;
  end;
end;

{ TDeviceBlock }

constructor TDeviceBlock.Create;
begin
  inherited;
  { the path of the picture, the text and the link points are in these coordinates and scale with the block }
  OriginalRect := TMSFNCBloxRect(0, 0, DeviceWidth, DeviceHeight);
  UpdateBlockHandles;
  CreateDefaultLinkPoints;
  DefaultTextCell.SetBounds(0, 44, DeviceWidth, 24);
  Shape := RoundRect;
  Width := DeviceWidth;
  Height := DeviceHeight;
end;

{ the shape itself, then the picture of the device with the pen of the shape, so it follows the theme }
procedure TDeviceBlock.DrawBlock(AInfo: TTMSFNCBloxPaintInfo);
var
  path: TTMSFNCBloxPath;

  { each part ends its figure, or a line would join it to the next one }
  procedure AddBox(ALeft, ATop, ARight, ABottom: Double);
  begin
    path.AddRectangle(TMSFNCBloxRect(ALeft, ATop, ARight, ABottom));
    path.CloseFigure;
  end;

  procedure AddStroke(AX1, AY1, AX2, AY2: Double);
  begin
    path.AddLine(AX1, AY1, AX2, AY2);
    path.CloseFigure(False);
  end;

begin
  inherited;
  path := AInfo.Canvas.CreatePath;
  try
    case Kind of
      dkRouter:
      begin
        AddStroke(43, 26, 39, 10);
        AddStroke(67, 26, 71, 10);
        AddBox(35, 26, 75, 40);
        AddStroke(41, 33, 45, 33);
        AddStroke(49, 33, 53, 33);
      end;
      dkSwitch:
      begin
        AddBox(31, 20, 79, 38);
        AddBox(36, 26, 43, 33);
        AddBox(47, 26, 54, 33);
        AddBox(58, 26, 65, 33);
        AddBox(69, 26, 75, 33);
      end;
      dkServer:
      begin
        AddBox(42, 8, 68, 40);
        AddStroke(47, 15, 63, 15);
        AddStroke(47, 21, 63, 21);
        AddStroke(47, 33, 51, 33);
      end;
      dkComputer:
      begin
        AddBox(37, 10, 73, 33);
        AddStroke(55, 33, 55, 40);
        AddStroke(45, 40, 65, 40);
      end;
    end;
    AInfo.DgrDrawer.TransformPath(path);
    AInfo.Canvas.DrawPath(path);
  finally
    path.Free;
  end;
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  FAlarmIds := TStringList.Create;
  BuildNetwork;
  MeasureLoad;
  ChangeStatus;
  ShowLastAction(sStart);
end;

destructor TForm1.Destroy;
begin
  FAlarmIds.Free;
  inherited;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([LayersCaption, LiveCaption, EditCaption, AlarmCaption]);
  ColorTexts([LiveNote, AlarmNote], True);
  ColorCards([AlarmCard]);
  ColorList(AlarmList);
end;

{ the class of the device, so a diagram that holds one can be loaded, and its place in the shape library }
procedure TForm1.BloxRegisterElements(Sender: TObject);
begin
  RegisterElement(TDeviceBlock, '', 'Device', 'Network');
end;

procedure TForm1.BuildNetwork;

  { the layer of a site and its frame: a locked block behind the devices }
  procedure AddFrame(ASite: Integer; ALeft, ATop, AWidth, AHeight: Double);
  var
    b: TTMSFNCBloxTextBlock;
  begin
    b := TTMSFNCBloxTextBlock.Create;
    b.SetBounds(ALeft, ATop, AWidth, AHeight);
    b.Shape := RoundRect;
    b.Text := Sites[ASite];
    b.VertAlign := vaTop;
    b.FontStyle := [xsBold];
    b.Restrictions := [crNoMove, crNoResize, crNoRotation, crNoEdit, crNoDelete, crNoSelect, crNoLink];
    b.LayerObj := Blox.Blox.Layers.Add(Sites[ASite]);
    Blox.Blox.Add(b);
  end;

  function AddDevice(ASite: Integer; AKind: TDeviceKind; const AName: string; ALeft, ATop: Double): TDeviceBlock;
  begin
    Result := TDeviceBlock.Create;
    Result.Kind := AKind;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Text := AName;
    Result.Id := StringReplace(AName, ' ', '', [rfReplaceAll]);
    Result.LayerObj := Blox.Blox.Layers.FindByName(Sites[ASite]);
    Blox.Blox.Add(Result);
  end;

  { a line belongs to the site of its target }
  procedure Connect(ASource, ATarget: TDeviceBlock; ASourcePoint, ATargetPoint: Integer);
  var
    l: TTMSFNCBloxSideLine;
  begin
    l := TTMSFNCBloxSideLine.Create;
    l.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
    l.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
    l.LayerObj := ATarget.LayerObj;
    Blox.Blox.Add(l);
  end;

var
  router, switch, remote: TDeviceBlock;
begin
  Blox.BeginUpdate;
  try
    Blox.Blox.Clear;
    AddFrame(siOffice, 20, 20, 400, 330);
    AddFrame(siWarehouse, 480, 20, 150, 330);
    AddFrame(siShop, 20, 390, 610, 130);

    router := AddDevice(siOffice, dkRouter, 'Router', 165, 55);
    switch := AddDevice(siOffice, dkSwitch, 'Switch', 165, 160);
    Connect(router, switch, lpBottom, lpTop);
    Connect(switch, AddDevice(siOffice, dkServer, 'File server', 40, 260), lpLeft, lpTop);
    Connect(switch, AddDevice(siOffice, dkComputer, 'Front desk', 165, 260), lpBottom, lpTop);
    Connect(switch, AddDevice(siOffice, dkServer, 'Mail server', 290, 260), lpRight, lpTop);

    remote := AddDevice(siWarehouse, dkRouter, 'Gateway', 500, 55);
    Connect(router, remote, lpRight, lpLeft);
    switch := AddDevice(siWarehouse, dkSwitch, 'Dock switch', 500, 160);
    Connect(remote, switch, lpBottom, lpTop);
    Connect(switch, AddDevice(siWarehouse, dkComputer, 'Scanner PC', 500, 260), lpBottom, lpTop);

    remote := AddDevice(siShop, dkRouter, 'Shop router', 40, 427);
    Connect(router, remote, lpLeft, lpLeft);
    switch := AddDevice(siShop, dkSwitch, 'Shop switch', 270, 427);
    Connect(remote, switch, lpRight, lpLeft);
    Connect(switch, AddDevice(siShop, dkComputer, 'Till', 500, 427), lpRight, lpLeft);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
end;

function TForm1.LayerButton(ASite: Integer): TDemoButton;
begin
  case ASite of
    siOffice: Result := OfficeButton;
    siWarehouse: Result := WarehouseButton;
  else
    Result := ShopButton;
  end;
end;

{ everything on the layer shows or hides with it; the user may have deleted the layer in the editor }
procedure TForm1.ShowLayer(ASite: Integer; AShow: Boolean);
var
  layer: TTMSFNCBloxLayer;
begin
  layer := Blox.Blox.Layers.FindByName(Sites[ASite]);
  LayerButton(ASite).Enabled := Assigned(layer);
  if not Assigned(layer) then
    Exit;
  layer.Visible := AShow;
  if AShow then
    SetButtonText(LayerButton(ASite), Format(sHide, [Sites[ASite]]))
  else
    SetButtonText(LayerButton(ASite), Format(sShow, [Sites[ASite]]));
end;

procedure TForm1.LayerButtonClick(Sender: TObject);
var
  site: Integer;
  layer: TTMSFNCBloxLayer;
  show: Boolean;
begin
  site := TDemoButton(Sender).Tag;
  layer := Blox.Blox.Layers.FindByName(Sites[site]);
  show := Assigned(layer) and not layer.Visible;
  ShowLayer(site, show);
  if show then
    ShowLastAction(Format(sShown, [Sites[site]]))
  else
    ShowLastAction(Format(sHidden, [Sites[site]]));
end;

procedure TForm1.LiveButtonClick(Sender: TObject);
begin
  LiveTimer.Enabled := not LiveTimer.Enabled;
  if LiveTimer.Enabled then
  begin
    SetButtonText(LiveButton, sPause);
    ShowLastAction(sLive);
  end
  else
  begin
    SetButtonText(LiveButton, sResume);
    ShowLastAction(sPaused);
  end;
end;

procedure TForm1.ChangeButtonClick(Sender: TObject);
begin
  MeasureLoad;
  ChangeStatus;
end;

procedure TForm1.LiveTimerTimer(Sender: TObject);
begin
  LiveTimer.Tag := LiveTimer.Tag + 1;
  MeasureLoad;
  if LiveTimer.Tag mod StatusTicks = 0 then
    ChangeStatus;
end;

{ in an application the values come from the network; the demo makes them up }
procedure TForm1.MeasureLoad;
var
  I: Integer;
begin
  for I := 0 to Blox.Blox.LinkCount - 1 do
    Blox.Blox.Links[I].DataInteger := Random(100);
  Blox.Presenter.Redraw;
end;

{ one device that is online gets an alarm; with enough alarms the first one on the list is solved instead }
procedure TForm1.ChangeStatus;
var
  I: Integer;
  online: TList;
  device: TTMSFNCBloxElement;
  status: TDeviceStatus;
begin
  FillAlarms;
  online := TList.Create;
  try
    for I := 0 to Blox.Blox.BlockCount - 1 do
      if (Blox.Blox.Blocks[I] is TDeviceBlock) and (Blox.Blox.Blocks[I].DataInteger = Ord(dsOnline)) then
        online.Add(Blox.Blox.Blocks[I]);

    device := nil;
    status := dsOnline;
    if FAlarmIds.Count >= MaxAlarms then
      device := Blox.Blox.FindElement(FAlarmIds[0])
    else if online.Count > 0 then
    begin
      device := TTMSFNCBloxElement(online[Random(online.Count)]);
      status := TDeviceStatus(1 + Random(Ord(High(TDeviceStatus))));
    end;
  finally
    online.Free;
  end;
  if not Assigned(device) then
    Exit;
  device.DataInteger := Ord(status);
  FillAlarms;
  Blox.Presenter.Redraw;
  ShowLastAction(Format(sAlarm, [device.Text, StatusText(status)]));
end;

procedure TForm1.FillAlarms;
var
  I: Integer;
  b: TTMSFNCBloxBlock;
begin
  FFilling := True;
  AlarmList.Items.BeginUpdate;
  try
    AlarmList.Items.Clear;
    FAlarmIds.Clear;
    for I := 0 to Blox.Blox.BlockCount - 1 do
    begin
      b := Blox.Blox.Blocks[I];
      if (b is TDeviceBlock) and (b.DataInteger <> Ord(dsOnline)) then
      begin
        AlarmList.Items.Add(Format(sAlarm, [b.Text, StatusText(TDeviceStatus(b.DataInteger))]));
        FAlarmIds.Add(b.Id);
      end;
    end;
  finally
    AlarmList.Items.EndUpdate;
    FFilling := False;
  end;
  ColorList(AlarmList);
end;

{ the device of the alarm: its layer visible, selected, and scrolled into view }
procedure TForm1.AlarmListClick(Sender: TObject);
var
  device: TTMSFNCBloxElement;
  I: Integer;
begin
  if FFilling or (AlarmList.ItemIndex < 0) then
    Exit;
  device := Blox.Blox.FindElement(FAlarmIds[AlarmList.ItemIndex]);
  if not Assigned(device) then
    Exit;
  for I := Low(Sites) to High(Sites) do
    if device.LayerName = Sites[I] then
      ShowLayer(I, True);
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(device);
  Blox.Arrange.ScrollIntoView(device);
  Blox.Presenter.Redraw;
  ShowLastAction(Format(sSelected, [device.Text]));
end;

{ the live marks, painted over the element: a dot in the corner of a device, the load colour along a line. Info.Canvas
  draws in the coordinates of the diagram; DgrDrawer.TransformPath brings a path from those of the device to them }
procedure TForm1.BloxElementPainted(Sender: TObject; Element: TTMSFNCBloxElement; Info: TTMSFNCBloxPaintInfo);
var
  t: TTMSFNCResolvedTheme;
  token: TTMSFNCThemeToken;
  path: TTMSFNCBloxPath;
begin
  t := ThemeOf(Blox);
  if not Assigned(t) then
    Exit;
  token := ttSuccess;
  if Element is TDeviceBlock then
  begin
    case TDeviceStatus(Element.DataInteger) of
      dsSlow: token := ttWarning;
      dsDown: token := ttError;
    end;
    path := Info.Canvas.CreatePath;
    try
      path.AddEllipse(DeviceWidth - 18, 8, 10, 10);
      Info.DgrDrawer.TransformPath(path);
      Info.Canvas.Brush.BrushMode := bmSolid;
      Info.Canvas.Brush.Color := t[token];
      Info.Canvas.Pen.Style := pnNone;
      Info.Canvas.Path(path);
    finally
      path.Free;
    end;
  end
  else if Element is TTMSFNCBloxLine then
  begin
    if Element.DataInteger >= LoadHigh then
      token := ttError
    else if Element.DataInteger >= LoadMedium then
      token := ttWarning;
    path := Info.Canvas.CreatePath;
    try
      path.AddLines(TTMSFNCBloxLine(Element).Points);
      Info.Canvas.Pen.Style := pnSolid;
      Info.Canvas.Pen.Width := 3;
      Info.Canvas.Pen.Color := t[token];
      Info.Canvas.DrawPath(path);
    finally
      path.Free;
    end;
  end;
end;

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  FLive := LiveTimer.Enabled;
  LiveTimer.Enabled := False;
  {$IFDEF WEBLIB}
  BloxEditor.Execute(@EditorClosed);
  {$ELSE}
  EditorClosed(BloxEditor.Execute);
  {$ENDIF}
end;

{ OK in the editor writes a new diagram back: the live values start again and the layer buttons read its layers }
procedure TForm1.EditorClosed(AValue: TModalResult);
var
  I: Integer;
  layer: TTMSFNCBloxLayer;
begin
  LiveTimer.Enabled := FLive;
  if AValue <> mrOk then
    Exit;
  for I := Low(Sites) to High(Sites) do
  begin
    layer := Blox.Blox.Layers.FindByName(Sites[I]);
    ShowLayer(I, Assigned(layer) and layer.Visible);
  end;
  FillAlarms;
  ShowLastAction(sEdited);
end;

end.
