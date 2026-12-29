inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Write Back'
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
        Caption = 'Write Back'
      end
      inherited DemoDescription: TLabel
        Caption = 'Change the diagram and the records follow.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 260
    Height = 636
    object WhenCaption: TLabel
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
      Caption = 'Write the changes'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object WhenCombo: TComboBox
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
        'At once'
        'On save')
      TabOrder = 1
      OnChange = WhenComboChange
    end
    object SaveRow: TPanel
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
      object SaveButton: TButton
        Left = 0
        Top = 0
        Width = 112
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Save'
        TabOrder = 0
        OnClick = SaveButtonClick
      end
      object DiscardButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 32
        Align = alClient
        Caption = 'Discard'
        TabOrder = 1
        OnClick = DiscardButtonClick
      end
    end
    object ChangesLabel: TLabel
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
      Caption = 'No changes wait'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object DeleteRow: TPanel
      Left = 14
      Top = 154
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
        Width = 26
        Height = 24
        Align = alLeft
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = OptionChange
      end
      object DeleteLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'A deleted shape deletes its record'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object LinesRow: TPanel
      Left = 14
      Top = 186
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LinesCheck: TCheckBox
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
      object LinesLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'A line sets the parent'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = OptionLabelClick
      end
    end
    object TaskCaption: TLabel
      Left = 14
      Top = 222
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Text of the selected task'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TaskEdit: TEdit
      Left = 14
      Top = 248
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 7
    end
    object RenameButton: TButton
      Left = 14
      Top = 288
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Change the text'
      TabOrder = 8
      OnClick = RenameButtonClick
    end
  end
  inherited DemoContent: TPanel
    Width = 904
    Height = 636
    inherited CodeCard: TPanel
      Width = 904
      Height = 120
      inherited CodeText: TLabel
        Caption = 'Adapter.WriteBack := bwbOnSave;'#13#10'Adapter.DataOptions.DeleteRecords := True;'#13#10'Adapter.SaveChanges;'
      end
    end
    object RecordsCard: TPanel
      Left = 604
      Top = 0
      Width = 300
      Height = 504
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object RecordsCaption: TLabel
        Left = 14
        Top = 6
        Width = 272
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 6
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The records'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object RecordsList: TListBox
        Left = 8
        Top = 32
        Width = 284
        Height = 464
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 8
        Margins.Bottom = 8
        TabOrder = 1
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 0
      Top = 0
      Width = 592
      Height = 504
      Align = alClient
      TabOrder = 2
      Look = lkModern
      LeftRuler.Visible = False
      TopRuler.Visible = False
      Layout.Kind = blkTree
      OnSelectionChange = BloxSelectionChange
    end
  end
  object Adapter: TTMSFNCBloxDatabaseAdapter
    BloxControl = Blox
    DataSource = TaskSource
    DataOptions.KeyField = 'Id'
    DataOptions.ParentField = 'ParentId'
    DataOptions.TextField = 'Task'
    DataOptions.ShapeWidth = 130
    DataOptions.ShapeHeight = 44
    DataOptions.DeleteRecords = True
    WriteBack = bwbAtOnce
    OnAfterUpdateDiagram = AdapterAfterUpdateDiagram
    OnChangesChange = AdapterChangesChange
    OnWriteError = AdapterWriteError
    Left = 1000
    Top = 640
  end
  object Tasks: TClientDataSet
    AfterPost = TasksChanged
    AfterDelete = TasksChanged
    Left = 1040
    Top = 640
  end
  object TaskSource: TDataSource
    DataSet = Tasks
    Left = 1080
    Top = 640
  end
end
