object Form66: TForm66
  Left = 0
  Top = 0
  Caption = 'TMS FNC Blox Sample 2'
  ClientHeight = 904
  ClientWidth = 1160
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1160
    Height = 41
    Align = alTop
    TabOrder = 0
    object Button1: TButton
      Left = 8
      Top = 6
      Width = 113
      Height = 25
      Caption = 'Export To Image'
      TabOrder = 0
      OnClick = Button1Click
    end
  end
  object TMSFNCBloxControl1: TTMSFNCBloxControl
    Left = 0
    Top = 41
    Width = 1160
    Height = 863
    Align = alClient
    ParentDoubleBuffered = False
    DoubleBuffered = True
    TabOrder = 1
    Stroke.Width = 1.000000000000000000
    SnapGrid.Stroke.Style = ssDot
    TopRuler.Font.Size = 12.000000000000000000
    TopRuler.Size = 19
    LeftRuler.Font.Size = 12.000000000000000000
    LeftRuler.Size = 19
  end
end
