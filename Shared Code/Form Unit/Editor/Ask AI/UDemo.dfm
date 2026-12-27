inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Ask AI'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Editor'
      end
      inherited DemoTitle: TLabel
        Caption = 'Ask AI'
      end
      inherited DemoDescription: TLabel
        Caption = 'Explain a diagram, tidy it up, or accept a proposed change; one Undo takes it back.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object ExplainButton: TButton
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
      Caption = 'Explain'
      TabOrder = 0
      OnClick = ExplainButtonClick
    end
    object TidyButton: TButton
      Left = 14
      Top = 54
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Tidy up'
      TabOrder = 1
      OnClick = TidyButtonClick
    end
    object ChangeCaption: TLabel
      Left = 14
      Top = 98
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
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
    object ConnectButton: TButton
      Left = 14
      Top = 124
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Connect the dead end'
      TabOrder = 3
      OnClick = ConnectButtonClick
    end
    object CheckButton: TButton
      Left = 14
      Top = 164
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Add a check'
      TabOrder = 4
      OnClick = CheckButtonClick
    end
    object UndoButton: TButton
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
      Caption = 'Undo'
      TabOrder = 5
      Enabled = False
      OnClick = UndoButtonClick
    end
    object KeyNote: TLabel
      Left = 14
      Top = 248
      Width = 232
      Height = 40
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Works without a key: the answers are prepared.'
      Font.Height = -13
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'if DiagramAI.ExplainDiagram then'#13#10'  Memo.Text := DiagramAI.Explanation;'
      end
    end
    object AnswerCard: TPanel
      Left = 540
      Top = 0
      Width = 264
      Height = 484
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object AnswerCaption: TLabel
        Left = 14
        Top = 8
        Width = 236
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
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
      object DecideButtons: TPanel
        Left = 14
        Top = 438
        Width = 236
        Height = 32
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 14
        ShowCaption = False
        object AcceptButton: TButton
          Left = 0
          Top = 0
          Width = 114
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
          Left = 122
          Top = 0
          Width = 114
          Height = 32
          Align = alClient
          Caption = 'Skip'
          TabOrder = 1
          Enabled = False
          OnClick = SkipButtonClick
        end
      end
      object AnswerText: TLabel
        Left = 14
        Top = 38
        Width = 236
        Height = 392
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 8
        AutoSize = False
        Caption = 'Explain the diagram, tidy it up, or let a prepared change be proposed.'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 528
      Height = 484
      Align = alClient
      TabOrder = 1
      Look = lkModern
      TopRuler.Visible = False
      LeftRuler.Visible = False
      OnModified = BloxModified
      OnAfterUndo = BloxModified
      OnAfterRedo = BloxModified
    end
  end
  object DiagramAI: TTMSFNCBloxAI
    Enabled = True
    Target = Blox
    ApplyMode = acamPropose
    OnStatusChanged = DiagramAIStatusChanged
    Left = 120
    Top = 640
  end
end
