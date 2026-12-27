inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Layout and Export'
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
        Caption = 'Layout and Export'
      end
      inherited DemoDescription: TLabel
        Caption = 'The automatic layout and the routing of lines, then the diagram on paper: PDF, picture and print'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object SettingsScroll: TScrollBox
      Left = 0
      Top = 0
      Width = 260
      Height = 562
      Align = alClient
      BorderStyle = bsNone
      object LayoutTitle: TLabel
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
        Caption = 'Layout'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object DiagramRow: TPanel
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
        ShowCaption = False
        object DiagramLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Diagram'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object DiagramCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Software parts'
            'Bicycle parts')
          TabOrder = 1
          OnChange = DiagramComboChange
        end
      end
      object KindRow: TPanel
        Left = 14
        Top = 80
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object KindLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Kind'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object KindCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 1
          Items.Strings = (
            'Tree'
            'Layered'
            'Org chart')
          TabOrder = 1
          OnChange = LayoutChange
        end
      end
      object DirectionRow: TPanel
        Left = 14
        Top = 118
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object DirectionLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Direction'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object DirectionCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Down'
            'Right'
            'Up'
            'Left')
          TabOrder = 1
          OnChange = LayoutChange
        end
      end
      object SpacingRow: TPanel
        Left = 14
        Top = 156
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object SpacingLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Spacing'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object SpacingCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 1
          Items.Strings = (
            'Compact'
            'Normal'
            'Wide')
          TabOrder = 1
          OnChange = LayoutChange
        end
      end
      object LinesRow: TPanel
        Left = 14
        Top = 194
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LinesLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Lines'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object LinesCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Around the shapes'
            'Straight')
          TabOrder = 1
          OnChange = LayoutChange
        end
      end
      object LayoutButtons: TPanel
        Left = 14
        Top = 236
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 10
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object MixButton: TButton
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
          Caption = 'Mix up'
          TabOrder = 0
          OnClick = MixButtonClick
        end
        object LayoutButton: TButton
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
          Caption = 'Lay out'
          TabOrder = 1
          OnClick = LayoutButtonClick
        end
        object UndoButton: TButton
          Left = 160
          Top = 0
          Width = 72
          Height = 32
          Align = alClient
          Caption = 'Undo'
          TabOrder = 2
          OnClick = UndoButtonClick
        end
      end
      object PaperTitle: TLabel
        Left = 14
        Top = 290
        Width = 232
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 22
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Paper'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object RangeRow: TPanel
        Left = 14
        Top = 318
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object RangeLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Range'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object RangeCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Whole diagram'
            'Selection')
          TabOrder = 1
          OnChange = PaperChange
        end
      end
      object ScalingRow: TPanel
        Left = 14
        Top = 356
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ScalingLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Scaling'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object ScalingCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'Fit on one page'
            'Actual size'
            'More pages')
          TabOrder = 1
          OnChange = PaperChange
        end
      end
      object PaperRow: TPanel
        Left = 14
        Top = 394
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object PaperLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Paper'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object PaperCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 0
          Items.Strings = (
            'A4'
            'A3'
            'Letter')
          TabOrder = 1
          OnChange = PaperChange
        end
      end
      object OrientationRow: TPanel
        Left = 14
        Top = 432
        Width = 232
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object OrientationLabel: TLabel
          Left = 0
          Top = 0
          Width = 78
          Height = 32
          Align = alLeft
          AutoSize = False
          Caption = 'Orientation'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object OrientationCombo: TComboBox
          Left = 78
          Top = 0
          Width = 154
          Height = 32
          Align = alClient
          Style = csDropDownList
          ItemIndex = 1
          Items.Strings = (
            'Portrait'
            'Landscape')
          TabOrder = 1
          OnChange = PaperChange
        end
      end
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    object PaperCard: TPanel
      Left = 604
      Top = 0
      Width = 300
      Height = 636
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object PageHeader: TPanel
        Left = 14
        Top = 10
        Width = 276
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 10
        Margins.Right = 10
        Margins.Bottom = 0
        ShowCaption = False
        object NextButton: TButton
          Left = 240
          Top = 0
          Width = 36
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 4
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Hint = 'Next page'
          ParentShowHint = False
          ShowHint = True
          Caption = '>'
          TabOrder = 0
          OnClick = NextButtonClick
        end
        object PreviousButton: TButton
          Left = 200
          Top = 0
          Width = 36
          Height = 32
          Align = alRight
          Hint = 'Previous page'
          ParentShowHint = False
          ShowHint = True
          Caption = '<'
          TabOrder = 1
          OnClick = PreviousButtonClick
        end
        object PageLabel: TLabel
          Left = 0
          Top = 0
          Width = 200
          Height = 32
          Align = alClient
          AutoSize = False
          Caption = 'Page 1 of 1'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object ExportButtons: TPanel
        Left = 12
        Top = 592
        Width = 276
        Height = 32
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 0
        Margins.Right = 12
        Margins.Bottom = 12
        ShowCaption = False
        object PDFButton: TButton
          Left = 0
          Top = 0
          Width = 63
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Caption = 'PDF'
          TabOrder = 0
          OnClick = PDFButtonClick
        end
        object ImageButton: TButton
          Left = 71
          Top = 0
          Width = 63
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Hint = 'The diagram as a picture'
          ParentShowHint = False
          ShowHint = True
          Caption = 'PNG'
          TabOrder = 1
          OnClick = ImageButtonClick
        end
        object SVGButton: TButton
          Left = 142
          Top = 0
          Width = 63
          Height = 32
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Hint = 'The diagram as a drawing that stays sharp at any size'
          ParentShowHint = False
          ShowHint = True
          Caption = 'SVG'
          TabOrder = 2
          OnClick = SVGButtonClick
        end
        object PrintButton: TButton
          Left = 213
          Top = 0
          Width = 63
          Height = 32
          Align = alClient
          Caption = 'Print'
          TabOrder = 3
          OnClick = PrintButtonClick
        end
      end
      object Preview: TPaintBox
        Left = 12
        Top = 52
        Width = 276
        Height = 528
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 10
        Margins.Right = 12
        Margins.Bottom = 12
        OnPaint = PreviewPaint
      end
    end
    object DiagramBox: TPanel
      Left = 0
      Top = 0
      Width = 592
      Height = 636
      Align = alClient
      ShowCaption = False
      object DiagramHeader: TPanel
        Left = 0
        Top = 0
        Width = 592
        Height = 40
        Align = alTop
        ShowCaption = False
        object EditButton: TButton
          Left = 504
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
        object DiagramTitle: TLabel
          Left = 0
          Top = 0
          Width = 496
          Height = 40
          Align = alClient
          AutoSize = False
          Caption = 'Diagram'
          Font.Height = -14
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
        Width = 592
        Height = 596
        Align = alClient
        TabOrder = 1
        Look = lkModern
        OnModified = BloxChanged
        OnSelectionChange = BloxChanged
        OnAfterUndo = BloxChanged
        OnAfterRedo = BloxChanged
      end
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
end
