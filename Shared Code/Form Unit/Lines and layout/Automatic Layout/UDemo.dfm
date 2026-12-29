inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Automatic Layout'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Lines and layout'
      end
      inherited DemoTitle: TLabel
        Caption = 'Automatic Layout'
      end
      inherited DemoDescription: TLabel
        Caption = 'One call places the shapes: as a tree, in layers or as an organization chart.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object KindLabel: TLabel
      Left = 14
      Top = 14
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Layout'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object KindCombo: TComboBox
      Left = 14
      Top = 38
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
        'Tree'
        'Layers'
        'Organization chart')
      TabOrder = 1
      OnChange = SettingChange
    end
    object DirectionLabel: TLabel
      Left = 14
      Top = 78
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Direction'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object DirectionCombo: TComboBox
      Left = 14
      Top = 102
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
        'Down'
        'Right'
        'Up'
        'Left')
      TabOrder = 3
      OnChange = SettingChange
    end
    object SpacingLabels: TPanel
      Left = 14
      Top = 142
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LevelLabel: TLabel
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
        Caption = 'Between levels'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ShapeLabel: TLabel
        Left = 120
        Top = 0
        Width = 112
        Height = 20
        Align = alClient
        AutoSize = False
        Caption = 'Between shapes'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
    end
    object SpacingRow: TPanel
      Left = 14
      Top = 166
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LevelCombo: TComboBox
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
        Style = csDropDownList
        ItemIndex = 1
        Items.Strings = (
          '30'
          '50'
          '80')
        TabOrder = 0
        OnChange = SettingChange
      end
      object ShapeCombo: TComboBox
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Style = csDropDownList
        ItemIndex = 1
        Items.Strings = (
          '10'
          '20'
          '40')
        TabOrder = 1
        OnChange = SettingChange
      end
    end
    object RouteRow: TPanel
      Left = 14
      Top = 210
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object RouteCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = SettingChange
      end
      object RouteLabel: TLabel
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
        Caption = 'Route the lines after it'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object LayoutButtons: TPanel
      Left = 14
      Top = 246
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object MixButton: TButton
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
        Caption = 'Mix up'
        TabOrder = 0
        OnClick = MixButtonClick
      end
      object LayoutButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Lay out'
        TabOrder = 1
        OnClick = LayoutButtonClick
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Blox.Layout.Kind := blkTree;'#13#10'Blox.Layout.Direction := ldDown;'#13#10'Blox.Layout.RouteAfterLayout := True;'#13#10'Blox.ApplyLayout;'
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
    end
  end
end
