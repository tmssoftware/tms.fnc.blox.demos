inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Flowchart'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1100
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Diagrams'
      end
      inherited DemoTitle: TLabel
        Caption = 'Flowchart'
      end
      inherited DemoDescription: TLabel
        Caption = 'Blocks and lines made in code: a line holds on to the link points of its shapes.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object DiagramCaption: TLabel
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
      Caption = 'Diagram'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LibraryRow: TPanel
      Left = 14
      Top = 42
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LibraryCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = LibraryCheckChange
      end
      object LibraryLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Show the shape library'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object ThemeColorsRow: TPanel
      Left = 14
      Top = 74
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ThemeColorsCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = ThemeColorsCheckChange
      end
      object ThemeColorsLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Colors of the theme'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object ZoomCaption: TLabel
      Left = 14
      Top = 112
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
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
    object ZoomCombo: TComboBox
      Left = 14
      Top = 138
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 2
      Items.Strings = (
        'Fit'
        '75 %'
        '100 %'
        '150 %')
      TabOrder = 4
      OnChange = ZoomComboChange
    end
    object BuildButton: TButton
      Left = 14
      Top = 182
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Build it again'
      TabOrder = 5
      OnClick = BuildButtonClick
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
          'Shape := TTMSFNCBloxFlowActionBlock.Create;'#13#10 +
          'Shape.Text := ''Check stock'';'#13#10 +
          'Blox.Blox.Add(Shape);'#13#10 +
          'Line.SourceLinkPoint.AnchorLink := Shape.LinkPoints[3]; // its right side'
      end
    end
    object ShapeLibrary: TTMSFNCBloxSelector
      Left = 0
      Top = 0
      Width = 172
      Height = 484
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      TabOrder = 1
      BloxControl = Blox
      Columns = 2
      Look = lkModern
      Modes = [bsmBlocks]
    end
    object Blox: TTMSFNCBloxControl
      Left = 184
      Top = 0
      Width = 620
      Height = 484
      Align = alClient
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      SnapGrid.Visible = False
      TopRuler.Visible = False
      OnAfterUndo = BloxUndoRedo
      OnAfterRedo = BloxUndoRedo
    end
  end
end
