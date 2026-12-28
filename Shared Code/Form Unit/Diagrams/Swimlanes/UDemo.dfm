inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Swimlanes'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Diagrams'
      end
      inherited DemoTitle: TLabel
        Caption = 'Swimlanes'
      end
      inherited DemoDescription: TLabel
        Caption = 'A process in lanes: the lanes move with what lies on them.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object OrientationCaption: TLabel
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
      Caption = 'Lanes run as'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OrientationCombo: TComboBox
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
        'Rows'
        'Columns')
      TabOrder = 1
      OnChange = OrientationComboChange
    end
    object LaneCaption: TLabel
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
      Caption = 'Lane'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LaneCombo: TComboBox
      Left = 14
      Top = 110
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
        'Lane')
      TabOrder = 3
      OnChange = LaneComboChange
    end
    object LaneEdit: TEdit
      Left = 14
      Top = 150
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 4
    end
    object RenameButton: TButton
      Left = 14
      Top = 190
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Rename the lane'
      TabOrder = 5
      OnClick = RenameButtonClick
    end
    object MoveRow: TPanel
      Left = 14
      Top = 230
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object BeforeButton: TButton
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
        Caption = 'Move back'
        TabOrder = 0
        OnClick = BeforeButtonClick
      end
      object AfterButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Move on'
        TabOrder = 1
        OnClick = AfterButtonClick
      end
    end
    object AddButton: TButton
      Left = 14
      Top = 270
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Add a lane'
      TabOrder = 7
      OnClick = AddButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Pool := TTMSFNCBloxSwimlaneBlock(Blox.AddBlock('''', 0, 0, 800, 420, TTMSFNCBloxSwimlaneBlock));'#13#10'Pool.Lanes.AddLane(''Warehouse'', 140);'#13#10'Pool.Orientation := loColumns;'#13#10'Pool.Lanes[2].Index := 0;  // the shapes on the lane move along'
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
      OnModified = BloxModified
    end
  end
end
