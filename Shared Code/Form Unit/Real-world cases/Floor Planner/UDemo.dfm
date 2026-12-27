inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Floor Planner'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Real-world cases'
      end
      inherited DemoTitle: TLabel
        Caption = 'Floor Planner'
      end
      inherited DemoDescription: TLabel
        Caption = 'Own shapes in real sizes, locked walls, an overlap warning and a PDF at true scale'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object CheckCaption: TLabel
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
      Caption = 'Overlap check'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object CheckText: TLabel
      Left = 14
      Top = 42
      Width = 232
      Height = 52
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'No overlaps'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object PlanCaption: TLabel
      Left = 14
      Top = 112
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Plan'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RotateButton: TButton
      Left = 14
      Top = 140
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Rotate the selection 45 degrees'
      TabOrder = 3
      OnClick = RotateButtonClick
    end
    object EditButton: TButton
      Left = 14
      Top = 180
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Edit the plan'
      TabOrder = 4
      OnClick = EditButtonClick
    end
    object PDFCaption: TLabel
      Left = 14
      Top = 230
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 18
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'PDF at true scale'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PDFRow: TPanel
      Left = 14
      Top = 258
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ScaleCombo: TComboBox
        Left = 0
        Top = 0
        Width = 132
        Height = 32
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 0
        Items.Strings = (
          'Scale 1:50'
          'Scale 1:25'
          'Scale 1:20')
        OnChange = ScaleComboChange
      end
      object PDFButton: TButton
        Left = 140
        Top = 0
        Width = 92
        Height = 32
        Align = alRight
        Caption = 'Save PDF'
        TabOrder = 1
        OnClick = PDFButtonClick
      end
    end
    object PDFNote: TLabel
      Left = 14
      Top = 296
      Width = 232
      Height = 34
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Pages'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Visible = False
    end
    object AddBar: TPanel
      Left = 0
      Top = 0
      Width = 904
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      ShowCaption = False
      object AddCaption: TLabel
        Left = 0
        Top = 0
        Width = 84
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Add'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object DeskButton: TButton
        Left = 92
        Top = 0
        Width = 92
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = '160 x 80 cm'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Desk'
        TabOrder = 1
        Tag = 0
        OnClick = AddButtonClick
      end
      object ChairButton: TButton
        Left = 192
        Top = 0
        Width = 92
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = '55 x 55 cm'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Chair'
        TabOrder = 2
        Tag = 1
        OnClick = AddButtonClick
      end
      object TableButton: TButton
        Left = 292
        Top = 0
        Width = 92
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = '240 x 110 cm'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Table'
        TabOrder = 3
        Tag = 2
        OnClick = AddButtonClick
      end
      object CabinetButton: TButton
        Left = 392
        Top = 0
        Width = 92
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Hint = '120 x 45 cm'
        ParentShowHint = False
        ShowHint = True
        Caption = 'Cabinet'
        TabOrder = 4
        Tag = 3
        OnClick = AddButtonClick
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 44
      Width = 904
      Height = 592
      Align = alClient
      TabOrder = 1
      Look = lkModern
      TopRuler.Divisions = 10
      LeftRuler.Divisions = 10
      OnElementPainted = BloxElementPainted
      OnRegisterElements = BloxRegisterElements
      OnModified = BloxModified
      OnAfterUndo = BloxModified
      OnAfterRedo = BloxModified
      ExportOptions.Scaling = besTiles
      ExportOptions.PageOrientation = poLandscape
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
end
