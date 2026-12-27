inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Class Designer'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Engineering'
      end
      inherited DemoTitle: TLabel
        Caption = 'Class Designer'
      end
      inherited DemoDescription: TLabel
        Caption = 'UML classes read from Delphi types with RTTI: members, associations and generalization'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Left = 888
    Top = 72
    Width = 300
    Height = 636
    Align = alRight
    AlignWithMargins = True
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 12
    object ClassCaption: TLabel
      Left = 14
      Top = 14
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Class'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ClassEdit: TEdit
      Left = 14
      Top = 42
      Width = 272
      Height = 23
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 9
      TabOrder = 1
      OnChange = ClassEditChange
    end
    object MemberCaption: TLabel
      Left = 14
      Top = 88
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Members'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object MemberList: TListBox
      Left = 14
      Top = 116
      Width = 272
      Height = 150
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ItemHeight = 17
      TabOrder = 3
      OnClick = MemberListChange
    end
    object MemberRow: TPanel
      Left = 14
      Top = 274
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object VisibilityCombo: TComboBox
        Left = 0
        Top = 0
        Width = 112
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Style = csDropDownList
        ItemIndex = 2
        TabOrder = 0
        Items.Strings = (
          'Private'
          'Protected'
          'Public')
      end
      object MemberEdit: TEdit
        Left = 120
        Top = 0
        Width = 152
        Height = 23
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 9
        TabOrder = 1
      end
    end
    object TypeRow: TPanel
      Left = 14
      Top = 314
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object KindCombo: TComboBox
        Left = 0
        Top = 0
        Width = 112
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 0
        Items.Strings = (
          'Attribute'
          'Operation')
      end
      object TypeEdit: TEdit
        Left = 120
        Top = 0
        Width = 152
        Height = 23
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 9
        Hint = 'The type of an attribute, the result type of an operation'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
      end
    end
    object MemberButtons: TPanel
      Left = 14
      Top = 354
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AddButton: TButton
        Left = 0
        Top = 0
        Width = 85
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Add'
        TabOrder = 0
        OnClick = AddButtonClick
      end
      object ChangeButton: TButton
        Left = 93
        Top = 0
        Width = 85
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Change'
        TabOrder = 1
        OnClick = ChangeButtonClick
      end
      object RemoveButton: TButton
        Left = 186
        Top = 0
        Width = 86
        Height = 32
        Align = alClient
        Caption = 'Remove'
        TabOrder = 2
        OnClick = RemoveButtonClick
      end
    end
    object LineCaption: TLabel
      Left = 14
      Top = 400
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Lines drawn from a link point'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LineCombo: TComboBox
      Left = 14
      Top = 428
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 8
      Items.Strings = (
        'Association'
        'Composition'
        'Generalization')
      OnChange = LineComboChange
    end
  end
  inherited DemoContent: TPanel
    Left = 12
    Top = 72
    Width = 864
    Height = 636
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 12
    object ToolBar: TPanel
      Left = 0
      Top = 0
      Width = 864
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      ShowCaption = False
      object FillButton: TButton
        Left = 0
        Top = 0
        Width = 150
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = 'Draws the classes of UShopTypes.pas again'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Fill from RTTI'
        TabOrder = 0
        OnClick = FillButtonClick
      end
      object NewClassButton: TButton
        Left = 158
        Top = 0
        Width = 110
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'New class'
        TabOrder = 1
        OnClick = NewClassButtonClick
      end
      object LayoutButton: TButton
        Left = 276
        Top = 0
        Width = 110
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Lay out'
        TabOrder = 2
        OnClick = LayoutButtonClick
      end
      object EditorButton: TButton
        Left = 704
        Top = 0
        Width = 160
        Height = 32
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Caption = 'Edit the diagram'
        TabOrder = 3
        OnClick = EditorButtonClick
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 44
      Width = 864
      Height = 592
      Align = alClient
      TabOrder = 1
      LeftRuler.Visible = False
      TopRuler.Visible = False
      OnSelectionChange = BloxSelectionChange
      Look = lkModern
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
end
