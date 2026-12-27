inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Approval Workflow'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Applications'
      end
      inherited DemoTitle: TLabel
        Caption = 'Approval Workflow'
      end
      inherited DemoDescription: TLabel
        Caption = 'The flow runner walks a flowchart: data answers some decisions, a person the others'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Left = 12
    Top = 72
    Width = 260
    Height = 636
    Align = alLeft
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 12
    object RequestCaption: TLabel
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
      Caption = 'The request (answers the grey decisions)'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AmountCombo: TComboBox
      Left = 14
      Top = 42
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 1
      TabOrder = 1
      Items.Strings = (
        'Amount: '#8364' 300'
        'Amount: '#8364' 1,200')
    end
    object BudgetCombo: TComboBox
      Left = 14
      Top = 82
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 1
      TabOrder = 2
      Items.Strings = (
        'Budget available'
        'Budget used up')
    end
    object PersonCaption: TLabel
      Left = 14
      Top = 132
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'A person decides (coloured steps)'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object WaitText: TLabel
      Left = 14
      Top = 160
      Width = 232
      Height = 36
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Run the flow: it stops at a coloured step and waits for one of these buttons.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object ApproveButton: TButton
      Left = 14
      Top = 204
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Approve'
      TabOrder = 5
      Enabled = False
      OnClick = AnswerButtonClick
    end
    object ReturnButton: TButton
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
      Caption = 'Return for changes'
      TabOrder = 6
      Enabled = False
      OnClick = AnswerButtonClick
    end
    object RejectButton: TButton
      Left = 14
      Top = 284
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Reject'
      TabOrder = 7
      Enabled = False
      OnClick = AnswerButtonClick
    end
    object ViewCaption: TLabel
      Left = 14
      Top = 334
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Flow runner'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PathCombo: TComboBox
      Left = 14
      Top = 362
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Hint = 'TTMSFNCBloxFlowRunner.ShowVisited'
      ParentShowHint = False
      ShowHint = True
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 9
      Items.Strings = (
        'Show the visited path'
        'Only the active step')
      OnChange = PathComboChange
    end
    object SpeedCombo: TComboBox
      Left = 14
      Top = 402
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Hint = 'TTMSFNCBloxFlowRunner.Interval'
      ParentShowHint = False
      ShowHint = True
      Style = csDropDownList
      ItemIndex = 1
      TabOrder = 10
      Items.Strings = (
        'A step every 0.3 s'
        'A step every 0.8 s'
        'A step every 2 s')
      OnChange = SpeedComboChange
    end
  end
  inherited DemoContent: TPanel
    Left = 284
    Top = 72
    Width = 904
    Height = 636
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 12
    object RunBar: TPanel
      Left = 0
      Top = 0
      Width = 904
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      ShowCaption = False
      object RunButton: TButton
        Left = 0
        Top = 0
        Width = 96
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = 'Walks the flow on a timer; Pause stops it where it is'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Run'
        TabOrder = 0
        OnClick = RunButtonClick
      end
      object StepButton: TButton
        Left = 104
        Top = 0
        Width = 96
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = 'One step of the flow'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Step'
        TabOrder = 1
        OnClick = StepButtonClick
      end
      object ResetButton: TButton
        Left = 208
        Top = 0
        Width = 96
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
        TabOrder = 2
        OnClick = ResetButtonClick
      end
      object EditorButton: TButton
        Left = 744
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
      Width = 904
      Height = 592
      Align = alClient
      TabOrder = 1
      LeftRuler.Visible = False
      TopRuler.Visible = False
      Look = lkModern
      SnapGrid.Visible = False
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
  object FlowRunner: TTMSFNCBloxFlowRunner
    BloxControl = Blox
    Interval = 800
    OnStep = FlowRunnerStep
    OnDecision = FlowRunnerDecision
    OnError = FlowRunnerError
    OnFinish = FlowRunnerFinish
    Left = 1040
    Top = 640
  end
end
