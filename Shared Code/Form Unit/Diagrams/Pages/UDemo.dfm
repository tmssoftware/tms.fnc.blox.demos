inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Pages'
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
        Caption = 'Pages'
      end
      inherited DemoDescription: TLabel
        Caption = 'One diagram on several pages; a shape can lead to another page.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object PageCaption: TLabel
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
      Caption = 'Page name'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PageEdit: TEdit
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
      TabOrder = 1
    end
    object PageRow: TPanel
      Left = 14
      Top = 80
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AddButton: TButton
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
        Caption = 'Add'
        TabOrder = 0
        OnClick = AddButtonClick
      end
      object RenameButton: TButton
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
        Caption = 'Rename'
        TabOrder = 1
        OnClick = RenameButtonClick
      end
      object DeleteButton: TButton
        Left = 160
        Top = 0
        Width = 72
        Height = 32
        Align = alClient
        Caption = 'Delete'
        TabOrder = 2
        OnClick = DeleteButtonClick
      end
    end
    object LinkCaption: TLabel
      Left = 14
      Top = 124
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Link of the selected shape'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object LinkCombo: TComboBox
      Left = 14
      Top = 150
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
        'No link')
      TabOrder = 4
      OnChange = LinkComboChange
    end
    object FollowButton: TButton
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
      Caption = 'Follow the link'
      TabOrder = 5
      OnClick = FollowButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Blox.Presenter.AddPage(''Delivery'');'#13#10'Shape.LinkTarget := ''page:Delivery'';'#13#10'PageTabs.BloxControl := Blox;'
      end
    end
    object PageTabs: TTMSFNCBloxPageTabs
      Left = 0
      Top = 468
      Width = 904
      Height = 36
      Align = alBottom
      TabOrder = 1
      BloxControl = Blox
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 904
      Height = 468
      Align = alClient
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
      Interaction.AllowLinks = True
      OnSelectionChange = BloxSelectionChange
      OnPagesChange = BloxPagesChange
    end
  end
end
