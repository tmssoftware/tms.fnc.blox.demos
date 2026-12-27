inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Editor in Your App'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Editor'
      end
      inherited DemoTitle: TLabel
        Caption = 'Editor in Your App'
      end
      inherited DemoDescription: TLabel
        Caption = 'Give your users the diagram editor with only the pages and parts you choose.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object ChoiceCaption: TLabel
      Left = 14
      Top = 10
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Ready choices'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ChoiceCombo: TComboBox
      Left = 14
      Top = 36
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
        'Simple'
        'Most'
        'All')
      TabOrder = 1
      OnChange = ChoiceComboChange
    end
    object PagesCaption: TLabel
      Left = 14
      Top = 80
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Pages'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PagesRow1: TPanel
      Left = 14
      Top = 110
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ShapePageBox: TPanel
        Left = 0
        Top = 0
        Width = 112
        Height = 24
        Align = alLeft
        ShowCaption = False
        object ShapePageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 4
          Margins.Bottom = 0
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object ShapePageLabel: TLabel
          Left = 26
          Top = 0
          Width = 86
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
      object TextPageBox: TPanel
        Left = 112
        Top = 0
        Width = 120
        Height = 24
        Align = alClient
        ShowCaption = False
        object TextPageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 4
          Margins.Bottom = 0
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = CheckChange
        end
        object TextPageLabel: TLabel
          Left = 26
          Top = 0
          Width = 94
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
    end
    object PagesRow2: TPanel
      Left = 14
      Top = 142
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LinePageBox: TPanel
        Left = 0
        Top = 0
        Width = 112
        Height = 24
        Align = alLeft
        ShowCaption = False
        object LinePageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 4
          Margins.Bottom = 0
          TabOrder = 0
          OnClick = CheckChange
        end
        object LinePageLabel: TLabel
          Left = 26
          Top = 0
          Width = 86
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
      object LayersPageBox: TPanel
        Left = 112
        Top = 0
        Width = 120
        Height = 24
        Align = alClient
        ShowCaption = False
        object LayersPageCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 4
          Margins.Bottom = 0
          TabOrder = 0
          OnClick = CheckChange
        end
        object LayersPageLabel: TLabel
          Left = 26
          Top = 0
          Width = 94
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
    end
    object PartsCaption: TLabel
      Left = 14
      Top = 178
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Parts'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RunPartRow: TPanel
      Left = 14
      Top = 208
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object RunPartCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 22
        Height = 24
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 4
        Margins.Bottom = 0
        TabOrder = 0
        OnClick = CheckChange
      end
      object RunPartLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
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
    object EditButton: TButton
      Left = 14
      Top = 248
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Edit the diagram'
      TabOrder = 7
      OnClick = EditButtonClick
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'BloxEditor.Pages := [bepShape, bepText];'#13#10'BloxEditor.Options := [beoLibrary, beoUndo];'#13#10'BloxEditor.Execute;'
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      TabOrder = 0
      Look = lkModern
      TopRuler.Visible = False
      LeftRuler.Visible = False
    end
  end
  object BloxEditor: TTMSFNCBloxEditor
    BloxControl = Blox
    Left = 120
    Top = 640
  end
end
