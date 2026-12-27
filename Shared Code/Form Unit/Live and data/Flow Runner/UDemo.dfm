inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Flow Runner'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Live and data'
      end
      inherited DemoTitle: TLabel
        Caption = 'Flow Runner'
      end
      inherited DemoDescription: TLabel
        Caption = 'Walk a flowchart step by step and choose the way at a decision.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object RunRow: TPanel
      Left = 14
      Top = 14
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object RunButton: TButton
        Left = 0
        Top = 0
        Width = 73
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Caption = 'Run'
        TabOrder = 0
        OnClick = RunButtonClick
      end
      object StepButton: TButton
        Left = 79
        Top = 0
        Width = 73
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Caption = 'Step'
        TabOrder = 1
        OnClick = StepButtonClick
      end
      object ResetButton: TButton
        Left = 158
        Top = 0
        Width = 74
        Height = 32
        Align = alClient
        Caption = 'Reset'
        TabOrder = 2
        OnClick = ResetButtonClick
      end
    end
    object DecisionCaption: TLabel
      Left = 14
      Top = 58
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Approved?'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AnswerRow: TPanel
      Left = 14
      Top = 84
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object YesButton: TButton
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
        Caption = 'Yes'
        TabOrder = 0
        Enabled = False
        OnClick = AnswerButtonClick
      end
      object NoButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'No'
        TabOrder = 1
        Enabled = False
        OnClick = AnswerButtonClick
      end
    end
    object SpeedCaption: TLabel
      Left = 14
      Top = 128
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Speed'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SpeedCombo: TComboBox
      Left = 14
      Top = 154
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 1
      Items.Strings = (
        'Half a second'
        '1 second'
        '2 seconds')
      TabOrder = 4
      OnChange = SpeedComboChange
    end
    object VisitedRow: TPanel
      Left = 14
      Top = 198
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object VisitedCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = VisitedCheckChange
      end
      object VisitedLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Mark the visited steps'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = VisitedLabelClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      TabOrder = 0
      Look = lkModern
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
    end
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'FlowRunner.Interval := 1000;'#13#10'FlowRunner.Run;'#13#10'// the event OnDecision: the text of the line to follow'#13#10'AAnswer := FAnswer;'
      end
    end
  end
  object FlowRunner: TTMSFNCBloxFlowRunner
    BloxControl = Blox
    OnStep = FlowRunnerStep
    OnDecision = FlowRunnerDecision
    OnError = FlowRunnerError
    OnFinish = FlowRunnerFinish
    Left = 112
    Top = 640
  end
end
