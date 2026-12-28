inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Editor Parts'
  ClientHeight = 760
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Editor'
      end
      inherited DemoTitle: TLabel
        Caption = 'Editor Parts'
      end
      inherited DemoDescription: TLabel
        Caption = 'An editor of your own, put together from the parts of the diagram editor.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object GroupCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 10
      Width = 232
      Height = 22
      AutoSize = False
      Caption = 'Your own button'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object GroupText: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 36
      Width = 232
      Height = 40
      AutoSize = False
      Caption = 'Select two or more shapes, then group them.'
      Font.Height = -13
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      WordWrap = True
    end
    object GroupButton: TButton
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 84
      Width = 232
      Height = 32
      TabOrder = 1
      Caption = 'Group selection'
      OnClick = GroupButtonClick
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'CommandBar.BloxControl := Blox;'#13#10'PropertiesPanel.BloxControl := Blox;'#13#10'TTMSFNCBloxCommands.Execute(Blox, becGroup);'
      end
    end
    object CommandBar: TTMSFNCBloxCommandBar
      Align = alTop
      Left = 0
      Top = 0
      Width = 916
      Height = 40
      TabOrder = 0
      BloxControl = Blox
    end
    object Shapes: TTMSFNCBloxSelector
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 8
      Margins.Bottom = 0
      Left = 0
      Top = 40
      Width = 116
      Height = 500
      TabOrder = 1
      BloxControl = Blox
      Columns = 2
      Look = lkModern
      Modes = [bsmBlocks]
    end
    object SidePane: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 636
      Top = 40
      Width = 280
      Height = 500
      ShowCaption = False
      object LayersPanel: TTMSFNCBloxLayersPanel
        Align = alBottom
        Left = 0
        Top = 320
        Width = 280
        Height = 180
        TabOrder = 1
        BloxControl = Blox
      end
      object PropertiesPanel: TTMSFNCBloxPropertiesPanel
        Align = alClient
        Left = 0
        Top = 0
        Width = 280
        Height = 320
        TabOrder = 0
        BloxControl = Blox
      end
    end
    object Blox: TTMSFNCBloxControl
      Align = alClient
      Left = 124
      Top = 40
      Width = 504
      Height = 500
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
      OnAfterRedo = BloxChange
      OnAfterUndo = BloxChange
      OnModified = BloxChange
      OnSelectionChange = BloxChange
    end
  end
end
