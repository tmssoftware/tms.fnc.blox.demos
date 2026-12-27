unit UDemo;

{ TMS FNC Blox - Change Events

  The events OnElementInsertReason and OnElementRemoveReason tell which shape or line comes or goes, and why: new or
  deleted, a paste or a cut, an undo or a redo, or another diagram that is loaded. An application that keeps data
  with its shapes uses the reason to know when a shape is really gone. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreElement,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreElement,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreElement,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    HistoryRow: TDemoBox;
    UndoButton: TDemoButton;
    RedoButton: TDemoButton;
    ClipboardRow: TDemoBox;
    CopyButton: TDemoButton;
    PasteButton: TDemoButton;
    DeleteButton: TDemoButton;
    LoadButton: TDemoButton;
    KeepRow: TDemoBox;
    KeepCheck: TCheckBox;
    KeepLabel: TDemoLabel;
    LogCard: TDemoCard;
    LogCaption: TDemoLabel;
    LogList: TListBox;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
    procedure RedoButtonClick(Sender: TObject);
    procedure CopyButtonClick(Sender: TObject);
    procedure PasteButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure KeepLabelClick(Sender: TObject);
    procedure KeepStart(Sender: TObject);
    procedure BloxElementInsertReason(Sender: TObject; Element: TTMSFNCBloxElement;
      Reason: TTMSFNCBloxElementInsertReason);
    procedure BloxElementRemoveReason(Sender: TObject; Element: TTMSFNCBloxElement;
      Reason: TTMSFNCBloxElementRemoveReason);
  private
    FSample: string;
    FStartId: string;
    { the event and reason of the last line of the list, and how many elements it stands for }
    FLastEvent: string;
    FLastCount: Integer;
    procedure AddLog(const AEvent, AReason: string; AElement: TTMSFNCBloxElement);
    procedure ShowDiagram;
  protected
    procedure DoShow; override;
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
  {$IFDEF VCL}
  VCL.TMSFNCBloxTemplates;
  {$ENDIF}
  {$IFDEF FMX}
  FMX.TMSFNCBloxTemplates;
  {$ENDIF}
  {$IFDEF WEBLIB}
  WEBLib.TMSFNCBloxTemplates;
  {$ENDIF}

const
  InsertReasons: array[TTMSFNCBloxElementInsertReason] of string = ('new', 'load', 'undo', 'redo', 'paste');
  RemoveReasons: array[TTMSFNCBloxElementRemoveReason] of string = ('delete', 'cut', 'ungroup', 'load', 'undo', 'redo');
  { the blocks of the sample: the start and the shape that is selected first }
  StartBlock = 0;
  FirstSelected = 1;

resourcestring
  sInserted = 'Inserted';
  sRemoved = 'Removed';
  sLine = 'line';
  sElements = '%d elements';
  sCopied = '%d copied';
  sNothingToUndo = 'Nothing to undo';
  sNothingToRedo = 'Nothing to redo';
  sNothingToPaste = 'Copy a shape first';
  sSelectFirst = 'Select a shape first';
  sRefused = 'The start cannot be deleted';

procedure TForm1.FormCreate(Sender: TObject);
begin
  TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, dtFlowchart);
  Blox.Presenter.ClearUndoStack;
  FStartId := Blox.Blox.Blocks[StartBlock].Id;
  FSample := Blox.DiagramData;
end;

procedure TForm1.DoShow;
begin
  inherited;
  ShowDiagram;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  if Visible then
    Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([KeepLabel, LogCaption]);
  ColorCards([LogCard]);
  ColorList(LogList);
end;

{ the whole diagram, with a shape selected to copy or delete }
procedure TForm1.ShowDiagram;
begin
  Blox.Presenter.ZoomToFit;
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(Blox.Blox.Blocks[FirstSelected]);
end;

procedure TForm1.BloxElementInsertReason(Sender: TObject; Element: TTMSFNCBloxElement;
  Reason: TTMSFNCBloxElementInsertReason);
begin
  AddLog(sInserted, InsertReasons[Reason], Element);
end;

procedure TForm1.BloxElementRemoveReason(Sender: TObject; Element: TTMSFNCBloxElement;
  Reason: TTMSFNCBloxElementRemoveReason);
begin
  AddLog(sRemoved, RemoveReasons[Reason], Element);
end;

{ the newest line on top; elements that come or go for the same reason share a line }
procedure TForm1.AddLog(const AEvent, AReason: string; AElement: TTMSFNCBloxElement);
var
  event, what: string;
begin
  event := Format('%s (%s)', [AEvent, AReason]);
  if event = FLastEvent then
  begin
    Inc(FLastCount);
    what := Format(sElements, [FLastCount]);
    LogList.Items.Delete(0);
  end
  else
  begin
    FLastCount := 1;
    what := AElement.Text;
    if what = '' then
      what := sLine;
  end;
  FLastEvent := event;
  LogList.Items.Insert(0, event + ': ' + what);
  ColorList(LogList);
  ShowLastAction(LogList.Items[0]);
end;

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  if Blox.Presenter.CanUndo then
    Blox.Presenter.Undo
  else
    ShowLastAction(sNothingToUndo);
end;

procedure TForm1.RedoButtonClick(Sender: TObject);
begin
  if Blox.Presenter.CanRedo then
    Blox.Presenter.Redo
  else
    ShowLastAction(sNothingToRedo);
end;

procedure TForm1.CopyButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount = 0 then
  begin
    ShowLastAction(sSelectFirst);
    Exit;
  end;
  Blox.Presenter.CopyElementsToClipboard;
  ShowLastAction(Format(sCopied, [Blox.Presenter.SelectedCount]));
end;

procedure TForm1.PasteButtonClick(Sender: TObject);
begin
  if Blox.Presenter.CanPaste then
    Blox.Presenter.PasteElementsFromClipboard
  else
    ShowLastAction(sNothingToPaste);
end;

procedure TForm1.DeleteButtonClick(Sender: TObject);
begin
  if Blox.Presenter.SelectedCount = 0 then
  begin
    ShowLastAction(sSelectFirst);
    Exit;
  end;
  Blox.Presenter.DeleteSelecteds;
  { what is still selected refused }
  if Blox.Presenter.SelectedCount > 0 then
    ShowLastAction(sRefused);
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
begin
  Blox.DiagramData := FSample;
  KeepStart(nil);
  ShowDiagram;
end;

{ a restriction of the shape refuses the delete; a load, an undo and a redo can bring back a shape without it }
procedure TForm1.KeepStart(Sender: TObject);
var
  start: TTMSFNCBloxElement;
begin
  start := Blox.Blox.FindElement(FStartId);
  if not Assigned(start) then
    Exit;
  if KeepCheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} then
    start.Restrictions := [crNoDelete]
  else
    start.Restrictions := [];
end;

procedure TForm1.KeepLabelClick(Sender: TObject);
begin
  KeepCheck.{$IFDEF FMX}IsChecked := not KeepCheck.IsChecked{$ELSE}Checked := not KeepCheck.Checked{$ENDIF};
  KeepStart(Sender);
end;

end.
