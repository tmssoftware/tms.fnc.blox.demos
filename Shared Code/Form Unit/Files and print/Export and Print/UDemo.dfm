inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Export and Print'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Files and print'
      end
      inherited DemoTitle: TLabel
        Caption = 'Export and Print'
      end
      inherited DemoDescription: TLabel
        Caption = 'The diagram as PDF, SVG or PNG, on one page or spread over more pages.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object PaperCaption: TLabel
      Left = 14
      Top = 10
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Paper'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PaperCombo: TComboBox
      Left = 14
      Top = 36
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      Items.Strings = (
        'A4'
        'A3'
        'Letter')
      TabOrder = 1
      OnChange = PaperChange
    end
    object DirectionCaption: TLabel
      Left = 14
      Top = 80
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Direction'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object DirectionCombo: TComboBox
      Left = 14
      Top = 106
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
        'Portrait'
        'Landscape')
      TabOrder = 3
      OnChange = PaperChange
    end
    object SizeCaption: TLabel
      Left = 14
      Top = 150
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Size'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SizeCombo: TComboBox
      Left = 14
      Top = 176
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
        'One page'
        'More pages')
      TabOrder = 5
      OnChange = PaperChange
    end
    object MarginCaption: TLabel
      Left = 14
      Top = 220
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Margin'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object MarginCombo: TComboBox
      Left = 14
      Top = 246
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
        'None'
        '10 mm'
        '20 mm')
      TabOrder = 7
      OnChange = PaperChange
    end
    object SaveButtons: TPanel
      Left = 14
      Top = 294
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object PDFButton: TButton
        Left = 0
        Top = 0
        Width = 72
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'PDF'
        TabOrder = 0
        OnClick = PDFButtonClick
      end
      object SVGButton: TButton
        Left = 80
        Top = 0
        Width = 72
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'SVG'
        TabOrder = 1
        OnClick = SVGButtonClick
      end
      object PNGButton: TButton
        Left = 160
        Top = 0
        Width = 72
        Height = 32
        Align = alClient
        Caption = 'PNG'
        TabOrder = 2
        OnClick = PNGButtonClick
      end
    end
    object PrintButton: TButton
      Left = 14
      Top = 334
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Print...'
      TabOrder = 9
      OnClick = PrintButtonClick
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Blox.ExportOptions.PageSize := psA4;'#13#10'Blox.ExportOptions.PageOrientation := poLandscape;'#13#10'Blox.ExportOptions.Scaling := besTiles;'#13#10'Blox.SaveToPDF(''orders.pdf'');'
      end
    end
    object PreviewCard: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      ShowCaption = False
      object PagesLabel: TLabel
        Left = 14
        Top = 450
        Width = 776
        Height = 24
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 10
        AutoSize = False
        Caption = ''
        Alignment = taCenter
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Preview: TPaintBox
        Left = 14
        Top = 14
        Width = 776
        Height = 430
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 6
        OnPaint = PreviewPaint
      end
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 0
        Width = 804
        Height = 450
        Align = alClient
        TabOrder = 2
        Visible = False
        ExportOptions.Scale = 3.200000000000000000
      end
    end
  end
end
