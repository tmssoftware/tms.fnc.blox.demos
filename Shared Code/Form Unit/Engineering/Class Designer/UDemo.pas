unit UDemo;

{ TMS FNC Blox - Class Designer

  UML classes. "Fill from RTTI" reads the types of UShopTypes.pas and draws them: a TTMSFNCBloxUMLClassBlock per class
  with its Attributes (fields and properties) and Operations (methods), a generalization line from the ancestor, an
  association for a property that holds an object of another class and a composition for one that holds a list.
  Select a class to see and change its members in the panel: the block sizes itself to them. Lines are also drawn by
  hand, from a link point of a class to another class. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, System.Rtti, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCBloxControl,
  VCL.TMSFNCBloxEditor, VCL.TMSFNCBloxCoreLine, VCL.TMSFNCBloxShapesUML,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, System.Rtti, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Edit, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation, FMX.TMSFNCTypes,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCBloxControl, FMX.TMSFNCBloxEditor,
  FMX.TMSFNCBloxCoreLine, FMX.TMSFNCBloxShapesUML,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ClassCaption: TDemoLabel;
    ClassEdit: TEdit;
    MemberCaption: TDemoLabel;
    MemberList: TListBox;
    MemberRow: TDemoBox;
    VisibilityCombo: TDemoComboBox;
    MemberEdit: TEdit;
    TypeRow: TDemoBox;
    KindCombo: TDemoComboBox;
    TypeEdit: TEdit;
    MemberButtons: TDemoBox;
    AddButton: TDemoButton;
    ChangeButton: TDemoButton;
    RemoveButton: TDemoButton;
    LineCaption: TDemoLabel;
    LineCombo: TDemoComboBox;
    ToolBar: TDemoBox;
    FillButton: TDemoButton;
    NewClassButton: TDemoButton;
    LayoutButton: TDemoButton;
    EditorButton: TDemoButton;
    Blox: TTMSFNCBloxControl;
    BloxEditor: TTMSFNCBloxEditor;
    procedure FormCreate(Sender: TObject);
    procedure BloxSelectionChange(Sender: TObject);
    procedure ClassEditChange(Sender: TObject);
    procedure MemberListChange(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure ChangeButtonClick(Sender: TObject);
    procedure RemoveButtonClick(Sender: TObject);
    procedure LineComboChange(Sender: TObject);
    procedure FillButtonClick(Sender: TObject);
    procedure NewClassButtonClick(Sender: TObject);
    procedure LayoutButtonClick(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
  private
    { the panel is being filled: its edits change nothing }
    FShowing: Boolean;
    function SelectedClass: TTMSFNCBloxUMLClassBlock;
    function FindClassBlock(const AName: string): TTMSFNCBloxUMLClassBlock;
    procedure AddLine(ALine: TTMSFNCBloxLine; ASource, ATarget: TTMSFNCBloxUMLClassBlock);
    procedure AddMembers(ABlock: TTMSFNCBloxUMLClassBlock; AType: TRttiType);
    procedure AddLines(ABlock: TTMSFNCBloxUMLClassBlock; AType: TRttiType);
    procedure FillFromRtti;
    procedure ShowClass(AMember: Integer);
    procedure WriteAttribute(AAttribute: TTMSFNCBloxUMLAttribute);
    procedure WriteOperation(AOperation: TTMSFNCBloxUMLOperation);
    procedure MemberDone(ABlock: TTMSFNCBloxUMLClassBlock; const AMessage: string; AMember: Integer);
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
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}

uses
  System.TypInfo, System.Generics.Collections, UShopTypes;

const
  Classes: array[0..5] of TClass = (TEntity, TCustomer, TProduct, TOrder, TOrderLine, TWebOrder);
  { the registered lines of the items of LineCombo }
  LineIds: array[0..2] of string = ('TTMSFNCBloxUMLAssociation', 'TTMSFNCBloxUMLComposition',
    'TTMSFNCBloxUMLGenericLine_generalize');
  { an item of KindCombo }
  KindAttribute = 0;
  { the link points in the middle of the top and the bottom of a class }
  lpClassTop = 1;
  lpClassBottom = 4;
  { where a new class appears }
  NewClassPos = 24;
  UndoMember = 'class member';
  FitMargin = 24;

resourcestring
  sFilled = '%d classes read from UShopTypes.pas';
  sNewClass = 'TNewClass';
  sClassAdded = 'Added a class: name it and add its members in the panel.';
  sMemberAdded = 'Added to %s: %s';
  sMemberChanged = 'Changed in %s: %s';
  sMemberRemoved = 'Removed from %s: %s';
  sLaidOut = 'Laid out: ancestors above their descendants';
  sNoName = 'Give the member a name first.';

{ the visibility of UML has no published: it is public }
function UMLVisibility(AVisibility: TMemberVisibility): TTMSFNCBloxUMLVisibility;
begin
  case AVisibility of
    mvPrivate: Result := uvPrivate;
    mvProtected: Result := uvProtected;
  else
    Result := uvPublic;
  end;
end;

{ the type of the objects in a TObjectList<T>; nil for another type }
function ListItemType(AType: TRttiType): TRttiType;
var
  toArray: TRttiMethod;
begin
  Result := nil;
  if not AType.Name.StartsWith('TObjectList<') then
    Exit;
  toArray := AType.GetMethod('ToArray');
  if Assigned(toArray) and (toArray.ReturnType is TRttiDynamicArrayType) then
    Result := TRttiDynamicArrayType(toArray.ReturnType).ElementType;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  LineComboChange(Sender);
  FillFromRtti;
end;

procedure TForm1.DoShow;
begin
  inherited;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
{$IFDEF VCL}
var
  t: TTMSFNCResolvedTheme;
{$ENDIF}
begin
  inherited;
  ColorTexts([ClassCaption, MemberCaption, LineCaption]);
  { FMX themes its own list box; a VCL list box gets the colours of the theme }
  {$IFDEF VCL}
  t := ThemeOf(MemberList);
  MemberList.Color := t[ttSurface];
  MemberList.Font.Color := t[ttText];
  {$ENDIF}
end;

{ the classes, then their lines, laid out in layers: a line goes down from its source to its target }
procedure TForm1.FillFromRtti;
var
  ctx: TRttiContext;
  c: TClass;
  b: TTMSFNCBloxUMLClassBlock;
begin
  ctx := TRttiContext.Create;
  try
    Blox.BeginUpdate;
    try
      Blox.Blox.Clear;
      for c in Classes do
      begin
        b := TTMSFNCBloxUMLClassBlock.Create;
        b.UMLClassName := c.ClassName;
        AddMembers(b, ctx.GetType(c));
        Blox.Blox.Add(b);
      end;
      for c in Classes do
        AddLines(FindClassBlock(c.ClassName), ctx.GetType(c));
    finally
      Blox.EndUpdate;
    end;
  finally
    ctx.Free;
  end;
  Blox.ApplyLayout;
  Blox.Presenter.ClearUndoStack;
  { the panel starts with a class }
  Blox.Presenter.AddSelected(FindClassBlock(TEntity.ClassName));
  ShowClass(0);
  ShowLastAction(Format(sFilled, [Length(Classes)]));
end;

{ the members the class itself declares: a property with a value as an attribute (one with an object becomes a line),
  a method as an operation with its parameters }
procedure TForm1.AddMembers(ABlock: TTMSFNCBloxUMLClassBlock; AType: TRttiType);
var
  p: TRttiProperty;
  m: TRttiMethod;
  prm: TRttiParameter;
  attribute: TTMSFNCBloxUMLAttribute;
  operation: TTMSFNCBloxUMLOperation;
  parameter: TTMSFNCBloxUMLParameter;
begin
  for p in AType.GetDeclaredProperties do
  begin
    if p.PropertyType.IsInstance then
      Continue;
    attribute := ABlock.Attributes.Add;
    attribute.Name := p.Name;
    attribute.TypeName := p.PropertyType.Name;
    attribute.Visibility := UMLVisibility(p.Visibility);
  end;
  for m in AType.GetDeclaredMethods do
  begin
    operation := ABlock.Operations.Add;
    operation.Name := m.Name;
    if Assigned(m.ReturnType) then
      operation.ReturnType := m.ReturnType.Name;
    operation.Visibility := UMLVisibility(m.Visibility);
    for prm in m.GetParameters do
    begin
      parameter := operation.Parameters.Add;
      parameter.Name := prm.Name;
      parameter.ParamType := prm.ParamType.Name;
    end;
  end;
end;

procedure TForm1.AddLines(ABlock: TTMSFNCBloxUMLClassBlock; AType: TRttiType);
var
  p: TRttiProperty;
  item: TRttiType;
  ancestor: TTMSFNCBloxUMLClassBlock;
  g: TTMSFNCBloxUMLGenericLine;
  a: TTMSFNCBloxUMLBaseAssociation;
begin
  ancestor := FindClassBlock(AType.BaseType.Name);
  if Assigned(ancestor) then
  begin
    g := TTMSFNCBloxUMLGenericLine.Create;
    g.LineType := ultGeneralize;
    AddLine(g, ancestor, ABlock);
  end;
  for p in AType.GetDeclaredProperties do
  begin
    item := ListItemType(p.PropertyType);
    if Assigned(item) then
    begin
      a := TTMSFNCBloxUMLComposition.Create;
      a.TargetMultiplicity := '*';
    end
    else if p.PropertyType.IsInstance then
    begin
      item := p.PropertyType;
      a := TTMSFNCBloxUMLAssociation.Create;
      a.SourceMultiplicity := '*';
      a.TargetMultiplicity := '1';
    end
    else
      Continue;
    a.SourceEndName := '';
    a.TargetEndName := p.Name;
    AddLine(a, ABlock, FindClassBlock(item.Name));
  end;
end;

procedure TForm1.AddLine(ALine: TTMSFNCBloxLine; ASource, ATarget: TTMSFNCBloxUMLClassBlock);
begin
  ALine.LineStyle := lsSideLine;
  ALine.SourceLinkPoint.AnchorLink := ASource.LinkPoints[lpClassBottom];
  ALine.TargetLinkPoint.AnchorLink := ATarget.LinkPoints[lpClassTop];
  Blox.Blox.Add(ALine);
end;

function TForm1.FindClassBlock(const AName: string): TTMSFNCBloxUMLClassBlock;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Blox.Blox.BlockCount - 1 do
    if (Blox.Blox.Blocks[I] as TTMSFNCBloxUMLClassBlock).UMLClassName = AName then
      Exit(TTMSFNCBloxUMLClassBlock(Blox.Blox.Blocks[I]));
end;

function TForm1.SelectedClass: TTMSFNCBloxUMLClassBlock;
begin
  Result := nil;
  if (Blox.Presenter.SelectedCount = 1) and (Blox.Presenter.Selecteds[0] is TTMSFNCBloxUMLClassBlock) then
    Result := TTMSFNCBloxUMLClassBlock(Blox.Presenter.Selecteds[0]);
end;

procedure TForm1.BloxSelectionChange(Sender: TObject);
begin
  ShowClass(0);
end;

{ the selected class in the panel: the list holds the attributes first, then the operations }
procedure TForm1.ShowClass(AMember: Integer);
var
  b: TTMSFNCBloxUMLClassBlock;
  I: Integer;
begin
  b := SelectedClass;
  FShowing := True;
  try
    ClassEdit.Text := '';
    MemberList.Items.Clear;
    if Assigned(b) then
    begin
      ClassEdit.Text := b.UMLClassName;
      for I := 0 to b.Attributes.Count - 1 do
        MemberList.Items.Add(b.Attributes[I].Name + ': ' + b.Attributes[I].TypeName);
      for I := 0 to b.Operations.Count - 1 do
        MemberList.Items.Add(b.Operations[I].Name + '()');
    end;
    if AMember < MemberList.Items.Count then
      MemberList.ItemIndex := AMember;
  finally
    FShowing := False;
  end;
  ClassEdit.Enabled := Assigned(b);
  AddButton.Enabled := Assigned(b);
  MemberListChange(MemberList);
end;

procedure TForm1.MemberListChange(Sender: TObject);
var
  b: TTMSFNCBloxUMLClassBlock;
  I: Integer;
begin
  if FShowing then
    Exit;
  b := SelectedClass;
  I := MemberList.ItemIndex;
  ChangeButton.Enabled := Assigned(b) and (I >= 0);
  RemoveButton.Enabled := ChangeButton.Enabled;
  { a member is changed as what it is; its kind is chosen when it is added }
  if not ChangeButton.Enabled then
    Exit;
  if I < b.Attributes.Count then
  begin
    KindCombo.ItemIndex := KindAttribute;
    VisibilityCombo.ItemIndex := Ord(b.Attributes[I].Visibility);
    MemberEdit.Text := b.Attributes[I].Name;
    TypeEdit.Text := b.Attributes[I].TypeName;
  end
  else
  begin
    Dec(I, b.Attributes.Count);
    KindCombo.ItemIndex := KindAttribute + 1;
    VisibilityCombo.ItemIndex := Ord(b.Operations[I].Visibility);
    MemberEdit.Text := b.Operations[I].Name;
    TypeEdit.Text := b.Operations[I].ReturnType;
  end;
end;

procedure TForm1.ClassEditChange(Sender: TObject);
var
  b: TTMSFNCBloxUMLClassBlock;
begin
  b := SelectedClass;
  if not FShowing and Assigned(b) then
    b.UMLClassName := ClassEdit.Text;
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  b: TTMSFNCBloxUMLClassBlock;
begin
  if MemberEdit.Text = '' then
  begin
    ShowLastAction(sNoName);
    Exit;
  end;
  b := SelectedClass;
  if KindCombo.ItemIndex = KindAttribute then
  begin
    WriteAttribute(b.Attributes.Add);
    MemberDone(b, sMemberAdded, b.Attributes.Count - 1);
  end
  else
  begin
    WriteOperation(b.Operations.Add);
    MemberDone(b, sMemberAdded, b.Attributes.Count + b.Operations.Count - 1);
  end;
end;

procedure TForm1.ChangeButtonClick(Sender: TObject);
var
  b: TTMSFNCBloxUMLClassBlock;
  I: Integer;
begin
  b := SelectedClass;
  I := MemberList.ItemIndex;
  if I < b.Attributes.Count then
    WriteAttribute(b.Attributes[I])
  else
    WriteOperation(b.Operations[I - b.Attributes.Count]);
  MemberDone(b, sMemberChanged, I);
end;

procedure TForm1.RemoveButtonClick(Sender: TObject);
var
  b: TTMSFNCBloxUMLClassBlock;
  I: Integer;
begin
  b := SelectedClass;
  I := MemberList.ItemIndex;
  if I < b.Attributes.Count then
    b.Attributes.Delete(I)
  else
    b.Operations.Delete(I - b.Attributes.Count);
  MemberDone(b, sMemberRemoved, 0);
end;

{ the controls of the panel written to an attribute or an operation }
procedure TForm1.WriteAttribute(AAttribute: TTMSFNCBloxUMLAttribute);
begin
  AAttribute.Name := MemberEdit.Text;
  AAttribute.TypeName := TypeEdit.Text;
  AAttribute.Visibility := TTMSFNCBloxUMLVisibility(VisibilityCombo.ItemIndex);
end;

procedure TForm1.WriteOperation(AOperation: TTMSFNCBloxUMLOperation);
begin
  AOperation.Name := MemberEdit.Text;
  AOperation.ReturnType := TypeEdit.Text;
  AOperation.Visibility := TTMSFNCBloxUMLVisibility(VisibilityCombo.ItemIndex);
end;

{ a change in code is an undo step once it is pushed }
procedure TForm1.MemberDone(ABlock: TTMSFNCBloxUMLClassBlock; const AMessage: string; AMember: Integer);
begin
  Blox.Presenter.PushUndoStack(UndoMember);
  ShowLastAction(Format(AMessage, [ABlock.UMLClassName, MemberEdit.Text]));
  ShowClass(AMember);
end;

{ the line the user draws from a link point of a class }
procedure TForm1.LineComboChange(Sender: TObject);
begin
  Blox.Presenter.ConnectionLineId := LineIds[LineCombo.ItemIndex];
end;

procedure TForm1.FillButtonClick(Sender: TObject);
begin
  FillFromRtti;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
end;

procedure TForm1.NewClassButtonClick(Sender: TObject);
var
  b: TTMSFNCBloxUMLClassBlock;
begin
  b := TTMSFNCBloxUMLClassBlock.Create;
  b.UMLClassName := sNewClass;
  b.Left := NewClassPos;
  b.Top := NewClassPos;
  Blox.Blox.Add(b);
  Blox.Presenter.PushUndoStack(sNewClass);
  Blox.Presenter.UnselectAll;
  Blox.Presenter.AddSelected(b);
  ShowLastAction(sClassAdded);
end;

procedure TForm1.LayoutButtonClick(Sender: TObject);
begin
  Blox.ApplyLayout;
  Blox.Presenter.ZoomMoveToFit(FitMargin);
  ShowLastAction(sLaidOut);
end;

procedure TForm1.EditorButtonClick(Sender: TObject);
begin
  if BloxEditor.Execute = mrOk then
    ShowClass(0);
end;

end.
