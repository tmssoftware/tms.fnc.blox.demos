inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Own Shape Library'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Custom shapes'
      end
      inherited DemoTitle: TLabel
        Caption = 'Own Shape Library'
      end
      inherited DemoDescription: TLabel
        Caption = 'Make shapes of your own from a selection, use them and keep them in a file.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object NameCaption: TLabel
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
      Caption = 'Name of the shape'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object NameEdit: TEdit
      Left = 14
      Top = 40
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Workplace'
      TabOrder = 1
    end
    object LinksCaption: TLabel
      Left = 14
      Top = 84
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Lines connect'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LinksCombo: TComboBox
      Left = 14
      Top = 110
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      Items.Strings = (
        'At the sides of the shape'
        'At the points of its parts'
        'Nowhere')
      TabOrder = 3
      OnChange = OptionChange
    end
    object TogetherRow: TPanel
      Left = 14
      Top = 150
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object TogetherCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object TogetherLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Place the parts as one group'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object AddButton: TButton
      Left = 14
      Top = 186
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Add the selection'
      TabOrder = 5
      OnClick = AddButtonClick
    end
    object FileRow: TPanel
      Left = 14
      Top = 230
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object SaveButton: TButton
        Left = 0
        Top = 0
        Width = 72
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Save'
        TabOrder = 0
        OnClick = SaveButtonClick
      end
      object LoadButton: TButton
        Left = 80
        Top = 0
        Width = 72
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Load'
        TabOrder = 1
        OnClick = LoadButtonClick
      end
      object RemoveButton: TButton
        Left = 160
        Top = 0
        Width = 72
        Height = 32
        Align = alClient
        Caption = 'Remove'
        TabOrder = 2
        OnClick = RemoveButtonClick
      end
    end
    object OnlyRow: TPanel
      Left = 14
      Top = 274
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OnlyCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        TabOrder = 0
        OnClick = OnlyChange
      end
      object OnlyLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Show only my shapes'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OnlyLabelClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'BloxShapeSets.SaveShape(''My shapes'', ''Workplace'', Blox.Presenter.SelectionAsShape);'#13#10'BloxShapeSets.Find(''My shapes'').SaveToFile(FileName);'#13#10'BloxShapeSets.AddFromFile(FileName);'
      end
    end
    object Shapes: TTMSFNCBloxSelector
      Left = 0
      Top = 0
      Width = 200
      Height = 504
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      TabOrder = 1
      BloxControl = Blox
      Columns = 2
      Look = lkModern
      Modes = [bsmBlocks]
    end
    object Blox: TTMSFNCBloxControl
      Left = 212
      Top = 0
      Width = 692
      Height = 504
      Align = alClient
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
    end
  end
end
