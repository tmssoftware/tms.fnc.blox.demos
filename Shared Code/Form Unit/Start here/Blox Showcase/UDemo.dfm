inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Blox Showcase'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1100
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Start here'
      end
      inherited DemoTitle: TLabel
        Caption = 'Blox Showcase'
      end
      inherited DemoDescription: TLabel
        Caption = 'The tour of Blox: four tabs with the main features, each with the names of its own demos.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object TourCaption: TLabel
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
      Caption = 'Tour'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TabRow: TPanel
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
      ShowCaption = False
      object LiveButton: TButton
        Left = 0
        Top = 0
        Width = 54
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 5
        Margins.Bottom = 0
        Caption = 'Live'
        TabOrder = 0
        Tag = 0
        OnClick = TabButtonClick
      end
      object DataButton: TButton
        Left = 59
        Top = 0
        Width = 54
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 5
        Margins.Bottom = 0
        Caption = 'Data'
        TabOrder = 1
        Tag = 1
        OnClick = TabButtonClick
      end
      object LargeButton: TButton
        Left = 118
        Top = 0
        Width = 54
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 5
        Margins.Bottom = 0
        Caption = 'Large'
        TabOrder = 2
        Tag = 2
        OnClick = TabButtonClick
      end
      object EditButton: TButton
        Left = 177
        Top = 0
        Width = 55
        Height = 32
        Align = alClient
        Caption = 'Edit'
        TabOrder = 3
        Tag = 3
        OnClick = TabButtonClick
      end
    end
    object OverviewRow: TPanel
      Left = 14
      Top = 84
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OverviewCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OverviewCheckChange
      end
      object OverviewLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Overview'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object LiveBox: TPanel
      Left = 0
      Top = 110
      Width = 260
      Height = 432
      Align = alClient
      ShowCaption = False
      object ThemeColorsRow: TPanel
        Left = 14
        Top = 6
        Width = 232
        Height = 26
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ThemeColorsCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 26
          Height = 26
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = ThemeColorsCheckChange
        end
        object ThemeColorsLabel: TLabel
          Left = 26
          Top = 0
          Width = 206
          Height = 26
          Align = alClient
          AutoSize = False
          Caption = 'Colors of the theme'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object RunRow: TPanel
        Left = 14
        Top = 44
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 12
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object RunButton: TButton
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
          Caption = 'Run'
          TabOrder = 0
          OnClick = RunButtonClick
        end
        object StepButton: TButton
          Left = 120
          Top = 0
          Width = 112
          Height = 32
          Align = alClient
          Caption = 'Step'
          TabOrder = 1
          OnClick = StepButtonClick
        end
      end
      object LiveNote: TLabel
        Left = 14
        Top = 90
        Width = 232
        Height = 64
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The flow runner walks the diagram. Next: the demos Flowchart, Flow Runner and Network Monitor.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
    object DataBox: TPanel
      Left = 0
      Top = 110
      Width = 260
      Height = 432
      Align = alClient
      ShowCaption = False
      Visible = False
      object AddButton: TButton
        Left = 14
        Top = 12
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 12
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Add an employee'
        TabOrder = 0
        OnClick = AddButtonClick
      end
      object DataNote: TLabel
        Left = 14
        Top = 58
        Width = 232
        Height = 64
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The chart follows the dataset. Next: the demos Diagram from Data and Change Events.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
    object LargeBox: TPanel
      Left = 0
      Top = 110
      Width = 260
      Height = 432
      Align = alClient
      ShowCaption = False
      Visible = False
      object FitButton: TButton
        Left = 14
        Top = 12
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 12
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Fit the diagram'
        TabOrder = 0
        OnClick = FitButtonClick
      end
      object ActualSizeButton: TButton
        Left = 14
        Top = 52
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = '100 %'
        TabOrder = 1
        OnClick = ActualSizeButtonClick
      end
      object LargeNote: TLabel
        Left = 14
        Top = 98
        Width = 232
        Height = 64
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Drag the frame in the overview to move. Next: the demos Navigator and Layers.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
    object EditBox: TPanel
      Left = 0
      Top = 110
      Width = 260
      Height = 432
      Align = alClient
      ShowCaption = False
      Visible = False
      object EditorButton: TButton
        Left = 14
        Top = 12
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 12
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Open the editor'
        TabOrder = 0
        OnClick = EditorButtonClick
      end
      object LayoutCaption: TLabel
        Left = 14
        Top = 56
        Width = 232
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 12
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Automatic layout'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object LayoutCombo: TComboBox
        Left = 14
        Top = 82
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
          'Down'
          'To the right')
        TabOrder = 2
        OnChange = LayoutComboChange
      end
      object EditNote: TLabel
        Left = 14
        Top = 128
        Width = 232
        Height = 64
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Drag, link and type in the diagram too. Next: the demos Editor in Your App and Automatic Layout.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      Width = 804
      Height = 120
      inherited CodeText: TLabel
        Caption =
          'FlowRunner.Run;'
      end
    end
    object DiagramBox: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      ShowCaption = False
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 0
        Width = 804
        Height = 484
        Align = alClient
        TabOrder = 0
        Look = lkModern
        LeftRuler.Visible = False
        SnapGrid.Visible = False
        TopRuler.Visible = False
        OnAfterUndo = BloxUndoRedo
        OnAfterRedo = BloxUndoRedo
      end
      object Navigator: TTMSFNCBloxNavigator
        Left = 620
        Top = 364
        Width = 160
        Height = 96
        Align = alNone
        TabOrder = 1
        Anchors = [akRight, akBottom]
        BloxControl = Blox
        Look = lkModern
      end
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
  object FlowRunner: TTMSFNCBloxFlowRunner
    BloxControl = Blox
    Interval = 700
    DefaultAnswer = 'Yes'
    OnStep = FlowRunnerStep
    OnError = FlowRunnerError
    OnFinish = FlowRunnerFinish
    Left = 1040
    Top = 640
  end
  object PeopleAdapter: TTMSFNCBloxDatabaseAdapter
    BloxControl = Blox
    DataSource = PeopleSource
    DataOptions.KeyField = 'Id'
    DataOptions.ParentField = 'ManagerId'
    DataOptions.TextField = 'Name'
    DataOptions.ShapeWidth = 170.000000000000000000
    DataOptions.ShapeHeight = 56.000000000000000000
    Active = False
    Left = 1080
    Top = 640
  end
  object People: TClientDataSet
    Left = 1120
    Top = 640
  end
  object PeopleSource: TDataSource
    DataSet = People
    Left = 1160
    Top = 640
  end
end
