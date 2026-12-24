inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Blox Showcase'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Start here'
      end
      inherited DemoTitle: TLabel
        Caption = 'Blox Showcase'
      end
      inherited DemoDescription: TLabel
        Caption = 'A live order flow, an org chart from data and 5,000 shapes: arrange, lay out, edit, export and ask AI'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 280
    Height = 636
    object SettingsScroll: TScrollBox
      Left = 0
      Top = 0
      Width = 280
      Height = 562
      Align = alClient
      BorderStyle = bsNone
      object DiagramCaption: TLabel
        Left = 14
        Top = 14
        Width = 252
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Diagram'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object DiagramCombo: TComboBox
        Left = 14
        Top = 42
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 1
        Items.Strings = (
          'Order flow'
          'Org chart from data'
          '5,000 shapes')
        OnChange = DiagramComboChange
      end
      object AddPersonButton: TButton
        Left = 14
        Top = 82
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Hint = 'Appends a record to the dataset: the org chart follows'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Add an employee'
        TabOrder = 2
        Enabled = False
        OnClick = AddPersonButtonClick
      end
      object LookCombo: TComboBox
        Left = 14
        Top = 122
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 3
        Items.Strings = (
          'Modern look'
          'Classic look')
        OnChange = LookComboChange
      end
      object ArrangeCaption: TLabel
        Left = 14
        Top = 172
        Width = 252
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 18
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Arrange and layout'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ArrangeRow: TPanel
        Left = 14
        Top = 200
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ArrangeCombo: TComboBox
          Left = 0
          Top = 0
          Width = 172
          Height = 32
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Style = csDropDownList
          ItemIndex = 0
          TabOrder = 0
          Items.Strings = (
            'Align left'
            'Align centers'
            'Align right'
            'Align tops'
            'Align middles'
            'Align bottoms'
            'Distribute across'
            'Distribute down'
            'Make the same size')
        end
        object ArrangeButton: TButton
          Left = 180
          Top = 0
          Width = 72
          Height = 32
          Align = alRight
          Caption = 'Apply'
          TabOrder = 1
          OnClick = ArrangeButtonClick
        end
      end
      object LayoutRow: TPanel
        Left = 14
        Top = 240
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LayoutCombo: TComboBox
          Left = 0
          Top = 0
          Width = 172
          Height = 32
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Style = csDropDownList
          ItemIndex = 0
          TabOrder = 0
          Items.Strings = (
            'Layered flow, down'
            'Layered flow, right'
            'Tree'
            'Org chart')
        end
        object LayoutButton: TButton
          Left = 180
          Top = 0
          Width = 72
          Height = 32
          Align = alRight
          Caption = 'Lay out'
          TabOrder = 1
          OnClick = LayoutButtonClick
        end
      end
      object EditCaption: TLabel
        Left = 14
        Top = 290
        Width = 252
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 18
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Edit and export'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object EditorButton: TButton
        Left = 14
        Top = 318
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Open the diagram editor'
        TabOrder = 8
        OnClick = EditorButtonClick
      end
      object ExportRow: TPanel
        Left = 14
        Top = 358
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ExportCombo: TComboBox
          Left = 0
          Top = 0
          Width = 172
          Height = 32
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Style = csDropDownList
          ItemIndex = 0
          TabOrder = 0
          Items.Strings = (
            'PNG image'
            'SVG drawing'
            'PDF document')
        end
        object ExportButton: TButton
          Left = 180
          Top = 0
          Width = 72
          Height = 32
          Align = alRight
          Caption = 'Export'
          TabOrder = 1
          OnClick = ExportButtonClick
        end
      end
      object AICaption: TLabel
        Left = 14
        Top = 408
        Width = 252
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 18
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Ask AI'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object AIRow: TPanel
        Left = 14
        Top = 436
        Width = 252
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ExplainButton: TButton
          Left = 0
          Top = 0
          Width = 122
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Caption = 'Explain'
          TabOrder = 0
          OnClick = ExplainButtonClick
        end
        object TidyButton: TButton
          Left = 130
          Top = 0
          Width = 122
          Height = 32
          Align = alClient
          Caption = 'Tidy up'
          TabOrder = 1
          OnClick = TidyButtonClick
        end
      end
      object ExplainText: TLabel
        Left = 14
        Top = 474
        Width = 252
        Height = 70
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Explain reads the steps, branches, loops and ends of the diagram. With an AI service, Ask AI in the diagram editor changes it from a request in words.'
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
    Width = 884
    Height = 636
    object LibraryCard: TPanel
      Left = 0
      Top = 0
      Width = 232
      Height = 636
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      ShowCaption = False
      object LibraryTitle: TLabel
        Left = 12
        Top = 8
        Width = 208
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Shapes'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Navigator: TTMSFNCBloxNavigator
        Left = 8
        Top = 488
        Width = 216
        Height = 140
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 8
        TabOrder = 1
        BloxControl = Blox
      end
      object OverviewTitle: TLabel
        Left = 12
        Top = 452
        Width = 208
        Height = 22
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 6
        AutoSize = False
        Caption = 'Overview'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Selector: TTMSFNCBloxSelector
        Left = 8
        Top = 36
        Width = 216
        Height = 406
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 6
        Margins.Right = 8
        Margins.Bottom = 0
        TabOrder = 3
        Look = lkModern
        BloxControl = Blox
      end
    end
    object DiagramArea: TPanel
      Left = 244
      Top = 0
      Width = 640
      Height = 636
      Align = alClient
      ShowCaption = False
      object RunBar: TPanel
        Left = 0
        Top = 0
        Width = 640
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        ShowCaption = False
        object RunCaption: TLabel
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
          AutoSize = False
          Caption = 'Live flowchart'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object RunButton: TButton
          Left = 120
          Top = 0
          Width = 80
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Hint = 'Walks the order flow on a timer; Pause stops it where it is'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Run'
          TabOrder = 1
          OnClick = RunButtonClick
        end
        object StepButton: TButton
          Left = 208
          Top = 0
          Width = 80
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Hint = 'One step of the order flow'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Step'
          TabOrder = 2
          OnClick = StepButtonClick
        end
        object ResetButton: TButton
          Left = 296
          Top = 0
          Width = 80
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Hint = 'Back to the start, the marks cleared'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Reset'
          TabOrder = 3
          OnClick = ResetButtonClick
        end
        object AnswerCombo: TComboBox
          Left = 384
          Top = 0
          Width = 200
          Height = 32
          Align = alClient
          Hint = 'The answer at the decision "In stock?"'
          ParentShowHint = False
          ShowHint = True
          Style = csDropDownList
          ItemIndex = 0
          TabOrder = 4
          Items.Strings = (
            'In stock: yes'
            'In stock: no, then yes')
        end
      end
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 44
        Width = 640
        Height = 592
        Align = alClient
        TabOrder = 1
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
    OnStep = FlowRunnerStep
    OnDecision = FlowRunnerDecision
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
    OnFieldsToElement = PeopleAdapterFieldsToElement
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
