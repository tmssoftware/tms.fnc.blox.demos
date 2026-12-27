inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Ask AI'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Editor'
      end
      inherited DemoTitle: TLabel
        Caption = 'Ask AI'
      end
      inherited DemoDescription: TLabel
        Caption = 'The AI functions of a diagram: explain it, tidy it up, and see a change before it is made'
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
    inherited LastActionPanel: TPanel
      Width = 232
      Height = 64
      Visible = False
    end
    object SettingsScroll: TScrollBox
      Left = 0
      Top = 0
      Width = 300
      Height = 636
      Align = alClient
      BorderStyle = bsNone
      object ReadTitle: TLabel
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
        Caption = 'Explain and tidy'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ReadNote: TLabel
        Left = 14
        Top = 40
        Width = 272
        Height = 50
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Reads the steps, branches, loops and dead ends, or lays the diagram out. No AI model is needed.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
      object ReadButtons: TPanel
        Left = 14
        Top = 98
        Width = 272
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ExplainButton: TButton
          Left = 0
          Top = 0
          Width = 132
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
          Left = 140
          Top = 0
          Width = 132
          Height = 32
          Align = alClient
          Caption = 'Tidy up'
          TabOrder = 1
          OnClick = TidyButtonClick
        end
      end
      object ChangeTitle: TLabel
        Left = 14
        Top = 154
        Width = 272
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 24
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Prepared changes'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ChangeNote: TLabel
        Left = 14
        Top = 180
        Width = 272
        Height = 34
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The steps an AI model answers with, ready made: see the proposal without a model.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
      object ConnectButton: TButton
        Left = 14
        Top = 222
        Width = 272
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Connect the dead end'
        TabOrder = 5
        OnClick = ConnectButtonClick
      end
      object TestButton: TButton
        Left = 14
        Top = 262
        Width = 272
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Add a test after the fix'
        TabOrder = 6
        OnClick = TestButtonClick
      end
      object QuestionButton: TButton
        Left = 14
        Top = 302
        Width = 272
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Rename and colour the question'
        TabOrder = 7
        OnClick = QuestionButtonClick
      end
      object AskTitle: TLabel
        Left = 14
        Top = 358
        Width = 272
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 24
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'In your own words'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object AskNote: TLabel
        Left = 14
        Top = 384
        Width = 272
        Height = 34
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'For the application with an AI service: see the README for the two steps.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
      object AskEdit: TEdit
        Left = 14
        Top = 426
        Width = 272
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Send a survey after closing the ticket'
        TabOrder = 10
      end
      object AskButton: TButton
        Left = 14
        Top = 466
        Width = 272
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Ask'
        TabOrder = 11
        OnClick = AskButtonClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 864
    Height = 636
    object AnswerCard: TPanel
      Left = 0
      Top = 0
      Width = 252
      Height = 636
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      ShowCaption = False
      object AnswerTitle: TLabel
        Left = 14
        Top = 14
        Width = 224
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Answer'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object DecideButtons: TPanel
        Left = 14
        Top = 46
        Width = 224
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 10
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object AcceptButton: TButton
          Left = 0
          Top = 0
          Width = 108
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Caption = 'Accept'
          TabOrder = 0
          Enabled = False
          OnClick = AcceptButtonClick
        end
        object SkipButton: TButton
          Left = 116
          Top = 0
          Width = 108
          Height = 32
          Align = alClient
          Caption = 'Skip'
          TabOrder = 1
          Enabled = False
          OnClick = SkipButtonClick
        end
      end
      object CompareButton: TButton
        Left = 14
        Top = 86
        Width = 224
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        Caption = 'Show before'
        TabOrder = 2
        Enabled = False
        OnClick = CompareButtonClick
      end
      object AnswerText: TLabel
        Left = 14
        Top = 132
        Width = 224
        Height = 490
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 14
        AutoSize = False
        Caption = 'Explain the diagram, or choose a change: it is shown in the diagram first, and nothing is changed until you accept it.'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
    object DiagramBox: TPanel
      Left = 264
      Top = 0
      Width = 600
      Height = 636
      Align = alClient
      ShowCaption = False
      object DiagramHeader: TPanel
        Left = 0
        Top = 0
        Width = 600
        Height = 40
        Align = alTop
        ShowCaption = False
        object EditButton: TButton
          Left = 520
          Top = 4
          Width = 80
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 4
          Hint = 'Opens this diagram in the diagram editor, with its own Ask AI pane'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Edit'
          TabOrder = 0
          OnClick = EditButtonClick
        end
        object ResetButton: TButton
          Left = 432
          Top = 4
          Width = 80
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 4
          Caption = 'Reset'
          TabOrder = 1
          OnClick = ResetButtonClick
        end
        object UndoButton: TButton
          Left = 344
          Top = 4
          Width = 80
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 4
          Hint = 'Takes the last AI change back'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Undo'
          TabOrder = 2
          Enabled = False
          OnClick = UndoButtonClick
        end
        object DiagramTitle: TLabel
          Left = 0
          Top = 0
          Width = 336
          Height = 40
          Align = alClient
          AutoSize = False
          Caption = 'Support ticket'
          Font.Height = -16
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 40
        Width = 600
        Height = 596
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
  object DiagramAI: TTMSFNCBloxAI
    Enabled = True
    Target = Blox
    ApplyMode = acamPropose
    Editor = BloxEditor
    OnStatusChanged = DiagramAIStatusChanged
    Left = 1040
    Top = 640
  end
end
