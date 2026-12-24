inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Flowchart'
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
        Caption = 'Flowchart'
      end
      inherited DemoDescription: TLabel
        Caption = 'A flowchart built in code: blocks, lines with text, its own colours or the colours of the theme'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object ColorsCaption: TLabel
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
      Caption = 'Colours'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ColorsCombo: TComboBox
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
      Hint = 'Own colours: fill, outline and text set on every shape'
      ParentShowHint = False
      ShowHint = True
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 2
      Items.Strings = (
        'Own colours'
        'Theme colours')
      OnChange = ColorsComboChange
    end
    object ViewCaption: TLabel
      Left = 14
      Top = 92
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'View'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ViewRow: TPanel
      Left = 14
      Top = 120
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object FitButton: TButton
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
        OnClick = FitButtonClick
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
    object LibraryCombo: TComboBox
      Left = 14
      Top = 160
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 5
      Items.Strings = (
        'Show the shape library'
        'Hide the shape library')
      OnChange = LibraryComboChange
    end
    object ExportCaption: TLabel
      Left = 14
      Top = 210
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Export'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SaveImageButton: TButton
      Left = 14
      Top = 238
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Hint = 'Saves the diagram as a PNG image in your documents folder'
      ParentShowHint = False
      ShowHint = True
      Caption = 'Save as image'
      TabOrder = 7
      OnClick = SaveImageButtonClick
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
    end
  end
end
