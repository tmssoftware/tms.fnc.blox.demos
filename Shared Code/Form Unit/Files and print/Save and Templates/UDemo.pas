unit UDemo;

{ TMS FNC Blox - Save and Templates

  Feature: a diagram to start from, and a diagram as a file. TTMSFNCBloxDiagramTemplates.Build fills a diagram with one
  of the templates (the small pictures are six Blox controls with a template each); SaveToFile and LoadFromFile write
  and read a diagram with its shapes, lines and layers. On WEB SaveToFile downloads the file, and LoadFromStream reads
  the file the user picks. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.UITypes, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme,
  FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.Dialogs,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxTemplates,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SaveButton: TDemoButton;
    LoadButton: TDemoButton;
    FileCaption: TDemoLabel;
    FileText: TDemoLabel;
    AskRow: TDemoBox;
    AskCheck: TCheckBox;
    AskLabel: TDemoLabel;
    TemplateCard: TDemoCard;
    TemplateCaption: TDemoLabel;
    TemplateRow1: TDemoBox;
    EmptyCell: TDemoBox;
    EmptyLabel: TDemoLabel;
    EmptyThumb: TTMSFNCBloxControl;
    FlowchartCell: TDemoBox;
    FlowchartLabel: TDemoLabel;
    FlowchartThumb: TTMSFNCBloxControl;
    TemplateRow2: TDemoBox;
    ProcessMapCell: TDemoBox;
    ProcessMapLabel: TDemoLabel;
    ProcessMapThumb: TTMSFNCBloxControl;
    OrgChartCell: TDemoBox;
    OrgChartLabel: TDemoLabel;
    OrgChartThumb: TTMSFNCBloxControl;
    TemplateRow3: TDemoBox;
    UMLClassesCell: TDemoBox;
    UMLClassesLabel: TDemoLabel;
    UMLClassesThumb: TTMSFNCBloxControl;
    NetworkCell: TDemoBox;
    NetworkLabel: TDemoLabel;
    NetworkThumb: TTMSFNCBloxControl;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure TemplateClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure AskLabelClick(Sender: TObject);
    procedure BloxModified(Sender: TObject);
    procedure BloxUndoRedo(Sender: TObject);
  private
    { the Tag of the small picture the diagram comes from; NoTemplate after a load }
    FTemplate: Integer;
    FFileName: string;
    FChanged: Boolean;
    { the undo history when the diagram was new, loaded or saved }
    FUndoMark: Integer;
    {$IFDEF WEBLIB}
    FOpenDialog: TOpenDialog;
    procedure FileRead(Sender: TObject; AFileIndex: Integer; AStream: TStream);
    {$ENDIF}
    procedure NewFrom(ATemplate: TTMSFNCBloxDiagramTemplate);
    procedure DiagramLoaded(const AFileName: string);
    function MayReplace: Boolean;
    procedure SetUnchanged;
    procedure ShowFile;
    procedure MarkTemplate;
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

const
  TemplateNames: array[TTMSFNCBloxDiagramTemplate] of string = ('dtEmpty', 'dtFlowchart', 'dtProcessMap', 'dtOrgChart',
    'dtUMLClasses', 'dtNetwork');
  NoTemplate = -1;
  FileExtension = '.blox';
  FileFilter = 'Blox diagram (*.blox)|*.blox';
  { the file name the save dialog starts with }
  FirstFileName = 'orders.blox';
  ThumbMargin = 8;

resourcestring
  sCode = 'TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, %s);' + sLineBreak +
    'Blox.SaveToFile(''orders.blox'');' + sLineBreak + 'Blox.LoadFromFile(''orders.blox'');';
  sNotSaved = 'Not saved yet';
  sChanged = '%s, changed';
  sContents = '%d shapes, %d lines, %d KB';
  sReplace = 'The diagram has changes that are not saved. Replace it?';
  sNewFrom = 'New from %s';
  sSaved = 'Saved %s';
  sLoaded = 'Loaded %s';

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  thumb: TTMSFNCBloxControl;
begin
  {$IFDEF WEBLIB}
  FOpenDialog := TOpenDialog.Create(Self);
  FOpenDialog.Accept := FileExtension;
  FOpenDialog.OnGetFileAsStream := FileRead;
  {$ENDIF}
  { the Tag of a small picture is its template }
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TTMSFNCBloxControl) and (Components[I] <> Blox) then
    begin
      thumb := TTMSFNCBloxControl(Components[I]);
      TTMSFNCBloxDiagramTemplates.Build(thumb.Blox, TTMSFNCBloxDiagramTemplate(thumb.Tag));
    end;
  NewFrom(dtFlowchart);
end;

{ the browser has given the small pictures their size by now }
procedure TForm1.DoShow;
begin
  inherited;
  FormResize(nil);
end;

procedure TForm1.FormResize(Sender: TObject);
var
  I: Integer;
