inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Fields on Shapes'
  ClientHeight = 720
  ClientWidth = 1200
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    Width = 1200
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Live and data'
      end
      inherited DemoTitle: TLabel
        Caption = 'Fields on Shapes'
      end
      inherited DemoDescription: TLabel
        Caption = 'Named fields on a shape; a template says how they show as its text.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object NameCaption: TLabel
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
      Caption = 'Name'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object NameEdit: TEdit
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
    object RoleCaption: TLabel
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
      Caption = 'Role'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RoleEdit: TEdit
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
      TabOrder = 3
    end
    object PhoneCaption: TLabel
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
      Caption = 'Phone'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PhoneEdit: TEdit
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
      TabOrder = 5
    end
    object ApplyButton: TButton
      Left = 14
      Top = 224
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Set the fields'
      TabOrder = 6
      OnClick = ApplyButtonClick
    end
    object TemplateCaption: TLabel
      Left = 14
      Top = 268
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'The text shows'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TemplateCombo: TComboBox
      Left = 14
      Top = 294
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 1
      Items.Strings = (
        'Name'
        'Name and role'
        'Name, role and phone')
      TabOrder = 8
      OnChange = TemplateComboChange
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Shape.TextTemplate := ''<Name>'' + sLineBreak + ''<Role>'';'#13#10'Shape.FieldValue[''Name''] := ''Mara Holt'';'#13#10'Shape.FieldValue[''Role''] := ''Manager'';'
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 904
      Height = 504
      Align = alClient
      TabOrder = 1
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
      OnSelectionChange = BloxSelectionChange
      OnModified = BloxSelectionChange
    end
  end
end
