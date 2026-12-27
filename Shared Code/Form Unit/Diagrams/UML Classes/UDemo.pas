unit UDemo;

{ TMS FNC Blox - UML Classes

  A TTMSFNCBloxUMLClassBlock holds its members in the collections Attributes and Operations and sizes itself to them.
  MemberText reads a member from one line of UML text: the visibility (+ public, # protected, - private), the name
  and the type. An association and a composition join the classes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, VCL.TMSFNCTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxCoreLineArrow, VCL.TMSFNCBloxShapesUML,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Edit, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxCoreLine,
  FMX.TMSFNCBloxCoreLineArrow, FMX.TMSFNCBloxShapesUML,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ClassCaption: TDemoLabel;
    NameLabel: TDemoLabel;
    NameEdit: TEdit;
    AttributesRow: TDemoBox;
    AttributesCheck: TCheckBox;
    AttributesLabel: TDemoLabel;
    OperationsRow: TDemoBox;
    OperationsCheck: TCheckBox;
    OperationsLabel: TDemoLabel;
    AddLabel: TDemoLabel;
    AttributeEdit: TEdit;
    AddButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    procedure FormCreate(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
    procedure NameEditChange(Sender: TObject);
    procedure SectionChange(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    { the settings are being filled: their events change nothing }
    FShowing: Boolean;
    function AddClass(const AName: string; ACenter, ATop: Double; const AAttributes: array of string;
      const AOperation: string): TTMSFNCBloxUMLClassBlock;
    procedure AddLine(ALine: TTMSFNCBloxUMLBaseAssociation; ASource, ATarget: TTMSFNCBloxUMLClassBlock;
      ASourcePoint, ATargetPoint: Integer; const ASourceCount, ATargetCount: string);
    procedure BuildDiagram;
    function SelectedClass: TTMSFNCBloxUMLClassBlock;
  protected
    procedure ThemeChanged(Sender: TObject); override;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}

const
  { the link points in the middle of the four sides of a class }
  lpTop = 1;
  lpBottom = 4;
  lpLeft = 7;
  lpRight = 10;

  ClassFontSize = 14;

resourcestring
  sSelectClass = 'Select a class';
  sSelected = '%s selected';
  sRenamed = 'The class is now %s';
  sAdded = 'Added to %s: %s';
  sNoAttribute = 'Type an attribute first';
  sAttributes = 'Attributes of %s: %s';
  sOperations = 'Operations of %s: %s';
  sShown = 'shown';
  sHidden = 'hidden';
  sUndoName = 'class';

function IsOn(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetOn(ACheck: TCheckBox; AOn: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AOn;
end;

procedure SetLabelText(ALabel: TDemoLabel; const AText: string);
begin
  ALabel.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := AText;
end;

function ShownText(AShown: Boolean): string;
begin
  if AShown then
    Result := sShown
  else
    Result := sHidden;
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  BuildDiagram;
end;

procedure TForm1.BuildDiagram;
var
  customer, order, line: TTMSFNCBloxUMLClassBlock;
  places: TTMSFNCBloxUMLAssociation;
begin
  customer := AddClass('TCustomer', 170, 80, ['+ Name: string', '- FLevel: Integer'], '+ PlaceOrder(ANo: Integer)');
  customer.Stereotype := 'entity';
  order := AddClass('TOrder', 620, 80, ['+ Number: Integer', '+ Date: TDate'], '+ Total(): Currency');
  line := AddClass('TOrderLine', 620, 290, ['+ Product: string', '+ Count: Integer'], '+ Amount(): Currency');

  places := TTMSFNCBloxUMLAssociation.Create;
  places.TargetArrow.Shape := asSolidArrow;
  places.Text := 'places';
  AddLine(places, customer, order, lpRight, lpLeft, '1', '0..n');
  AddLine(TTMSFNCBloxUMLComposition.Create, order, line, lpBottom, lpTop, '', '1..n');

  Blox.Presenter.AddSelected(customer);
  Blox.Presenter.ClearUndoStack;
end;

function TForm1.AddClass(const AName: string; ACenter, ATop: Double; const AAttributes: array of string;
  const AOperation: string): TTMSFNCBloxUMLClassBlock;
var
  member: string;
begin
  Result := TTMSFNCBloxUMLClassBlock.Create;
  Result.UMLClassName := AName;
  for member in AAttributes do
    Result.Attributes.Add.MemberText := member;
  Result.Operations.Add.MemberText := AOperation;
  Result.FontSize := ClassFontSize;
  Blox.Blox.Add(Result);
  Result.Left := ACenter - Result.Width / 2;
  Result.Top := ATop;
end;

procedure TForm1.AddLine(ALine: TTMSFNCBloxUMLBaseAssociation; ASource, ATarget: TTMSFNCBloxUMLClassBlock;
  ASourcePoint, ATargetPoint: Integer; const ASourceCount, ATargetCount: string);
begin
  ALine.Routing := lrOrthogonal;
  ALine.SourceLinkPoint.AnchorLink := ASource.LinkPoints[ASourcePoint];
  ALine.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[ATargetPoint];
  Blox.Blox.Add(ALine);
  ALine.SourceEndName := '';
  ALine.TargetEndName := '';
  ALine.SourceMultiplicity := ASourceCount;
  ALine.TargetMultiplicity := ATargetCount;
end;

function TForm1.SelectedClass: TTMSFNCBloxUMLClassBlock;
begin
  Result := nil;
  if (Blox.Presenter.SelectedCount = 1) and (Blox.Presenter.Selecteds[0] is TTMSFNCBloxUMLClassBlock) then
    Result := TTMSFNCBloxUMLClassBlock(Blox.Presenter.Selecteds[0]);
end;

{ the selected class in the settings }
procedure TForm1.BloxSelectionChange(Sender: TObject);
var
  c: TTMSFNCBloxUMLClassBlock;
begin
  c := SelectedClass;
  NameEdit.Enabled := Assigned(c);
  AttributesCheck.Enabled := Assigned(c);
  OperationsCheck.Enabled := Assigned(c);
  AddButton.Enabled := Assigned(c);
  if not Assigned(c) then
  begin
    SetLabelText(ClassCaption, sSelectClass);
    Exit;
  end;
  SetLabelText(ClassCaption, c.UMLClassName);
  FShowing := True;
  try
    NameEdit.Text := c.UMLClassName;
    SetOn(AttributesCheck, c.ShowAttributes);
    SetOn(OperationsCheck, c.ShowOperations);
  finally
    FShowing := False;
  end;
  ShowLastAction(Format(sSelected, [c.UMLClassName]));
end;

procedure TForm1.NameEditChange(Sender: TObject);
var
  c: TTMSFNCBloxUMLClassBlock;
begin
  c := SelectedClass;
  if FShowing or not Assigned(c) then
    Exit;
  c.UMLClassName := NameEdit.Text;
  Blox.Presenter.PushUndoStack(sUndoName);
  SetLabelText(ClassCaption, NameEdit.Text);
  ShowLastAction(Format(sRenamed, [NameEdit.Text]));
end;

procedure TForm1.SectionChange(Sender: TObject);
var
  c: TTMSFNCBloxUMLClassBlock;
begin
  c := SelectedClass;
  if FShowing or not Assigned(c) then
    Exit;
  c.ShowAttributes := IsOn(AttributesCheck);
  c.ShowOperations := IsOn(OperationsCheck);
  Blox.Presenter.PushUndoStack(sUndoName);
  if Sender = AttributesCheck then
    ShowLastAction(Format(sAttributes, [c.UMLClassName, ShownText(c.ShowAttributes)]))
  else
    ShowLastAction(Format(sOperations, [c.UMLClassName, ShownText(c.ShowOperations)]));
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  c: TTMSFNCBloxUMLClassBlock;
begin
  if Trim(AttributeEdit.Text) = '' then
  begin
    ShowLastAction(sNoAttribute);
    Exit;
  end;
  c := SelectedClass;
  c.Attributes.Add.MemberText := AttributeEdit.Text;
  Blox.Presenter.PushUndoStack(sUndoName);
  ShowLastAction(Format(sAdded, [c.UMLClassName, AttributeEdit.Text]));
end;

{ the text of a check box is a label, which follows the colours of the theme }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := FindComponent(StringReplace(TComponent(Sender).Name, 'Label', 'Check', [])) as TCheckBox;
  if check.Enabled then
    SetOn(check, not IsOn(check));
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ClassCaption, AttributesLabel, OperationsLabel]);
  ColorTexts([NameLabel, AddLabel], True);
end;

end.
