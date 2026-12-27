inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Navigator'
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
        Caption = 'Navigator'
      end
      inherited DemoDescription: TLabel
        Caption = 'A small picture of the whole diagram: drag its frame to move, zoom and the frame follows.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object ZoomCaption: TLabel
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
      Caption = 'Zoom'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ZoomRow: TPanel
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
      ShowCaption = False
      object ZoomOutButton: TButton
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
        Caption = '-'
        TabOrder = 0
        OnClick = ZoomOutButtonClick
      end
      object ActualSizeButton: TButton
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
        Caption = '100 %'
        TabOrder = 1
        OnClick = ActualSizeButtonClick
      end
      object ZoomInButton: TButton
        Left = 160
        Top = 0
        Width = 72
        Height = 32
        Align = alClient
        Caption = '+'
        TabOrder = 2
        OnClick = ZoomInButtonClick
      end
    end
    object FitButton: TButton
      Left = 14
      Top = 80
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Fit the diagram'
      TabOrder = 2
      OnClick = FitButtonClick
    end
    object OverviewCaption: TLabel
      Left = 14
      Top = 124
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Overview'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OverviewRow: TPanel
      Left = 14
      Top = 152
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OverviewCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OverviewCheckChange
      end
      object OverviewLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Show the overview'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object PositionCaption: TLabel
      Left = 14
      Top = 190
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Position'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PositionCombo: TComboBox
      Left = 14
      Top = 216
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
        'Right below'
        'Left below'
        'Right above'
        'Left above')
      TabOrder = 6
      OnChange = PositionComboChange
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
          'Navigator.BloxControl := Blox; // or in the Object Inspector'#13#10 +
          'Blox.Zoom := 1.25;'#13#10 +
          'Blox.Presenter.ZoomToFit;'
      end
    end
    object DiagramBox: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      ShowCaption = False
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 0
        Width = 804
        Height = 484
        Align = alClient
        TabOrder = 0
        Look = lkModern
        LeftRuler.Visible = False
        SnapGrid.Visible = False
        TopRuler.Visible = False
        OnZoomChanged = BloxZoomChanged
      end
      object Navigator: TTMSFNCBloxNavigator
        Left = 520
        Top = 340
        Width = 260
        Height = 120
        Align = alNone
        TabOrder = 1
        BloxControl = Blox
        Look = lkModern
      end
    end
  end
end
