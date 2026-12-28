inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Large Diagram'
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
        Caption = 'Large Diagram'
      end
      inherited DemoDescription: TLabel
        Caption = 'Thousands of shapes made in code, saved and drawn faster.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object CountCaption: TLabel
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
      Caption = 'Shapes'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object CountCombo: TComboBox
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
      ItemIndex = 1
      Items.Strings = (
        '1000'
        '5000')
      TabOrder = 1
    end
    object MakeButton: TButton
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
      Caption = 'Make the diagram'
      TabOrder = 2
      OnClick = MakeButtonClick
    end
    object CompactRow: TPanel
      Left = 14
      Top = 132
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object CompactCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object CompactLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Compact files'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object SimplifyRow: TPanel
      Left = 14
      Top = 164
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object SimplifyCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object SimplifyLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Simple small shapes'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object SaveButton: TButton
      Left = 14
      Top = 200
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Save and load it'
      TabOrder = 5
      OnClick = SaveButtonClick
    end
    object MeasureCaption: TLabel
      Left = 14
      Top = 244
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Measured'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object MeasureLabel: TLabel
      Left = 14
      Top = 270
      Width = 232
      Height = 88
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = ''
      Font.Height = -13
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
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Blox.CompactFiles := True;'#13#10'Blox.Interaction.SimplifySmallShapes := True;'#13#10'Blox.SaveToStream(Stream);'
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 904
      Height = 504
      Align = alClient
      TabOrder = 1
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
    end
  end
end
