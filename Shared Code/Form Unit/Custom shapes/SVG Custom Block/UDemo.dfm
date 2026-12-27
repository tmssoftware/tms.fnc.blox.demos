inherited Form1: TForm1
  Caption = 'TMS FNC Blox - SVG Custom Block'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Custom shapes'
      end
      inherited DemoTitle: TLabel
        Caption = 'SVG Custom Block'
      end
      inherited DemoDescription: TLabel
        Caption = 'An SVG picture as a shape, with its own proportions and link points.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object PanelsCaption: TLabel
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
      Caption = 'Panels'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PanelsRow: TPanel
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
      object RemoveButton: TButton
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
        Caption = 'Remove'
        TabOrder = 0
        OnClick = RemoveButtonClick
      end
      object AddButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Add'
        TabOrder = 1
        OnClick = AddButtonClick
      end
    end
    object RatioRow: TPanel
      Left = 14
      Top = 84
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object RatioCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = SetProportions
      end
      object RatioLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Keep the proportions'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = RatioLabelClick
      end
    end
    object PowerNote: TLabel
      Left = 14
      Top = 120
      Width = 232
      Height = 40
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'The converter shows the power of all panels.'
      Font.Height = -13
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
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      TabOrder = 0
      Look = lkModern
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      OnRegisterElements = BloxRegisterElements
      OnElementInsert = BloxElementsChange
      OnElementRemove = BloxElementsChange
      OnModified = BloxModified
      OnAfterUndo = SetProportions
      OnAfterRedo = SetProportions
    end
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = '// TSolarPanelBlock.Create'#13#10'Restrictions := [crKeepRatio];'#13#10'Picture.LoadFromFile(DemoFile(''solar-panel.svg''));'#13#10'LinkPoints.AddLink(w / 2, h * PanelBottom, aoDown);'
      end
    end
  end
end
