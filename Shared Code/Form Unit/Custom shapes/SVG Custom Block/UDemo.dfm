inherited Form1: TForm1
  Caption = 'TMS FNC Blox - SVG Custom Block'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Custom shapes'
      end
      inherited DemoTitle: TLabel
        Caption = 'SVG Custom Block'
      end
      inherited DemoDescription: TLabel
        Caption = 'A solar field of blocks that show an SVG picture: panels cabled to a converter that adds up their power'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object FieldCaption: TLabel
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
      Caption = 'Solar field'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FieldRow: TPanel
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
      object AddPanelButton: TButton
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
        Caption = 'Add a panel'
        TabOrder = 0
        OnClick = AddPanelButtonClick
      end
      object RemovePanelButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Remove one'
        TabOrder = 1
        OnClick = RemovePanelButtonClick
      end
    end
    object FieldNote: TLabel
      Left = 14
      Top = 80
      Width = 232
      Height = 70
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'The panel and the converter are in the shape library under "Solar energy": each shows its SVG picture and keeps its proportions.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  inherited DemoContent: TPanel
    Width = 904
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
      object Selector: TTMSFNCBloxSelector
        Left = 8
        Top = 36
        Width = 216
        Height = 592
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 6
        Margins.Right = 8
        Margins.Bottom = 8
        TabOrder = 1
        Look = lkModern
        BloxControl = Blox
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 244
      Top = 0
      Width = 660
      Height = 636
      Align = alClient
      TabOrder = 1
      Look = lkModern
      OnRegisterElements = BloxRegisterElements
    end
  end
end
