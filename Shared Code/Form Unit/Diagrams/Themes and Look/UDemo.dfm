inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Themes and Look'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1100
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Diagrams'
      end
      inherited DemoTitle: TLabel
        Caption = 'Themes and Look'
      end
      inherited DemoDescription: TLabel
        Caption = 'The same diagram in the classic and the modern look; shapes with a color of their own keep it.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object LookCaption: TLabel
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
      Caption = 'Look'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LookCombo: TComboBox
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
        'Both, side by side'
        'Classic'
        'Modern')
      TabOrder = 1
      OnChange = LookComboChange
    end
    object ColorsCaption: TLabel
      Left = 14
      Top = 84
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Colors'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OwnColorRow: TPanel
      Left = 14
      Top = 112
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OwnColorCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OwnColorChange
      end
      object OwnColorLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'One shape keeps its own color'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      Width = 804
      Height = 120
      inherited CodeText: TLabel
        Caption =
          'ThemeManager.Theme := ''Fluent Light'';'#13#10 +
          'Blox.Look := lkModern;'#13#10 +
          'Shape.FillColor := gcGold; // stays under every theme'#13#10 +
          'Shape.TextColor := gcMidnightblue;'
      end
    end
    object ClassicBox: TPanel
      Left = 0
      Top = 0
      Width = 396
      Height = 484
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      ShowCaption = False
      object ClassicCaption: TLabel
        Left = 0
        Top = 0
        Width = 396
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        AutoSize = False
        Caption = 'Classic'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ClassicBlox: TTMSFNCBloxControl
        Left = 0
        Top = 30
        Width = 396
        Height = 454
        Align = alClient
        TabOrder = 1
        Look = lkClassic
        LeftRuler.Visible = False
        SnapGrid.Visible = False
        TopRuler.Visible = False
        OnAfterUndo = BloxUndoRedo
        OnAfterRedo = BloxUndoRedo
      end
    end
    object ModernBox: TPanel
      Left = 408
      Top = 0
      Width = 396
      Height = 484
      Align = alClient
      ShowCaption = False
      object ModernCaption: TLabel
        Left = 0
        Top = 0
        Width = 396
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        AutoSize = False
        Caption = 'Modern'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ModernBlox: TTMSFNCBloxControl
        Left = 0
        Top = 30
        Width = 396
        Height = 454
        Align = alClient
        TabOrder = 1
        Look = lkModern
        LeftRuler.Visible = False
        SnapGrid.Visible = False
        TopRuler.Visible = False
        OnAfterUndo = BloxUndoRedo
        OnAfterRedo = BloxUndoRedo
      end
    end
  end
end
