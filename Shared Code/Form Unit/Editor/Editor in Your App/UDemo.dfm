inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Editor in Your App'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Editor'
      end
      inherited DemoTitle: TLabel
        Caption = 'Editor in Your App'
      end
      inherited DemoDescription: TLabel
        Caption = 'The diagram editor as a part of your own application: you decide which pages and parts it shows'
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
      object ChoiceTitle: TLabel
        Left = 14
        Top = 14
        Width = 232
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 2
        AutoSize = False
        Caption = 'What the editor shows'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ChoiceCombo: TComboBox
        Left = 14
        Top = 42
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
          'Everything'
          'Only shapes and text'
          'Review: arrange and find')
        TabOrder = 1
        OnChange = ChoiceComboChange
      end
      object PagesTitle: TLabel
        Left = 14
        Top = 88
        Width = 232
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 2
        AutoSize = False
        Caption = 'Pages'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object ShapePageRow: TPanel
        Left = 14
        Top = 112
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ShapePageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object ShapePageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Shape'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object TextPageRow: TPanel
        Left = 14
        Top = 136
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object TextPageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object TextPageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Text'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object LinePageRow: TPanel
        Left = 14
        Top = 160
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LinePageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object LinePageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Line'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object ArrangePageRow: TPanel
        Left = 14
        Top = 184
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ArrangePageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object ArrangePageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Arrange'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object LayersPageRow: TPanel
        Left = 14
        Top = 208
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LayersPageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object LayersPageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Layers'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object PaperPageRow: TPanel
        Left = 14
        Top = 232
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object PaperPageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object PaperPageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Page'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object MembersPageRow: TPanel
        Left = 14
        Top = 256
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object MembersPageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object MembersPageLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Members of a class'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object PartsTitle: TLabel
        Left = 14
        Top = 294
        Width = 232
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 14
        Margins.Right = 14
        Margins.Bottom = 2
        AutoSize = False
        Caption = 'Parts'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object LibraryPartRow: TPanel
        Left = 14
        Top = 318
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LibraryPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object LibraryPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Shape library'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object OverviewPartRow: TPanel
        Left = 14
        Top = 342
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object OverviewPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object OverviewPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Overview'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object StatusPartRow: TPanel
        Left = 14
        Top = 366
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object StatusPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object StatusPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Status bar'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object LayoutPartRow: TPanel
        Left = 14
        Top = 390
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object LayoutPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object LayoutPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Layout'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object RunPartRow: TPanel
        Left = 14
        Top = 414
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object RunPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object RunPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Run'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object DataPartRow: TPanel
        Left = 14
        Top = 438
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object DataPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object DataPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Data'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object ExportPartRow: TPanel
        Left = 14
        Top = 462
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object ExportPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object ExportPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Export'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object PrintPartRow: TPanel
        Left = 14
        Top = 486
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object PrintPartCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object PrintPartLabel: TLabel
          Left = 22
          Top = 0
          Width = 210
          Height = 24
          Align = alClient
          AutoSize = False
          Caption = 'Print'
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
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    object CodeCard: TPanel
      Left = 0
      Top = 460
      Width = 904
      Height = 176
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
        Width = 880
        Height = 32
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 10
        Margins.Right = 10
        Margins.Bottom = 0
        ShowCaption = False
        object CopyButton: TButton
          Left = 768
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
          Width = 768
          Height = 32
          Align = alClient
          AutoSize = False
          Caption = 'Delphi code of this choice'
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
        Width = 884
        Height = 116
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
    object DiagramHeader: TPanel
      Left = 0
      Top = 0
      Width = 904
      Height = 40
      Align = alTop
      ShowCaption = False
      object EditButton: TButton
        Left = 768
        Top = 4
        Width = 136
        Height = 32
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 4
        Caption = 'Edit the diagram'
        TabOrder = 0
        OnClick = EditButtonClick
      end
      object DiagramTitle: TLabel
        Left = 0
        Top = 0
        Width = 760
        Height = 40
        Align = alClient
        AutoSize = False
        Caption = 'Lending a book'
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
      Width = 904
      Height = 408
      Align = alClient
      TabOrder = 2
      Look = lkModern
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 1000
    Top = 640
  end
end
