object Form1: TForm1
  Left = 157
  Height = 437
  Top = 71
  Width = 1011
  Caption = 'Form1'
  ClientHeight = 437
  ClientWidth = 1011
  Color = clCream
  LCLVersion = '6.3'
  object GroupBox1: TGroupBox
    Left = 8
    Height = 56
    Top = 40
    Width = 240
    Caption = 'Sinus'
    ClientHeight = 36
    ClientWidth = 236
    TabOrder = 0
    object Edit1: TEdit
      Left = 32
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 152
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 1
    end
    object Label6: TLabel
      Left = 4
      Height = 15
      Top = 16
      Width = 26
      Caption = 'Amp'
      ParentColor = False
    end
    object Label7: TLabel
      Left = 123
      Height = 15
      Top = 16
      Width = 26
      Caption = 'Freq.'
      ParentColor = False
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Height = 57
    Top = 104
    Width = 240
    Caption = 'White Noise'
    ClientHeight = 37
    ClientWidth = 236
    TabOrder = 1
    object Edit4: TEdit
      Left = 152
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
    end
    object Edit3: TEdit
      Left = 32
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 1
    end
    object Label4: TLabel
      Left = 0
      Height = 15
      Top = 16
      Width = 30
      Caption = 'Mean'
      ParentColor = False
    end
    object Label5: TLabel
      Left = 128
      Height = 15
      Top = 16
      Width = 21
      Caption = 'St.D'
      ParentColor = False
    end
  end
  object Edit5: TEdit
    Left = 40
    Height = 23
    Top = 168
    Width = 80
    TabOrder = 2
  end
  object Edit6: TEdit
    Left = 160
    Height = 23
    Top = 168
    Width = 80
    TabOrder = 3
  end
  object ScrollBar1: TScrollBar
    Left = 48
    Height = 17
    Top = 248
    Width = 200
    Max = 1000
    PageSize = 0
    Position = 61
    TabOrder = 4
    OnChange = ScrollBar1Change
  end
  object Button1: TButton
    Left = 40
    Height = 45
    Top = 272
    Width = 104
    Caption = 'Auto correlation'
    OnClick = Button1Click
    TabOrder = 5
  end
  object Chart1: TChart
    Left = 264
    Height = 184
    Top = 40
    Width = 364
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clCream
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBackground
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Input Signal'
    )
    Title.Visible = True
    Color = clCream
    object Chart1BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
  end
  object Chart2: TChart
    Left = 632
    Height = 184
    Top = 40
    Width = 368
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clCream
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBackground
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Output Signal'
    )
    Title.Visible = True
    Color = clCream
    object Chart2BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
  end
  object Button2: TButton
    Left = 144
    Height = 45
    Top = 272
    Width = 104
    Caption = 'Cross Corelation'
    OnClick = Button2Click
    TabOrder = 8
  end
  object Button3: TButton
    Left = 8
    Height = 36
    Top = 200
    Width = 240
    Caption = 'Generate'
    OnClick = Button3Click
    TabOrder = 9
  end
  object Chart3: TChart
    Left = 264
    Height = 196
    Top = 222
    Width = 736
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clCream
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clMenuText
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Corelation'
    )
    Title.Visible = True
    Color = clCream
    object Chart3BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
  end
  object Label1: TLabel
    Left = 8
    Height = 15
    Top = 250
    Width = 18
    Caption = 'K= '
    ParentColor = False
  end
  object Label2: TLabel
    Left = 8
    Height = 15
    Top = 176
    Width = 24
    Caption = 'Data'
    ParentColor = False
  end
  object Label3: TLabel
    Left = 144
    Height = 15
    Top = 176
    Width = 11
    Caption = 'Fs'
    ParentColor = False
  end
  object GroupBox3: TGroupBox
    Left = 8
    Height = 90
    Top = 328
    Width = 240
    Caption = 'Output Signal (manual input)'
    ClientHeight = 70
    ClientWidth = 236
    TabOrder = 11
    object Edit7: TEdit
      Left = 24
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
    end
    object Edit8: TEdit
      Left = 24
      Height = 23
      Top = 40
      Width = 80
      TabOrder = 1
    end
    object Button4: TButton
      Left = 120
      Height = 24
      Top = 7
      Width = 107
      Caption = 'Generate'
      OnClick = Button4Click
      TabOrder = 2
    end
    object Button5: TButton
      Left = 120
      Height = 25
      Top = 40
      Width = 107
      Caption = 'Cross Corelation'
      OnClick = Button5Click
      TabOrder = 3
    end
    object Label8: TLabel
      Left = 4
      Height = 15
      Top = 16
      Width = 14
      Caption = 'Ay'
      ParentColor = False
    end
    object Label9: TLabel
      Left = 4
      Height = 15
      Top = 48
      Width = 12
      Caption = 'Fy'
      ParentColor = False
    end
  end
  object Label10: TLabel
    Left = 448
    Height = 22
    Top = 8
    Width = 129
    Caption = 'CORELATION'
    Font.CharSet = ANSI_CHARSET
    Font.Height = -19
    Font.Name = 'Futura XBlk BT'
    Font.Pitch = fpVariable
    Font.Quality = fqDraft
    ParentColor = False
    ParentFont = False
  end
end
