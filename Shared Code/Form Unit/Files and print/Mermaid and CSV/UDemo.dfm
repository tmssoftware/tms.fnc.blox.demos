inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Mermaid and CSV'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Files and print'
      end
      inherited DemoTitle: TLabel
        Caption = 'Mermaid and CSV'
      end
      inherited DemoDescription: TLabel
        Caption = 'Make a diagram from Mermaid or CSV text, and get the text from the diagram.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object FormatCaption: TLabel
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
      Caption = 'Text format'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FormatCombo: TComboBox
      Left = 14
      Top = 40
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
        'Mermaid'
        'CSV')
      TabOrder = 1
      OnChange = FormatComboChange
    end
    object DiagramButton: TButton
      Left = 14
      Top = 84
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Diagram from the text'
      TabOrder = 2
      OnClick = DiagramButtonClick
    end
    object TextButton: TButton
      Left = 14
      Top = 124
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Text from the diagram'
      TabOrder = 3
      OnClick = TextButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Converter := TTMSFNCBloxTextConverter.Create(Blox);'#13#10'Converter.LoadFromMermaid(SourceMemo.Text);'#13#10'SourceMemo.Text := Converter.SaveToCSV;'
      end
    end
    object SourceMemo: TMemo
      Left = 0
      Top = 0
      Width = 320
      Height = 504
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      Font.Height = -12
      Font.Name = 'Consolas'
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 1
      ReadOnly = False
    end
    object Blox: TTMSFNCBloxControl
      Left = 332
      Top = 0
      Width = 572
      Height = 504
      Align = alClient
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
    end
  end
end
