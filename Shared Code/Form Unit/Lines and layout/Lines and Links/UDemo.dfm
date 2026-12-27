inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Lines and Links'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Engineering'
      end
      inherited DemoTitle: TLabel
        Caption = 'Circuit Editor'
      end
      inherited DemoDescription: TLabel
        Caption = 'Link points with rules, wires that need both ends, rotation and a check for open ends'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object CircuitCaption: TLabel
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
      Caption = 'Circuit'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object CircuitCombo: TComboBox
      Left = 14
      Top = 42
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 1
      Items.Strings = (
        'LED with a resistor'
        'RC filter')
      OnChange = CircuitComboChange
    end
    object AddCaption: TLabel
      Left = 14
      Top = 92
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Add a part'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AddRow1: TPanel
      Left = 14
      Top = 120
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ResistorButton: TButton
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
        Caption = 'Resistor'
        TabOrder = 0
        Tag = 0
        OnClick = AddButtonClick
      end
      object CapacitorButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Capacitor'
        TabOrder = 1
        Tag = 1
        OnClick = AddButtonClick
      end
    end
    object AddRow2: TPanel
      Left = 14
      Top = 160
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object DiodeButton: TButton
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
        Caption = 'Diode'
        TabOrder = 0
        Tag = 2
        OnClick = AddButtonClick
      end
      object LampButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Lamp'
        TabOrder = 1
        Tag = 3
        OnClick = AddButtonClick
      end
    end
    object WireNote: TLabel
      Left = 14
      Top = 202
      Width = 232
      Height = 52
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Drag from an output (right) to an input (left) to draw a wire. A wire that breaks the rule is not made.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object EditCaption: TLabel
      Left = 14
      Top = 272
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Edit'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RotateButton: TButton
      Left = 14
      Top = 300
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Rotate the selection 90 degrees'
      TabOrder = 7
      OnClick = RotateButtonClick
    end
    object DeleteButton: TButton
      Left = 14
      Top = 340
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Delete the selection'
      TabOrder = 8
      OnClick = DeleteButtonClick
    end
    object EditButton: TButton
      Left = 14
      Top = 380
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Edit the circuit'
      TabOrder = 9
      OnClick = EditButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    object CheckCard: TPanel
      Left = 0
      Top = 504
      Width = 904
      Height = 132
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object CheckCaption: TLabel
        Left = 12
        Top = 8
        Width = 880
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Open ends'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object OpenList: TListBox
        Left = 8
        Top = 34
        Width = 888
        Height = 90
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 8
        Margins.Bottom = 8
        BorderStyle = bsNone
        ItemHeight = 20
        TabOrder = 1
        OnClick = OpenListClick
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 904
      Height = 492
      Align = alClient
      TabOrder = 1
      Look = lkModern
      TopRuler.Visible = False
      LeftRuler.Visible = False
      Interaction.ChangeTextWithDoubleClick = True
      Zoom = 1.250000000000000000
      OnElementInsert = BloxElementInsert
      OnElementPainted = BloxElementPainted
      OnRegisterElements = BloxRegisterElements
      OnModified = BloxModified
      OnAfterUndo = BloxModified
      OnAfterRedo = BloxModified
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
end
