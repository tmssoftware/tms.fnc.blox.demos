unit UDemo;

{ TMS FNC Blox - Editor in a Panel

  Feature: the whole diagram editor in a form of your own, TTMSFNCBloxEditorPanel. The form loads a diagram in it
  (DiagramData), shows whether it has changes (Modified) and keeps its own Save and Revert: Save keeps the text of the
  diagram in memory, where an application writes it to its own storage. Options and Pages choose the parts and pages;
  a change builds the editor again with the same drawing, so OnBuildWindow sets the events of the diagram each time. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  VCL.TMSFNCEditorPanel, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCommandBar,
  VCL.TMSFNCBloxProperties, VCL.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCEditorPanel, FMX.TMSFNCBloxControl,
  FMX.TMSFNCBloxEditor, FMX.TMSFNCBloxCommandBar, FMX.TMSFNCBloxProperties, FMX.TMSFNCBloxTemplates,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCEditorPanel, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxEditor,
  WEBLib.TMSFNCBloxCommandBar, WEBLib.TMSFNCBloxProperties, WEBLib.TMSFNCBloxTemplates,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DrawingCaption: TDemoLabel;
    StateText: TDemoLabel;
    SaveButton: TDemoButton;
    RevertButton: TDemoButton;
    PartsCaption: TDemoLabel;
    LibraryRow: TDemoBox;
    LibraryCheck: TCheckBox;
    LibraryLabel: TDemoLabel;
    OverviewRow: TDemoBox;
    OverviewCheck: TCheckBox;
    OverviewLabel: TDemoLabel;
    StatusRow: TDemoBox;
    StatusCheck: TCheckBox;
    StatusLabel: TDemoLabel;
    RunRow: TDemoBox;
    RunCheck: TCheckBox;
    RunLabel: TDemoLabel;
    PagesCaption: TDemoLabel;
    TextPageRow: TDemoBox;
    TextPageCheck: TCheckBox;
    TextPageLabel: TDemoLabel;
    LayersPageRow: TDemoBox;
    LayersPageCheck: TCheckBox;
    LayersPageLabel: TDemoLabel;
    Editor: TTMSFNCBloxEditorPanel;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure CheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure RevertButtonClick(Sender: TObject);
    procedure EditorBuildWindow(Sender: TObject; AWindow: TTMSFNCBloxEditorWindow);
  private
    { the diagram as last saved: an application keeps it in a file or a database }
    FSaved: string;
    procedure DiagramModified(Sender: TObject);
    procedure SaveDiagram;
    procedure ShowState;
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
  sUnsaved = 'Changes not saved';
  sSavedState = 'No changes';
  sLoaded = 'The diagram is loaded: change it';
  sSaved = 'Saved: Revert comes back to this';
  sReverted = 'Back to the saved diagram';
  sParts = 'The editor is built again with the same drawing';
  sCode = 'Editor.DiagramData := Saved;' + sLineBreak + 'if Editor.Modified then Saved := Editor.DiagramData;' +
    sLineBreak + 'Editor.ClearModified;';

procedure TForm1.FormCreate(Sender: TObject);
begin
  Editor.Window.NewDiagram(dtFlowchart);
  SaveDiagram;
  ShowCode(sCode);
  ShowLastAction(sLoaded);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Editor.Diagram.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([DrawingCaption, PartsCaption, PagesCaption, LibraryLabel, OverviewLabel, StatusLabel, RunLabel,
    TextPageLabel, LayersPageLabel]);
  ColorTexts([StateText], True);
end;

{ a new editor, also after a change of Options or Pages: its diagram is another control }
procedure TForm1.EditorBuildWindow(Sender: TObject; AWindow: TTMSFNCBloxEditorWindow);
begin
  AWindow.Diagram.OnModified := {$IFDEF WEBLIB}@{$ENDIF}DiagramModified;
end;

procedure TForm1.DiagramModified(Sender: TObject);
begin
  ShowState;
end;

procedure TForm1.SaveDiagram;
begin
  FSaved := Editor.DiagramData;
  Editor.ClearModified;
  ShowState;
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  SaveDiagram;
  ShowLastAction(sSaved);
end;

procedure TForm1.RevertButtonClick(Sender: TObject);
begin
  Editor.DiagramData := FSaved;
  Editor.Diagram.Presenter.ZoomToFit;
  ShowState;
  ShowLastAction(sReverted);
end;

procedure TForm1.ShowState;
begin
  if Editor.Modified then
    SetLabelText(StateText, sUnsaved)
  else
    SetLabelText(StateText, sSavedState);
  SaveButton.Enabled := Editor.Modified;
  RevertButton.Enabled := Editor.Modified;
end;

{ the check boxes to Options and Pages; the parts and pages without a check box stay }
procedure TForm1.CheckChange(Sender: TObject);
var
  options: TTMSFNCBloxEditorOptions;
  pages: TTMSFNCBloxEditorPages;
begin
  options := Editor.Options - [beoLibrary, beoNavigator, beoStatusBar, beoRun, beoData];
  if IsOn(LibraryCheck) then
    Include(options, beoLibrary);
  if IsOn(OverviewCheck) then
    Include(options, beoNavigator);
  if IsOn(StatusCheck) then
    Include(options, beoStatusBar);
  if IsOn(RunCheck) then
    options := options + [beoRun, beoData];
  pages := Editor.Pages - [bepText, bepLayers];
  if IsOn(TextPageCheck) then
    Include(pages, bepText);
  if IsOn(LayersPageCheck) then
    Include(pages, bepLayers);
  Editor.Options := options;
  Editor.Pages := pages;
  Editor.Diagram.Presenter.ZoomToFit;
  ShowState;
  ShowLastAction(sParts);
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  CheckChange(ToggleCheck(Sender));
end;

end.
