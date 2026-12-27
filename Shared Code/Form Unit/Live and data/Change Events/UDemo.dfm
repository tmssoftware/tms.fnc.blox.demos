inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Change Events'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Live and data'
      end
      inherited DemoTitle: TLabel
        Caption = 'Change Events'
      end
      inherited DemoDescription: TLabel
        Caption = 'Know when a shape comes or goes and why: by the user, a paste, an undo or a load.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object HistoryRow: TPanel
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
      object UndoButton: TButton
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
        Caption = 'Undo'
        TabOrder = 0
        OnClick = UndoButtonClick
      end
      object RedoButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Redo'
        TabOrder = 1
        OnClick = RedoButtonClick
      end
    end
    object ClipboardRow: TPanel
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
      ShowCaption = False
      object CopyButton: TButton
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
        Caption = 'Copy'
        TabOrder = 0
        OnClick = CopyButtonClick
      end
      object PasteButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Paste'
        TabOrder = 1
        OnClick = PasteButtonClick
      end
    end
    object DeleteButton: TButton
      Left = 14
      Top = 94
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Delete the selection'
      TabOrder = 2
      OnClick = DeleteButtonClick
    end
    object LoadButton: TButton
      Left = 14
      Top = 134
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Load the sample'
      TabOrder = 3
      OnClick = LoadButtonClick
    end
    object KeepRow: TPanel
      Left = 14
      Top = 178
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object KeepCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        TabOrder = 0
        OnClick = KeepStart
      end
      object KeepLabel: TLabel
        Left = 22
        Top = 0
        Width = 210
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Refuse to delete the start'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = KeepLabelClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    object LogCard: TPanel
      Left = 554
      Top = 0
      Width = 250
      Height = 484
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object LogCaption: TLabel
        Left = 14
        Top = 10
        Width = 222
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 10
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'What happened'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object LogList: TListBox
        Left = 8
        Top = 38
        Width = 234
        Height = 438
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 6
        Margins.Right = 8
        Margins.Bottom = 8
        BorderStyle = bsNone
        ItemHeight = 20
        TabOrder = 1
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 542
      Height = 484
      Align = alClient
      TabOrder = 1
      Look = lkModern
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      OnElementInsertReason = BloxElementInsertReason
      OnElementRemoveReason = BloxElementRemoveReason
      OnAfterUndo = KeepStart
      OnAfterRedo = KeepStart
    end
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = '// the event OnElementInsertReason'#13#10'if Reason = eirPaste then'#13#10'  AddLog(''Inserted'', ''paste'', Element);'
      end
    end
  end
end
