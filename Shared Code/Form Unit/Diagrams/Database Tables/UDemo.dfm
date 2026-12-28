inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Database Tables'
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
        Caption = 'Database Tables'
      end
      inherited DemoDescription: TLabel
        Caption = 'Tables with their columns; crow''s-foot lines join one column to another.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object TableCaption: TLabel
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
      Caption = 'Table'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TableCombo: TComboBox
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
      Style = csDropDownList
      ItemIndex = 0
      Items.Strings = (
        'Customers')
      TabOrder = 1
      OnChange = TableComboChange
    end
    object ColumnCaption: TLabel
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
      Caption = 'New column'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ColumnEdit: TEdit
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
      Text = 'Email'
      TabOrder = 3
    end
    object TypeCombo: TComboBox
      Left = 14
      Top = 146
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
        'string'
        'integer'
        'date'
        'money')
      TabOrder = 4
      OnChange = OptionComboChange
    end
    object KeyCombo: TComboBox
      Left = 14
      Top = 182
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
        'No key'
        'Primary key'
        'Foreign key')
      TabOrder = 5
      OnChange = OptionComboChange
    end
    object AddButton: TButton
      Left = 14
      Top = 222
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Add the column'
      TabOrder = 6
      OnClick = AddButtonClick
    end
    object RemoveCaption: TLabel
      Left = 14
      Top = 266
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Columns of the table'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ColumnCombo: TComboBox
      Left = 14
      Top = 292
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
        'Id')
      TabOrder = 8
      OnChange = OptionComboChange
    end
    object RemoveButton: TButton
      Left = 14
      Top = 332
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Remove the column'
      TabOrder = 9
      OnClick = RemoveButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Orders := TTMSFNCBloxTableBlock(Blox.AddBlock(''Orders'', 340, 60, 200, 100, TTMSFNCBloxTableBlock));'#13#10'Orders.Columns.AddColumn(''CustomerId'', ''integer'', bckForeign);'#13#10'Line := Blox.Connect(Customers, Orders, '''', TTMSFNCBloxOneToManyLine);'#13#10'Line.TargetLinkPoint.AnchorLink := Orders.Columns.Find(''CustomerId'').LeftLinkPoint;'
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
      OnElementClick = BloxElementClick
      OnModified = BloxModified
    end
  end
end
