inherited Form1: TForm1
  Caption = 'TMS FNC Blox - Save and Templates'
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Blox / Files and print'
      end
      inherited DemoTitle: TLabel
        Caption = 'Save and Templates'
      end
      inherited DemoDescription: TLabel
        Caption = 'Start from a ready diagram, save it to a file and load it again.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object SaveButton: TButton
      Left = 14
      Top = 14
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Save...'
      TabOrder = 0
      OnClick = SaveButtonClick
    end
    object LoadButton: TButton
      Left = 14
      Top = 54
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Load...'
      TabOrder = 1
      OnClick = LoadButtonClick
    end
    object FileCaption: TLabel
      Left = 14
      Top = 98
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'File'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FileText: TLabel
      Left = 14
      Top = 122
      Width = 232
      Height = 40
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = ''
      Font.Height = -13
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object AskRow: TPanel
      Left = 14
      Top = 174
      Width = 232
      Height = 24
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AskCheck: TCheckBox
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
      end
      object AskLabel: TLabel
        Left = 26
        Top = 0
        Width = 206
        Height = 24
        Align = alClient
        AutoSize = False
        Caption = 'Ask before replacing'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = AskLabelClick
      end
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeText: TLabel
        Caption = 'TTMSFNCBloxDiagramTemplates.Build(Blox.Blox, dtFlowchart);'#13#10'Blox.SaveToFile(''orders.blox'');'#13#10'Blox.LoadFromFile(''orders.blox'');'
      end
    end
    object TemplateCard: TPanel
      Left = 0
      Top = 0
      Width = 276
      Height = 484
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      ShowCaption = False
      object TemplateCaption: TLabel
        Left = 14
        Top = 8
        Width = 248
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 8
        Margins.Right = 14
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'New from'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object TemplateRow1: TPanel
        Left = 0
        Top = 38
        Width = 276
        Height = 138
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        ShowCaption = False
        object EmptyCell: TPanel
          Left = 12
          Top = 0
          Width = 122
          Height = 138
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          ShowCaption = False
          object EmptyLabel: TLabel
            Left = 0
            Top = 118
            Width = 122
            Height = 20
            Align = alBottom
            AutoSize = False
            Caption = 'Empty'
            Alignment = taCenter
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
            Tag = 0
            OnClick = TemplateClick
          end
          object EmptyThumb: TTMSFNCBloxControl
            Left = 0
            Top = 0
            Width = 122
            Height = 118
            Align = alClient
            TabOrder = 1
            Tag = 0
            TabStop = False
            Look = lkModern
            SnapGrid.Visible = False
            TopRuler.Visible = False
            LeftRuler.Visible = False
            Interaction.Zooming = False
            Interaction.ReadOnly = True
            OnClick = TemplateClick
          end
        end
        object FlowchartCell: TPanel
          Left = 142
          Top = 0
          Width = 122
          Height = 138
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          ShowCaption = False
          object FlowchartLabel: TLabel
            Left = 0
            Top = 118
            Width = 122
            Height = 20
            Align = alBottom
            AutoSize = False
            Caption = 'Flowchart'
            Alignment = taCenter
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
            Tag = 1
            OnClick = TemplateClick
          end
          object FlowchartThumb: TTMSFNCBloxControl
            Left = 0
            Top = 0
            Width = 122
            Height = 118
            Align = alClient
            TabOrder = 1
            Tag = 1
            TabStop = False
            Look = lkModern
            SnapGrid.Visible = False
            TopRuler.Visible = False
            LeftRuler.Visible = False
            Interaction.Zooming = False
            Interaction.ReadOnly = True
            OnClick = TemplateClick
          end
        end
      end
      object TemplateRow2: TPanel
        Left = 0
        Top = 184
        Width = 276
        Height = 138
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        ShowCaption = False
        object ProcessMapCell: TPanel
          Left = 12
          Top = 0
          Width = 122
          Height = 138
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          ShowCaption = False
          object ProcessMapLabel: TLabel
            Left = 0
            Top = 118
            Width = 122
            Height = 20
            Align = alBottom
            AutoSize = False
            Caption = 'Process map'
            Alignment = taCenter
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
            Tag = 2
            OnClick = TemplateClick
          end
          object ProcessMapThumb: TTMSFNCBloxControl
            Left = 0
            Top = 0
            Width = 122
            Height = 118
            Align = alClient
            TabOrder = 1
            Tag = 2
            TabStop = False
            Look = lkModern
            SnapGrid.Visible = False
            TopRuler.Visible = False
            LeftRuler.Visible = False
            Interaction.Zooming = False
            Interaction.ReadOnly = True
            OnClick = TemplateClick
          end
        end
        object OrgChartCell: TPanel
          Left = 142
          Top = 0
          Width = 122
          Height = 138
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          ShowCaption = False
          object OrgChartLabel: TLabel
            Left = 0
            Top = 118
            Width = 122
            Height = 20
            Align = alBottom
            AutoSize = False
            Caption = 'Org chart'
            Alignment = taCenter
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
            Tag = 3
            OnClick = TemplateClick
          end
          object OrgChartThumb: TTMSFNCBloxControl
            Left = 0
            Top = 0
            Width = 122
            Height = 118
            Align = alClient
            TabOrder = 1
            Tag = 3
            TabStop = False
            Look = lkModern
            SnapGrid.Visible = False
            TopRuler.Visible = False
            LeftRuler.Visible = False
            Interaction.Zooming = False
            Interaction.ReadOnly = True
            OnClick = TemplateClick
          end
        end
      end
      object TemplateRow3: TPanel
        Left = 0
        Top = 330
        Width = 276
        Height = 138
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        ShowCaption = False
        object UMLClassesCell: TPanel
          Left = 12
          Top = 0
          Width = 122
          Height = 138
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          ShowCaption = False
          object UMLClassesLabel: TLabel
            Left = 0
            Top = 118
            Width = 122
            Height = 20
            Align = alBottom
            AutoSize = False
            Caption = 'UML classes'
            Alignment = taCenter
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
            Tag = 4
            OnClick = TemplateClick
          end
          object UMLClassesThumb: TTMSFNCBloxControl
            Left = 0
            Top = 0
            Width = 122
            Height = 118
            Align = alClient
            TabOrder = 1
            Tag = 4
            TabStop = False
            Look = lkModern
            SnapGrid.Visible = False
            TopRuler.Visible = False
            LeftRuler.Visible = False
            Interaction.Zooming = False
            Interaction.ReadOnly = True
            OnClick = TemplateClick
          end
        end
        object NetworkCell: TPanel
          Left = 142
          Top = 0
          Width = 122
          Height = 138
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          ShowCaption = False
          object NetworkLabel: TLabel
            Left = 0
            Top = 118
            Width = 122
            Height = 20
            Align = alBottom
            AutoSize = False
            Caption = 'Network'
            Alignment = taCenter
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
            Tag = 5
            OnClick = TemplateClick
          end
          object NetworkThumb: TTMSFNCBloxControl
            Left = 0
            Top = 0
            Width = 122
            Height = 118
            Align = alClient
            TabOrder = 1
            Tag = 5
            TabStop = False
            Look = lkModern
            SnapGrid.Visible = False
            TopRuler.Visible = False
            LeftRuler.Visible = False
            Interaction.Zooming = False
            Interaction.ReadOnly = True
            OnClick = TemplateClick
          end
        end
      end
    end
    object Blox: TTMSFNCBloxControl
      Left = 288
      Top = 0
      Width = 516
      Height = 484
      Align = alClient
      TabOrder = 1
      Look = lkModern
      TopRuler.Visible = False
      LeftRuler.Visible = False
      OnModified = BloxModified
      OnAfterUndo = BloxUndoRedo
      OnAfterRedo = BloxUndoRedo
    end
  end
end
