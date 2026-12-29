inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Network Monitor'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Real-world cases'
      end
      inherited DemoTitle: TLabel
        Caption = 'Network Monitor'
      end
      inherited DemoDescription: TLabel
        Caption = 'Layers, own painting and live status; an alarm leads to its device'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object LayersCaption: TLabel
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
      Caption = 'Layers'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OfficeButton: TButton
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
      Caption = 'Hide Office'
      TabOrder = 1
      Tag = 0
      OnClick = LayerButtonClick
    end
    object WarehouseButton: TButton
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
      Caption = 'Hide Warehouse'
      TabOrder = 2
      Tag = 1
      OnClick = LayerButtonClick
    end
    object ShopButton: TButton
      Left = 14
      Top = 122
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Hide Shop'
      TabOrder = 3
      Tag = 2
      OnClick = LayerButtonClick
    end
    object LiveCaption: TLabel
      Left = 14
      Top = 172
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Live status'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LiveRow: TPanel
      Left = 14
      Top = 200
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LiveButton: TButton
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
        Caption = 'Pause'
        TabOrder = 0
        OnClick = LiveButtonClick
      end
      object ChangeButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Next change'
        TabOrder = 1
        OnClick = ChangeButtonClick
      end
    end
    object LiveNote: TLabel
      Left = 14
      Top = 238
      Width = 232
      Height = 66
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'The dot on a device is its status, the colour of a line is its load: green below 50 %, orange below 80 %, red above.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object EditCaption: TLabel
      Left = 14
      Top = 322
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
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
    object EditButton: TButton
      Left = 14
      Top = 350
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Edit the diagram'
      TabOrder = 8
      OnClick = EditButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Visible = False
    end
    object AlarmCard: TPanel
      Left = 668
      Top = 0
      Width = 236
      Height = 636
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object AlarmCaption: TLabel
        Left = 12
        Top = 8
        Width = 212
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Alarms'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object AlarmNote: TLabel
        Left = 12
        Top = 32
        Width = 212
        Height = 34
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 2
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Click an alarm to select its device.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
      object AlarmList: TListBox
        Left = 8
        Top = 70
        Width = 220
        Height = 558
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 8
        Margins.Bottom = 8
        BorderStyle = bsNone
        ItemHeight = 20
        TabOrder = 2
        OnClick = AlarmListClick
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 656
      Height = 636
      Align = alClient
      TabOrder = 1
      Look = lkModern
      OnElementPainted = BloxElementPainted
      OnRegisterElements = BloxRegisterElements
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      Interaction.AllowPanning = True
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
  object LiveTimer: TTimer
    Interval = 1000
    OnTimer = LiveTimerTimer
    Left = 1040
    Top = 640
  end
end
