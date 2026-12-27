inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Diagram from Data'
  ClientHeight = 760
  ClientWidth = 1200
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Data'
      end
      inherited DemoTitle: TLabel
        Caption = 'Org Explorer'
      end
      inherited DemoDescription: TLabel
        Caption = 'The database adapter draws a chart from records: change a record, or drag a line to another manager'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Left = 12
    Top = 644
    Width = 1176
    Height = 104
    Align = alBottom
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 12
    Margins.Right = 12
    Margins.Bottom = 12
    object NameBox: TPanel
      Left = 14
      Top = 12
      Width = 150
      Height = 92
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 10
      Margins.Bottom = 0
      ShowCaption = False
      object NameCaption: TLabel
        Left = 0
        Top = 0
        Width = 150
        Height = 22
        Align = alTop
        AutoSize = False
        Caption = 'Name'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object NameEdit: TEdit
        Left = 0
        Top = 28
        Width = 150
        Height = 23
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 9
        TabOrder = 1
      end
    end
    object TitleBox: TPanel
      Left = 174
      Top = 12
      Width = 150
      Height = 92
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 10
      Margins.Bottom = 0
      ShowCaption = False
      object TitleCaption: TLabel
        Left = 0
        Top = 0
        Width = 150
        Height = 22
        Align = alTop
        AutoSize = False
        Caption = 'Title'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object TitleEdit: TEdit
        Left = 0
        Top = 28
        Width = 150
        Height = 23
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 9
        TabOrder = 1
      end
    end
    object DepartmentBox: TPanel
      Left = 334
      Top = 12
      Width = 126
      Height = 92
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 10
      Margins.Bottom = 0
      ShowCaption = False
      object DepartmentCaption: TLabel
        Left = 0
        Top = 0
        Width = 126
        Height = 22
        Align = alTop
        AutoSize = False
        Caption = 'Department'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object DepartmentCombo: TComboBox
        Left = 0
        Top = 28
        Width = 126
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 0
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 1
        Items.Strings = (
          'Board'
          'Sales'
          'Operations'
          'Engineering'
          'Finance')
      end
    end
    object ManagerBox: TPanel
      Left = 470
      Top = 12
      Width = 150
      Height = 92
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 10
      Margins.Bottom = 0
      ShowCaption = False
      object ManagerCaption: TLabel
        Left = 0
        Top = 0
        Width = 150
        Height = 22
        Align = alTop
        AutoSize = False
        Caption = 'Reports to'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ManagerCombo: TComboBox
        Left = 0
        Top = 28
        Width = 150
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 0
        Style = csDropDownList
        TabOrder = 1
      end
    end
    object ButtonsBox: TPanel
      Left = 634
      Top = 12
      Width = 216
      Height = 92
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 4
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object ButtonRow1: TPanel
        Left = 0
        Top = 0
        Width = 216
        Height = 32
        Align = alTop
        ShowCaption = False
        object SaveButton: TButton
          Left = 0
          Top = 0
          Width = 104
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Hint = 'Posts the record: the chart follows'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Save'
          TabOrder = 0
          OnClick = SaveButtonClick
        end
        object AddButton: TButton
          Left = 112
          Top = 0
          Width = 104
          Height = 32
          Align = alClient
          Hint = 'A new person under the selected one'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Add'
          TabOrder = 1
          OnClick = AddButtonClick
        end
      end
      object ButtonRow2: TPanel
        Left = 0
        Top = 40
        Width = 216
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        ShowCaption = False
        object RemoveButton: TButton
          Left = 0
          Top = 0
          Width = 104
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Caption = 'Remove'
          TabOrder = 0
          OnClick = RemoveButtonClick
        end
        object EditorButton: TButton
          Left = 112
          Top = 0
          Width = 104
          Height = 32
          Align = alClient
          Hint = 'Opens the chart in the diagram editor'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Edit'
          TabOrder = 1
          OnClick = EditorButtonClick
        end
      end
    end
    inherited LastActionPanel: TPanel
      Left = 864
      Top = 6
      Width = 298
      Height = 88
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 10
    end
  end
  inherited DemoContent: TPanel
    Left = 12
    Top = 72
    Width = 1176
    Height = 560
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 0
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 1176
      Height = 560
      Align = alClient
      TabOrder = 0
      LeftRuler.Visible = False
      TopRuler.Visible = False
      Interaction.KeyActions = [kaEscape, kaMove, kaPage, kaSelect]
      SnapGrid.Visible = False
      Layout.Kind = blkOrgChart
      OnElementClick = BloxElementClick
      OnAfterResize = BloxAfterResize
      Look = lkModern
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    OnClose = BloxEditorClose
    Left = 1000
    Top = 560
  end
  object PeopleAdapter: TTMSFNCBloxDatabaseAdapter
    BloxControl = Blox
    DataSource = PeopleSource
    DataOptions.KeyField = 'Id'
    DataOptions.ParentField = 'ManagerId'
    DataOptions.TextField = 'Name'
    DataOptions.ColorField = 'Color'
    DataOptions.ShapeWidth = 150.000000000000000000
    DataOptions.ShapeHeight = 56.000000000000000000
    OnFieldsToElement = PeopleAdapterFieldsToElement
    OnAfterUpdateDiagram = PeopleAdapterAfterUpdateDiagram
    Left = 1040
    Top = 560
  end
  object People: TClientDataSet
    Left = 1080
    Top = 560
  end
  object PeopleSource: TDataSource
    DataSet = People
    OnDataChange = PeopleSourceDataChange
    Left = 1120
    Top = 560
  end
end
