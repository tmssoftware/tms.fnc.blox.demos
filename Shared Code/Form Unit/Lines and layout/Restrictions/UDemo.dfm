inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Restrictions'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Lines and layout'
      end
      inherited DemoTitle: TLabel
        Caption = 'Restrictions'
      end
      inherited DemoDescription: TLabel
        Caption = 'Decide per shape what a user may do with it: try each one.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 616
    object ShapeCaption: TLabel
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
      Caption = 'Select a shape'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RulesBox: TPanel
      Left = 0
      Top = 36
      Width = 260
      Height = 160
      Align = alTop
      ShowCaption = False
      object MoveRow: TPanel
        Left = 14
        Top = 8
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object MoveCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          TabOrder = 0
          OnClick = CheckChange
        end
        object MoveLabel: TLabel
          Left = 28
          Top = 0
          Width = 204
          Height = 24
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 6
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Lock position'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object SizeRow: TPanel
        Left = 14
        Top = 40
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object SizeCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          TabOrder = 0
          Tag = 1
          OnClick = CheckChange
        end
        object SizeLabel: TLabel
          Left = 28
          Top = 0
          Width = 204
          Height = 24
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 6
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Lock size'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object RatioRow: TPanel
        Left = 14
        Top = 72
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object RatioCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          TabOrder = 0
          Tag = 2
          OnClick = CheckChange
        end
        object RatioLabel: TLabel
          Left = 28
          Top = 0
          Width = 204
          Height = 24
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 6
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Keep proportions'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object TextRow: TPanel
        Left = 14
        Top = 104
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object TextCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          TabOrder = 0
          Tag = 3
          OnClick = CheckChange
        end
        object TextLabel: TLabel
          Left = 28
          Top = 0
          Width = 204
          Height = 24
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 6
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Lock text'
          Font.Height = -13
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          OnClick = CheckLabelClick
        end
      end
      object DeleteRow: TPanel
        Left = 14
        Top = 136
        Width = 232
        Height = 24
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        ShowCaption = False
        object DeleteCheck: TCheckBox
          Left = 0
          Top = 0
          Width = 22
          Height = 24
          Align = alLeft
          TabOrder = 0
          Tag = 4
          OnClick = CheckChange
        end
        object DeleteLabel: TLabel
          Left = 28
          Top = 0
          Width = 204
          Height = 24
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 6
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Protect from delete'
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
    Width = 804
    Height = 616
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'Shape := Blox.Presenter.Selecteds[0];'#13#10'Shape.Restrictions := [crNoResize];'
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 804
      Height = 484
      Align = alClient
      TabOrder = 1
      Look = lkModern
      SnapGrid.Active = False
      SnapGrid.Visible = False
      TopRuler.Visible = False
      LeftRuler.Visible = False
      Interaction.ChangeTextWithDoubleClick = True
      OnSelectionChange = BloxSelectionChange
      OnModified = BloxModified
      OnAfterUndo = BloxModified
      OnAfterRedo = BloxModified
    end
  end
end