begin
  { a small picture is never edited: its shapes may move to fill it }
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TTMSFNCBloxControl) and (Components[I] <> Blox) then
      TTMSFNCBloxControl(Components[I]).Presenter.ZoomMoveToFit(ThumbMargin);
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([FileCaption, AskLabel, TemplateCaption, EmptyLabel, FlowchartLabel, ProcessMapLabel, OrgChartLabel,
    UMLClassesLabel, NetworkLabel]);
  ColorTexts([FileText], True);
  ColorCards([TemplateCard]);
  MarkTemplate;
end;

{ the frame of the small picture the diagram comes from takes the accent colour of the theme }
procedure TForm1.MarkTemplate;
var
  I: Integer;
  thumb: TTMSFNCBloxControl;
  t: TTMSFNCResolvedTheme;
begin
  t := ThemeOf(Self);
  if not Assigned(t) then
    Exit;
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TTMSFNCBloxControl) and (Components[I] <> Blox) then
    begin
      thumb := TTMSFNCBloxControl(Components[I]);
      if thumb.Tag = FTemplate then
        thumb.Stroke.Color := t[ttAccent]
      else
        thumb.Stroke.Color := t[ttBorder];
    end;
end;

{ ---- templates ---- }

procedure TForm1.TemplateClick(Sender: TObject);
begin
  if MayReplace then
    NewFrom(TTMSFNCBloxDiagramTemplate(TComponent(Sender).Tag));
end;

procedure TForm1.NewFrom(ATemplate: TTMSFNCBloxDiagramTemplate);
begin
  TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, ATemplate);
  Blox.Presenter.ClearUndoStack;
  Blox.Presenter.ZoomToFit;
  FTemplate := Ord(ATemplate);
  FFileName := '';
  SetUnchanged;
  MarkTemplate;
  ShowFile;
  ShowCode(Format(sCode, [TemplateNames[ATemplate]]));
  ShowLastAction(Format(sNewFrom, [TTMSFNCBloxDiagramTemplates.Caption(ATemplate)]));
end;

{ a diagram with changes is only replaced when the user says so }
function TForm1.MayReplace: Boolean;
begin
  Result := not FChanged or not IsOn(AskCheck) or
    (TTMSFNCUtils.Message(sReplace, TMsgDlgType.mtConfirmation, [TMsgDlgBtn.mbOK, TMsgDlgBtn.mbCancel], 0) = mrOk);
end;

procedure TForm1.AskLabelClick(Sender: TObject);
begin
  SetOn(AskCheck, not IsOn(AskCheck));
end;

{ ---- the file ---- }

procedure TForm1.SaveButtonClick(Sender: TObject);
var
  name: string;
begin
  name := FFileName;
  if name = '' then
    name := FirstFileName;
  if not TTMSFNCUtils.SaveFile(name, FileFilter) then
    Exit;
  Blox.SaveToFile(name);
  FFileName := name;
  SetUnchanged;
  ShowFile;
  ShowLastAction(Format(sSaved, [ExtractFileName(name)]));
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  name: string;
{$ENDIF}
begin
  if not MayReplace then
    Exit;
  {$IFDEF WEBLIB}
  FOpenDialog.Execute;
  {$ELSE}
  if TTMSFNCUtils.SelectFile(name, ExtractFilePath(FFileName), FileFilter) then
  begin
    Blox.LoadFromFile(name);
    DiagramLoaded(name);
  end;
  {$ENDIF}
end;

{$IFDEF WEBLIB}
procedure TForm1.FileRead(Sender: TObject; AFileIndex: Integer; AStream: TStream);
begin
  Blox.LoadFromStream(AStream);
  DiagramLoaded(FOpenDialog.FileName);
end;
{$ENDIF}

procedure TForm1.DiagramLoaded(const AFileName: string);
begin
  Blox.Presenter.ZoomToFit;
  FTemplate := NoTemplate;
  FFileName := AFileName;
  SetUnchanged;
  MarkTemplate;
  ShowFile;
  ShowLastAction(Format(sLoaded, [ExtractFileName(AFileName)]));
end;

procedure TForm1.SetUnchanged;
begin
  FChanged := False;
  FUndoMark := Blox.Presenter.UndoStack.Mark;
end;

procedure TForm1.BloxModified(Sender: TObject);
begin
  FChanged := True;
  ShowFile;
end;

{ Ctrl+Z comes here also when there is nothing to undo: then the mark of the history stays the same }
procedure TForm1.BloxUndoRedo(Sender: TObject);
begin
  if Blox.Presenter.UndoStack.Mark <> FUndoMark then
    BloxModified(Sender);
end;

procedure TForm1.ShowFile;
var
  name: string;
  shapes, kilobytes: Integer;
begin
  name := sNotSaved;
  if FFileName <> '' then
    name := ExtractFileName(FFileName);
  if FChanged then
    name := Format(sChanged, [name]);
  shapes := Blox.Blox.BlockCount;
  { DiagramData is the diagram as SaveToFile writes it }
  kilobytes := (Length(Blox.DiagramData) + 1023) div 1024;
  SetLabelText(FileText, name + sLineBreak +
    Format(sContents, [shapes, Blox.Blox.ElementCount - shapes, kilobytes]));
end;

end.
