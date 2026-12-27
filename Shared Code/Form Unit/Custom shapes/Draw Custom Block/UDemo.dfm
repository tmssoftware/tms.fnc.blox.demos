inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Draw Custom Block'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Custom shapes'
      end
      inherited DemoTitle: TLabel
        Caption = 'Draw Custom Block'
      end
      inherited DemoDescription: TLabel
        Caption = 'A shape of your own: draw its outline and set its link points.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object GateCaption: TLabel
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
      Caption = 'Add a gate'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AndButton: TButton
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
      Caption = 'AND'
      TabOrder = 1
      OnClick = GateButtonClick
    end
    object OrButton: TButton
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
      Caption = 'OR'
      TabOrder = 2
      OnClick = GateButtonClick
    end
    object NotButton: TButton
      Left = 14
      Top = 120
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'NOT'
      TabOrder = 3
      OnClick = GateButtonClick
    end
    object LinkNote: TLabel
      Left = 14
      Top = 164
      Width = 232
      Height = 56
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Point at a gate to see its link points, and drag from one to another gate to draw a wire.'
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
    end
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = '// TAndGateBlock.GetBlockPath: the outline, part by part'#13#10'APath.AddLine(w / 4, h, w / 4, 0);'#13#10'APath.AddLine(w / 4, 0, w / 2, 0);'#13#10'APath.AddArc(w / 4, 0, w / 2, h, 270, 180);'
      end
    end
  end
end
