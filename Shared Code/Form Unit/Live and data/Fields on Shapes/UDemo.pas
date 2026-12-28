unit UDemo;

{ TMS FNC Blox - Fields on Shapes

  Feature: named fields on a shape (FieldValue) and a text template that says how they show (TextTemplate). The text
  follows the fields, and a text the user types in the same form goes back into the fields. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl, VCL.TMSFNCBloxCoreBlock,
  VCL.TMSFNCBloxCoreElement, VCL.TMSFNCBloxShapesFlowChart,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreBlock, FMX.TMSFNCBloxCoreElement,
  FMX.TMSFNCBloxShapesFlowChart,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCBloxControl, WEBLib.TMSFNCBloxCoreBlock,
  WEBLib.TMSFNCBloxCoreElement, WEBLib.TMSFNCBloxShapesFlowChart, WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    NameCaption: TDemoLabel;
    NameEdit: TEdit;
    RoleCaption: TDemoLabel;
    RoleEdit: TEdit;
    PhoneCaption: TDemoLabel;
    PhoneEdit: TEdit;
    ApplyButton: TDemoButton;
    TemplateCaption: TDemoLabel;
    TemplateCombo: TDemoComboBox;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ApplyButtonClick(Sender: TObject);
    procedure TemplateComboChange(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
  private
    FPeople: array of TTMSFNCBloxBlock;
    procedure BuildTeam;
    function Template: string;
    function SelectedPerson: TTMSFNCBloxElement;
    procedure ShowPerson;
    procedure ShowTemplate;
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
  NameField = 'Name';
  RoleField = 'Role';
  PhoneField = 'Phone';
  { the templates of the combo box, in the order of its items }
  Templates: array[0..2] of string = ('<Name>', '<Name>'#13#10'<Role>', '<Name>'#13#10'<Role>'#13#10'<Phone>');

resourcestring
  sStart = 'Select a person and change a field, or double-click a shape';
  sChanged = 'Fields of %s set';
  sCode = 'Shape.TextTemplate := ''%s'';' + sLineBreak + 'Shape.FieldValue[''Name''] := ''%s'';' + sLineBreak +
    'Shape.FieldValue[''Role''] := ''%s'';' + sLineBreak + 'Shape.FieldValue[''Phone''] := ''%s'';';

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildTeam;
  Blox.Presenter.AddSelected(FPeople[0]);
  ShowPerson;
  ShowLastAction(sStart);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Blox.Presenter.ZoomToFit;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([NameCaption, RoleCaption, PhoneCaption, TemplateCaption]);
end;

{ a manager and her two people; a real application takes the values from its own data }
procedure TForm1.BuildTeam;
var
  mara, joris, ana: TTMSFNCBloxBlock;

  function AddPerson(ALeft, ATop: Double; const AName, ARole, APhone: string): TTMSFNCBloxBlock;
  begin
    Result := Blox.AddBlock('', ALeft, ATop, 180, 76);
    Result.FieldValue[NameField] := AName;
    Result.FieldValue[RoleField] := ARole;
    Result.FieldValue[PhoneField] := APhone;
    Result.TextTemplate := Template;
  end;

begin
  Blox.BeginUpdate;
  try
    mara := AddPerson(220, 40, 'Mara Holt', 'Manager', '201');
    joris := AddPerson(80, 200, 'Joris Vink', 'Designer', '214');
    ana := AddPerson(360, 200, 'Ana Reyes', 'Sales', '230');
    Blox.Connect(mara, joris);
    Blox.Connect(mara, ana);
  finally
    Blox.EndUpdate;
  end;
  Blox.Presenter.ClearUndoStack;
  SetLength(FPeople, 3);
  FPeople[0] := mara;
  FPeople[1] := joris;
  FPeople[2] := ana;
end;

function TForm1.Template: string;
begin
  Result := Templates[TemplateCombo.ItemIndex];
end;

function TForm1.SelectedPerson: TTMSFNCBloxElement;
begin
  Result := nil;
  if (Blox.Presenter.SelectedCount = 1) and Blox.Presenter.Selecteds[0].HasField(NameField) then
    Result := Blox.Presenter.Selecteds[0];
end;

procedure TForm1.ShowPerson;
var
  e: TTMSFNCBloxElement;
begin
  e := SelectedPerson;
  ApplyButton.Enabled := Assigned(e);
  if not Assigned(e) then
    Exit;
  NameEdit.Text := e.FieldValue[NameField];
  RoleEdit.Text := e.FieldValue[RoleField];
  PhoneEdit.Text := e.FieldValue[PhoneField];
  ShowTemplate;
end;

procedure TForm1.ShowTemplate;
begin
  ShowCode(Format(sCode, [StringReplace(Template, sLineBreak, ''' + sLineBreak + ''', [rfReplaceAll]),
    NameEdit.Text, RoleEdit.Text, PhoneEdit.Text]));
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
begin
  ShowPerson;
end;

procedure TForm1.ApplyButtonClick(Sender: TObject);
var
  e: TTMSFNCBloxElement;
begin
  e := SelectedPerson;
  if not Assigned(e) then
    Exit;
  e.FieldValue[NameField] := NameEdit.Text;
  e.FieldValue[RoleField] := RoleEdit.Text;
  e.FieldValue[PhoneField] := PhoneEdit.Text;
  ShowTemplate;
  ShowLastAction(Format(sChanged, [NameEdit.Text]));
end;

procedure TForm1.TemplateComboChange(Sender: TObject);
var
  I: Integer;
begin
  if (TemplateCombo.ItemIndex < 0) or (Length(FPeople) = 0) then
    Exit;
  for I := 0 to High(FPeople) do
    FPeople[I].TextTemplate := Template;
  ShowTemplate;
end;

end.
