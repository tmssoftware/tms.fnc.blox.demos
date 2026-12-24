inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Navigator'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Diagrams'
      end
      inherited DemoTitle: TLabel
        Caption = 'Navigator'
      end
      inherited DemoDescription: TLabel
        Caption = 'An overview of a diagram larger than the window: drag the frame to move, zoom and the frame follows'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object ViewCaption: TLabel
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
      Caption = 'Zoom'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ZoomRow: TPanel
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
      ShowCaption = False
      object ZoomOutButton: TButton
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
        Caption = 'Zoom out'
        TabOrder = 0
        OnClick = ZoomOutButtonClick
      end
      object ZoomInButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Zoom in'
        TabOrder = 1
        OnClick = ZoomInButtonClick
      end
    end
    object FitRow: TPanel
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
      ShowCaption = False
      object ZoomFitButton: TButton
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
        Caption = 'Fit'
        TabOrder = 0
        OnClick = ZoomFitButtonClick
      end
      object ActualSizeButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = '100 %'
        TabOrder = 1
        OnClick = ActualSizeButtonClick
      end
    end
    object ViewNote: TLabel
      Left = 14
      Top = 120
      Width = 232
      Height = 53
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Drag the frame in the overview, or click in it, to move the diagram. The wheel with Ctrl zooms too.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object DiagramCaption: TLabel
      Left = 14
      Top = 191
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
    object DiagramRow: TPanel
      Left = 14
      Top = 219
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object RebuildButton: TButton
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
        Caption = 'Build again'
        TabOrder = 0
        OnClick = RebuildButtonClick
      end
      object ClearButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Clear'
        TabOrder = 1
        OnClick = ClearButtonClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    object OverviewCard: TPanel
      Left = 0
      Top = 0
      Width = 260
      Height = 636
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      ShowCaption = False
      object OverviewTitle: TLabel
        Left = 12
        Top = 8
        Width = 236
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Overview'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Navigator: TTMSFNCBloxNavigator
        Left = 8
        Top = 36
        Width = 244
        Height = 180
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 6
        Margins.Right = 8
        Margins.Bottom = 0
        TabOrder = 1
        BloxControl = Blox
      end
      object LibraryTitle: TLabel
        Left = 12
        Top = 224
        Width = 236
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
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
      object Selector: TTMSFNCBloxSelector
        Left = 8
        Top = 252
        Width = 244
        Height = 376
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 6
        Margins.Right = 8
        Margins.Bottom = 8
        TabOrder = 3
        Look = lkModern
        BloxControl = Blox
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 272
      Top = 0
      Width = 632
      Height = 636
      Align = alClient
      TabOrder = 1
      Look = lkModern
    end
  end
end
