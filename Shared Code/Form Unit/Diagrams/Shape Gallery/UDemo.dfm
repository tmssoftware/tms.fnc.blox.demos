inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Shape Gallery'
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
        Caption = 'Shape Gallery'
      end
      inherited DemoDescription: TLabel
        Caption = 'Every shape that comes with Blox, and how to change its look.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object FindCaption: TLabel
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
      Caption = 'Find'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FindEdit: TEdit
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
      TextHint = 'A name or a use'
      TabOrder = 1
      OnChange = FindEditChange
    end
    object CategoryCaption: TLabel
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
      Caption = 'Category'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object CategoryCombo: TComboBox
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
      ItemIndex = 2
      Items.Strings = (
        'All'
        'Basic'
        'Flowchart'
        'Data Flow'
        'Arrows'
        'Electric'
        'UML Use Case'
        'UML Activity'
        'UML Sequence'
        'UML Static'
        'UML Component')
      TabOrder = 3
      OnChange = CategoryComboChange
    end
    object FillCaption: TLabel
      Left = 14
      Top = 154
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Fill'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FillCombo: TComboBox
      Left = 14
      Top = 180
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 2
      Items.Strings = (
        'Theme'
        'One color'
        'Gradient'
        'None')
      TabOrder = 5
      OnChange = LookChange
    end
    object ColorCaptions: TPanel
      Left = 14
      Top = 224
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ColorCaption: TLabel
        Left = 0
        Top = 0
        Width = 112
        Height = 22
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Color'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object LineCaption: TLabel
        Left = 120
        Top = 0
        Width = 112
        Height = 22
        Align = alClient
        AutoSize = False
        Caption = 'Line'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
    end
    object ColorRow: TPanel
      Left = 14
      Top = 250
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ColorCombo: TComboBox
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
        ItemIndex = 0
        Items.Strings = (
          'Blue'
          'Green'
          'Orange'
          'Red'
          'Purple')
        TabOrder = 0
        OnChange = LookChange
      end
      object LineCombo: TComboBox
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Style = csDropDownList
        ItemIndex = 0
        Items.Strings = (
          '1'
          '2'
          '3'
          '5')
        TabOrder = 1
        OnChange = LookChange
      end
    end
    object ShadowRow: TPanel
      Left = 14
      Top = 294
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ShadowCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 26
        Align = alLeft
        TabOrder = 0
        OnClick = LookChange
      end
      object ShadowLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Shadow'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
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
          'Shape.FillType := ftGradient;'
      end
    end
    object ShapeBox: TPanel
      Left = 524
      Top = 0
      Width = 280
      Height = 484
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object ShapeCaption: TLabel
        Left = 0
        Top = 0
        Width = 280
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        AutoSize = False
        Caption = 'Database'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 30
        Width = 280
        Height = 454
        Align = alClient
        TabOrder = 1
        Look = lkModern
        LeftRuler.Visible = False
        SnapGrid.Visible = False
        TopRuler.Visible = False
      end
    end
    object GalleryBox: TPanel
      Left = 0
      Top = 0
      Width = 512
      Height = 484
      Align = alClient
      ShowCaption = False
      object CountCaption: TLabel
        Left = 0
        Top = 0
        Width = 512
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        AutoSize = False
        Caption = 'Shapes and lines'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Gallery: TTMSFNCBloxSelector
        Left = 0
        Top = 30
        Width = 512
        Height = 454
        Align = alClient
        TabOrder = 1
        Look = lkModern
        OnItemClick = GalleryItemClick
      end
    end
  end
end
