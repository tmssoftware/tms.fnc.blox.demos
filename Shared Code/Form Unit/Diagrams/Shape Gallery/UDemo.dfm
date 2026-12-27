inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Shape Gallery'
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
        Caption = 'Shape Gallery'
      end
      inherited DemoDescription: TLabel
        Caption = 'Every registered shape and line, its look settings and the code that makes it'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Left = 928
    Top = 72
    Width = 260
    Height = 636
    Align = alRight
    AlignWithMargins = True
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 12
    object SettingsScroll: TScrollBox
      Left = 0
      Top = 0
      Width = 260
      Height = 562
      Align = alClient
      BorderStyle = bsNone
      object LookRow: TPanel
        Left = 14
        Top = 14
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LookLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Look'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object LookCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Modern'
            'Classic')
          TabOrder = 1
          OnChange = LookComboChange
        end
      end
      object FillRow: TPanel
        Left = 14
        Top = 62
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 16
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object FillLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Fill'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object FillCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'Solid'
            'Gradient across'
            'Gradient down'
            'None')
          TabOrder = 1
          OnChange = FillChange
        end
      end
      object FillColorRow: TPanel
        Left = 14
        Top = 100
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object FillColorLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Colour'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object FillColorCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Blue'
            'Sky'
            'Teal'
            'Green'
            'Amber'
            'Red'
            'Purple'
            'Grey'
            'White'
            'Black')
          TabOrder = 1
          OnChange = FillChange
        end
      end
      object FillToRow: TPanel
        Left = 14
        Top = 138
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object FillToLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'To colour'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object FillToCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 8
          Items.Strings = (
            'Blue'
            'Sky'
            'Teal'
            'Green'
            'Amber'
            'Red'
            'Purple'
            'Grey'
            'White'
            'Black')
          TabOrder = 1
          OnChange = FillChange
        end
      end
      object ShadowRow: TPanel
        Left = 14
        Top = 176
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ShadowLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Shadow'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object ShadowCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'None'
            'Small'
            'Large')
          TabOrder = 1
          OnChange = ShadowComboChange
        end
      end
      object StrokeRow: TPanel
        Left = 14
        Top = 224
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 16
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object StrokeLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Outline'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StrokeColorCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'Blue'
            'Sky'
            'Teal'
            'Green'
            'Amber'
            'Red'
            'Purple'
            'Grey'
            'White'
            'Black')
          TabOrder = 1
          OnChange = StrokeChange
        end
      end
      object StrokeWidthRow: TPanel
        Left = 14
        Top = 262
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object StrokeWidthLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Width'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StrokeWidthCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            '1'
            '2'
            '3'
            '5')
          TabOrder = 1
          OnChange = StrokeChange
        end
      end
      object StrokeStyleRow: TPanel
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
        ShowCaption = False
        object StrokeStyleLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Dash'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StrokeStyleCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'None'
            'Solid'
            'Dash'
            'Dot'
            'Dash dot'
            'Dash dot dot')
          TabOrder = 1
          OnChange = StrokeChange
        end
      end
      object SourceArrowRow: TPanel
        Left = 14
        Top = 338
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object SourceArrowLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Line start'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object SourceArrowCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'None'
            'Solid arrow'
            'Open arrow'
            'Diamond'
            'Rectangle'
            'Ellipse'
            'Half line'
            'Angled diamond')
          TabOrder = 1
          OnChange = ArrowChange
        end
      end
      object TargetArrowRow: TPanel
        Left = 14
        Top = 376
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object TargetArrowLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Line end'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object TargetArrowCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'None'
            'Solid arrow'
            'Open arrow'
            'Diamond'
            'Rectangle'
            'Ellipse'
            'Half line'
            'Angled diamond')
          TabOrder = 1
          OnChange = ArrowChange
        end
      end
      object TextRow: TPanel
        Left = 14
        Top = 424
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 16
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object TextLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Text'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object TextEdit: TEdit
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Text = 'Blox'
          TabOrder = 1
          OnChange = TextChange
        end
      end
      object TextSizeRow: TPanel
        Left = 14
        Top = 462
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object TextSizeLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Size'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object TextSizeCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            '12'
            '16'
            '20'
            '28')
          TabOrder = 1
          OnChange = TextChange
        end
      end
      object TextColorRow: TPanel
        Left = 14
        Top = 500
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object TextColorLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Colour'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object TextColorCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'As registered'
            'Blue'
            'Sky'
            'Teal'
            'Green'
            'Amber'
            'Red'
            'Purple'
            'Grey'
            'White'
            'Black')
          TabOrder = 1
          OnChange = TextChange
        end
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    object GalleryCard: TPanel
      Left = 0
      Top = 0
      Width = 348
      Height = 636
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      ShowCaption = False
      object SearchEdit: TEdit
        Left = 12
        Top = 12
        Width = 324
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 12
        Margins.Bottom = 0
        TextHint = 'Search a shape, a category or a use'
        TabOrder = 0
        OnChange = SearchEditChange
      end
      object CountLabel: TLabel
        Left = 14
        Top = 50
        Width = 322
        Height = 20
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Shapes and lines'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object Gallery: TTMSFNCBloxSelector
        Left = 8
        Top = 74
        Width = 332
        Height = 554
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 8
        Margins.Bottom = 8
        TabOrder = 2
        Look = lkModern
        BloxControl = Blox
        OnItemClick = GalleryItemClick
      end
    end
    object ShapeBox: TPanel
      Left = 360
      Top = 0
      Width = 544
      Height = 636
      Align = alClient
      ShowCaption = False
      object CodeCard: TPanel
        Left = 0
        Top = 420
        Width = 544
        Height = 216
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        ShowCaption = False
        object CodeHeader: TPanel
          Left = 14
          Top = 10
          Width = 520
          Height = 32
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 14
          Margins.Top = 10
          Margins.Right = 10
          Margins.Bottom = 0
          ShowCaption = False
          object CopyButton: TButton
            Left = 408
            Top = 0
            Width = 112
            Height = 32
            Align = alRight
            Caption = 'Copy the code'
            TabOrder = 0
            OnClick = CopyButtonClick
          end
          object CodeTitle: TLabel
            Left = 0
            Top = 0
            Width = 408
            Height = 32
            Align = alClient
            AutoSize = False
            Caption = 'Delphi code of this shape'
            Font.Height = -13
            Font.Name = 'Segoe UI Semibold'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
        end
        object CodeMemo: TMemo
          Left = 10
          Top = 50
          Width = 524
          Height = 156
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 10
          Margins.Top = 8
          Margins.Right = 10
          Margins.Bottom = 10
          Font.Height = -12
          Font.Name = 'Consolas'
          ParentFont = False
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 1
        end
      end
      object ShapeHeader: TPanel
        Left = 0
        Top = 0
        Width = 544
        Height = 40
        Align = alTop
        ShowCaption = False
        object EditButton: TButton
          Left = 456
          Top = 4
          Width = 88
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 4
          Hint = 'Opens this diagram in the diagram editor'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Edit'
          TabOrder = 0
          OnClick = EditButtonClick
        end
        object ResetButton: TButton
          Left = 360
          Top = 4
          Width = 88
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 4
          Hint = 'The shape as it is registered'
          ParentShowHint = False
          ShowHint = True
          Caption = 'Reset'
          TabOrder = 1
          OnClick = ResetButtonClick
        end
        object ShapeTitle: TLabel
          Left = 0
          Top = 0
          Width = 352
          Height = 40
          Align = alClient
          AutoSize = False
          Caption = 'Shape'
          Font.Height = -16
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object Blox: TTMSFNCBloxControl
        Left = 0
        Top = 40
        Width = 544
        Height = 368
        Align = alClient
        TabOrder = 2
        Look = lkModern
        OnElementClick = BloxElementClick
        OnModified = BloxModified
        OnElementRemove = BloxElementRemove
      end
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
end
