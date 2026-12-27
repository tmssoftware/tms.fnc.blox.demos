inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Align and Snap'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Lines and layout'
      end
      inherited DemoTitle: TLabel
        Caption = 'Align and Snap'
      end
      inherited DemoDescription: TLabel
        Caption = 'Line up and spread the selection; guides and a grid help while you drag.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object SelectionCaption: TLabel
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
      Caption = 'Selection'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AlignRow: TPanel
      Left = 14
      Top = 44
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LeftButton: TButton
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
        Caption = 'Left'
        TabOrder = 0
        OnClick = AlignButtonClick
      end
      object CenterButton: TButton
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
        Caption = 'Center'
        TabOrder = 1
        Tag = 1
        OnClick = AlignButtonClick
      end
      object RightButton: TButton
        Left = 160
        Top = 0
        Width = 72
        Height = 32
        Align = alClient
        Caption = 'Right'
        TabOrder = 2
        Tag = 2
        OnClick = AlignButtonClick
      end
    end
    object SpreadButton: TButton
      Left = 14
      Top = 84
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Spread evenly'
      TabOrder = 2
      OnClick = SpreadButtonClick
    end
    object DragCaption: TLabel
      Left = 14
      Top = 128
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'While dragging'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object GuidesRow: TPanel
      Left = 14
      Top = 158
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object GuidesCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = SnapChange
      end
      object GuidesLabel: TLabel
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
        Caption = 'Guides'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object GridRow: TPanel
      Left = 14
      Top = 190
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object GridCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        Checked = True
        TabOrder = 0
        OnClick = SnapChange
      end
      object GridLabel: TLabel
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
        Caption = 'Snap to the grid'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object RulersRow: TPanel
      Left = 14
      Top = 222
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object RulersCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        TabOrder = 0
        OnClick = SnapChange
      end
      object RulersLabel: TLabel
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
        Caption = 'Rulers'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object SizeLabel: TLabel
      Left = 14
      Top = 254
      Width = 232
      Height = 20
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Grid size'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SizeCombo: TComboBox
      Left = 14
      Top = 278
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
        '10'
        '20'
        '40')
      TabOrder = 8
      OnChange = SnapChange
    end
  end
  inherited DemoContent: TPanel
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Blox.Arrange.AlignSelection(aaLeft);'#13#10'Blox.Arrange.DistributeSelection(adVertical);'#13#10'Blox.Interaction.ShowGuides := True;'#13#10'Blox.SnapGrid.Active := True;'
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
      SnapGrid.SizeX = 20.000000000000000000
      SnapGrid.SizeY = 20.000000000000000000
      SnapGrid.SnapToRuler = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      Interaction.ShowGuides = True
    end
  end
end
