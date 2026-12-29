inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Editor in a Panel'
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
        Caption = 'Editor in a Panel'
      end
      inherited DemoDescription: TLabel
        Caption = 'The whole diagram editor inside your own form, with your own Save and Revert.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object DrawingCaption: TLabel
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
      Caption = 'Diagram'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object StateText: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 32
      Width = 232
      Height = 22
      AutoSize = False
      Caption = 'No changes'
      Font.Height = -13
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SaveButton: TButton
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 62
      Width = 232
      Height = 32
      TabOrder = 1
      Caption = 'Save'
      OnClick = SaveButtonClick
    end
    object RevertButton: TButton
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 102
      Width = 232
      Height = 32
      TabOrder = 2
      Caption = 'Revert'
      OnClick = RevertButtonClick
    end
    object PartsCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 150
      Width = 232
      Height = 22
      AutoSize = False
      Caption = 'Parts'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LibraryRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 180
      Width = 232
      Height = 24
      ShowCaption = False
      object LibraryCheck: TCheckBox
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = CheckChange
      end
      object LibraryLabel: TLabel
        Align = alClient
        Left = 26
        Top = 0
        Width = 206
        Height = 24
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
    object OverviewRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 212
      Width = 232
      Height = 24
      ShowCaption = False
      object OverviewCheck: TCheckBox
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        TabOrder = 0
        OnClick = CheckChange
      end
      object OverviewLabel: TLabel
        Align = alClient
        Left = 26
        Top = 0
        Width = 206
        Height = 24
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
    object StatusRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 244
      Width = 232
      Height = 24
      ShowCaption = False
      object StatusCheck: TCheckBox
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = CheckChange
      end
      object StatusLabel: TLabel
        Align = alClient
        Left = 26
        Top = 0
        Width = 206
        Height = 24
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
    object RunRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 276
      Width = 232
      Height = 24
      ShowCaption = False
      object RunCheck: TCheckBox
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        TabOrder = 0
        OnClick = CheckChange
      end
      object RunLabel: TLabel
        Align = alClient
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        AutoSize = False
        Caption = 'Run and Data'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object PagesCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 316
      Width = 232
      Height = 22
      AutoSize = False
      Caption = 'Property pages'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TextPageRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 346
      Width = 232
      Height = 24
      ShowCaption = False
      object TextPageCheck: TCheckBox
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = CheckChange
      end
      object TextPageLabel: TLabel
        Align = alClient
        Left = 26
        Top = 0
        Width = 206
        Height = 24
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
    object LayersPageRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Left = 14
      Top = 378
      Width = 232
      Height = 24
      ShowCaption = False
      object LayersPageCheck: TCheckBox
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = CheckChange
      end
      object LayersPageLabel: TLabel
        Align = alClient
        Left = 26
        Top = 0
        Width = 206
        Height = 24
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
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Editor.DiagramData := Saved;'#13#10'if Editor.Modified then Saved := Editor.DiagramData;'#13#10'Editor.ClearModified;'
      end
    end
    object Editor: TTMSFNCBloxEditorPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 916
      Height = 540
      TabOrder = 0
      Options = [beoLibrary, beoStatusBar, beoContextMenu, beoExport, beoPrint, beoUndo, beoClipboard, beoArrange, beoLayout, beoZoom, beoFind, beoAllProperties, beoTools]
      OnBuildWindow = EditorBuildWindow
    end
  end
end
