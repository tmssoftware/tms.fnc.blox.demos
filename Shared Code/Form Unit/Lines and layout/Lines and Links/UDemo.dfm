inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Lines and Links'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Lines and layout'
      end
      inherited DemoTitle: TLabel
        Caption = 'Lines and Links'
      end
      inherited DemoDescription: TLabel
        Caption = 'Where a line may start and end, how it runs, and the texts at its ends.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object LineCaption: TLabel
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
      Caption = 'Selected line'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RouteLabel: TLabel
      Left = 14
      Top = 44
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Route'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RouteCombo: TComboBox
      Left = 14
      Top = 68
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
        'Around the shapes'
        'Right angles'
        'Straight'
        'Curved')
      TabOrder = 2
      OnChange = LineChange
    end
    object ArrowLabel: TLabel
      Left = 14
      Top = 108
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Arrow'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ArrowCombo: TComboBox
      Left = 14
      Top = 132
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
        'Solid'
        'Open'
        'Diamond'
        'None')
      TabOrder = 4
      OnChange = LineChange
    end
    object TextLabels: TPanel
      Left = 14
      Top = 172
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object StartLabel: TLabel
        Left = 0
        Top = 0
        Width = 112
        Height = 20
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Start text'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object EndLabel: TLabel
        Left = 120
        Top = 0
        Width = 112
        Height = 20
        Align = alClient
        AutoSize = False
        Caption = 'End text'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
    end
    object TextRow: TPanel
      Left = 14
      Top = 196
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object StartEdit: TEdit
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
        Text = 'plus'
        TabOrder = 0
        OnChange = LineChange
      end
      object EndEdit: TEdit
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Text = 'in'
        TabOrder = 1
        OnChange = LineChange
      end
    end
    object RulesCaption: TLabel
      Left = 14
      Top = 240
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Rules'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OutputRow: TPanel
      Left = 14
      Top = 270
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OutputCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = RuleChange
      end
      object OutputLabel: TLabel
        Left = 28
        Top = 0
        Width = 204
        Height = 24
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'An output only starts a line'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object EndsRow: TPanel
      Left = 14
      Top = 302
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object EndsCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = RuleChange
      end
      object EndsLabel: TLabel
        Left = 28
        Top = 0
        Width = 204
        Height = 24
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Lines need both ends'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object RuleNote: TLabel
      Left = 14
      Top = 334
      Width = 232
      Height = 40
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'A line starts at a filled point and ends at an open one.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Line.Routing := lrOrthogonal;'#13#10'Line.StartLabel := ''plus'';'#13#10'Line.RequiresConnections := True;'#13#10'Shape.LinkPoints[0].LinkConstraint := lcTargetOnly;'
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      TabOrder = 1
      Look = lkModern
      SnapGrid.Active = False
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      OnRegisterElements = BloxRegisterElements
      OnElementInsert = BloxElementInsert
      OnElementPainted = BloxElementPainted
      OnSelectionChange = BloxSelectionChange
      OnAfterUndo = BloxSelectionChange
      OnAfterRedo = BloxSelectionChange
    end
  end
end
