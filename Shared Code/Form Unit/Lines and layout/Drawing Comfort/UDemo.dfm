inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Drawing Comfort'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Lines and layout'
      end
      inherited DemoTitle: TLabel
        Caption = 'Drawing Comfort'
      end
      inherited DemoDescription: TLabel
        Caption = 'Drop a shape on a line, drag line texts, copy a look and collapse a group.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object PreviewRow: TPanel
      Left = 14
      Top = 14
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object PreviewCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object PreviewLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Preview while placing'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object DropRow: TPanel
      Left = 14
      Top = 46
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object DropCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object DropLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Drop a shape on a line'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object DragTextRow: TPanel
      Left = 14
      Top = 78
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object DragTextCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object DragTextLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Drag the texts of lines'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object CollapseRow: TPanel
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
      object CollapseCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object CollapseLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Collapse groups'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object PainterButton: TButton
      Left = 14
      Top = 150
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Copy the look'
      TabOrder = 4
      OnClick = PainterButtonClick
    end
    object GroupButton: TButton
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
      Caption = 'Collapse the group'
      TabOrder = 5
      OnClick = GroupButtonClick
    end
    object HintLabel: TLabel
      Left = 14
      Top = 234
      Width = 232
      Height = 96
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Drop "Check credit" on a line, drag "yes" along its line, or pick a shape and click another to give it the look.'
      Font.Height = -13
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
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Blox.Interaction.AllowDropOnLine := True;'#13#10'Blox.Interaction.AllowDragLineText := True;'#13#10'Blox.Presenter.StartFormatPainter;'#13#10'Blox.CollapseGroup(Group);'
      end
    end
    object Shapes: TTMSFNCBloxSelector
      Left = 0
      Top = 0
      Width = 190
      Height = 504
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      TabOrder = 1
      BloxControl = Blox
      Columns = 2
      Look = lkModern
      Modes = [bsmBlocks]
    end
    object Blox: TTMSFNCBloxControl
      Left = 202
      Top = 0
      Width = 702
      Height = 504
      Align = alClient
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
      Interaction.ShowPlacementPreview = True
      Interaction.AllowDropOnLine = True
      Interaction.AllowDragLineText = True
      Interaction.AllowCollapseGroups = True
      OnSelectionChange = BloxSelectionChange
      OnModified = BloxSelectionChange
    end
  end
end
