inherited Form1: TForm1
  Caption = 'TMS FNC Blox - UML Classes'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Diagrams'
      end
      inherited DemoTitle: TLabel
        Caption = 'UML Classes'
      end
      inherited DemoDescription: TLabel
        Caption = 'Class blocks with attributes and operations, and the lines of a class diagram.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object ClassCaption: TLabel
      Left = 14
      Top = 14
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Select a class'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object NameLabel: TLabel
      Left = 14
      Top = 44
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Class name'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object NameEdit: TEdit
      Left = 14
      Top = 68
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 2
      OnChange = NameEditChange
    end
    object AttributesRow: TPanel
      Left = 14
      Top = 112
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AttributesCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = SectionChange
      end
      object AttributesLabel: TLabel
        Left = 28
        Top = 0
        Width = 204
        Height = 24
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Show the attributes'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object OperationsRow: TPanel
      Left = 14
      Top = 144
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OperationsCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = SectionChange
      end
      object OperationsLabel: TLabel
        Left = 28
        Top = 0
        Width = 204
        Height = 24
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Show the operations'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object AddLabel: TLabel
      Left = 14
      Top = 180
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Add an attribute'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AttributeEdit: TEdit
      Left = 14
      Top = 204
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '+ Email: string'
      TabOrder = 6
    end
    object AddButton: TButton
      Left = 14
      Top = 244
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Add'
      TabOrder = 7
      OnClick = AddButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'c.Stereotype := ''entity'';'#13#10'c.Attributes.Add.MemberText := ''+ Name: string'';'#13#10'c.Operations.Add.MemberText := ''+ PlaceOrder(ANo: Integer)'';'#13#10''
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      TabOrder = 1
      Look = lkModern
      SnapGrid.Active = False
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      OnSelectionChange = BloxSelectionChange
      OnAfterUndo = BloxSelectionChange
      OnAfterRedo = BloxSelectionChange
    end
  end
end
