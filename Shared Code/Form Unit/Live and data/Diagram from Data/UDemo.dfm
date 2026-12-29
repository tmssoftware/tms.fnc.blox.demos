inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Diagram from Data'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Live and data'
      end
      inherited DemoTitle: TLabel
        Caption = 'Diagram from Data'
      end
      inherited DemoDescription: TLabel
        Caption = 'A shape per record and a line to its parent; change a record and the diagram follows.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object ParentCaption: TLabel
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
      Caption = 'Parent'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ParentCombo: TComboBox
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
      Style = csDropDownList
      ItemIndex = 0
      Items.Strings = (
        'ManagerId'
        '(none)')
      TabOrder = 1
      OnChange = FieldComboChange
    end
    object TextCaption: TLabel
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
      Caption = 'Text'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TextCombo: TComboBox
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
        'Name'
        'Department'
        'Id')
      TabOrder = 3
      OnChange = FieldComboChange
    end
    object ColorCaption: TLabel
      Left = 14
      Top = 154
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Color'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ColorCombo: TComboBox
      Left = 14
      Top = 180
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
        'Color'
        '(none)')
      TabOrder = 5
      OnChange = FieldComboChange
    end
    object RecordCaption: TLabel
      Left = 14
      Top = 224
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Record'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RecordRow: TPanel
      Left = 14
      Top = 250
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AddButton: TButton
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
        Caption = 'Add'
        TabOrder = 0
        OnClick = AddButtonClick
      end
      object DeleteButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Delete'
        TabOrder = 1
        OnClick = DeleteButtonClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    object RecordsCard: TPanel
      Left = 0
      Top = 324
      Width = 804
      Height = 160
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object RecordsCaption: TLabel
        Left = 14
        Top = 6
        Width = 776
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The records: Id, Name, ManagerId, Department, Color'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object RecordsList: TListBox
        Left = 12
        Top = 32
        Width = 784
        Height = 120
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 4
        Margins.Right = 8
        Margins.Bottom = 8
        BorderStyle = bsNone
        ItemHeight = 20
        TabOrder = 1
        OnClick = RecordsListClick
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 312
      Align = alClient
      TabOrder = 1
      Look = lkModern
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      Layout.Kind = blkTree
      Interaction.KeyActions = [kaEscape, kaMove, kaPage, kaSelect]
      Interaction.ChangeTextWithDoubleClick = False
      OnElementClick = BloxElementClick
    end
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Adapter.DataOptions.ParentField := ''ManagerId'';'#13#10'Adapter.DataOptions.TextField := ''Name'';'#13#10'Adapter.DataOptions.ColorField := ''Color'';'#13#10'Adapter.DataSource := PeopleSource;'
      end
    end
  end
  object Adapter: TTMSFNCBloxDatabaseAdapter
    BloxControl = Blox
    DataSource = PeopleSource
    DataOptions.KeyField = 'Id'
    DataOptions.ParentField = 'ManagerId'
    DataOptions.TextField = 'Name'
    DataOptions.ColorField = 'Color'
    DataOptions.ShapeWidth = 120.000000000000000000
    DataOptions.ShapeHeight = 40.000000000000000000
    OnFieldsToElement = AdapterFieldsToElement
    OnAfterUpdateDiagram = AdapterAfterUpdateDiagram
    Left = 112
    Top = 640
  end
  object People: TClientDataSet
    Left = 184
    Top = 640
  end
  object PeopleSource: TDataSource
    DataSet = People
    Left = 256
    Top = 640
  end
end
