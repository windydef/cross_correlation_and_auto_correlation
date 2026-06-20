object Form1: TForm1
  Left = 328
  Height = 430
  Top = 204
  Width = 849
  Caption = 'Form1'
  ClientHeight = 430
  ClientWidth = 849
  Color = clCream
  LCLVersion = '6.3'
  object Chart1: TChart
    Left = 176
    Height = 185
    Top = 32
    Width = 316
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'sequence (n)'
      end>
    BackColor = clCream
    Extent.XMax = 110
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlack
    Title.Text.Strings = (
      'Input Signal'
    )
    Title.Visible = True
    Color = clCream
    object Chart1BSplineSeries1: TBSplineSeries
      Pen.Color = clBlue
      Pointer.Visible = False
    end
  end
  object Button1: TButton
    Left = 8
    Height = 64
    Top = 280
    Width = 153
    Caption = 'SIGNAL'
    OnClick = Button1Click
    TabOrder = 1
  end
  object Chart2: TChart
    Left = 504
    Height = 185
    Top = 32
    Width = 324
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'sequence (n)'
      end>
    BackColor = clCream
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBackground
    Title.Text.Strings = (
      'Impulse Signal'
    )
    Title.Visible = True
    Color = clCream
    object Chart2BarSeries1: TBarSeries
      BarBrush.Color = clRed
      Depth = 1
    end
    object Chart2LineSeries1: TLineSeries
    end
  end
  object TrackBar1: TTrackBar
    Left = 504
    Height = 25
    Top = 224
    Width = 296
    Max = 100
    OnChange = TrackBar1Change
    Position = 0
    TabOrder = 3
  end
  object Label5: TLabel
    Left = 808
    Height = 15
    Top = 224
    Width = 7
    Caption = 'n'
    ParentColor = False
  end
  object Chart3: TChart
    Left = 176
    Height = 168
    Top = 256
    Width = 652
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'sequence(n)'
      end>
    BackColor = clCream
    Extent.XMin = -10
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Text.Strings = (
      'Cross Corelation'
    )
    Color = clCream
    object Chart3BSplineSeries1: TBSplineSeries
      Pointer.Pen.Color = clBlue
      Pointer.Pen.Width = 2
      Pointer.Visible = False
    end
    object Chart3BSplineSeries2: TBSplineSeries
      Pen.Color = clRed
      Pointer.Pen.Color = clRed
      Pointer.Visible = False
    end
  end
  object GroupBox1: TGroupBox
    Left = 8
    Height = 88
    Top = 184
    Width = 153
    Caption = 'White Noise'
    ClientHeight = 68
    ClientWidth = 149
    TabOrder = 5
    object Label6: TLabel
      Left = 10
      Height = 15
      Top = 8
      Width = 30
      Caption = 'Mean'
      ParentColor = False
    end
    object Edit5: TEdit
      Left = 64
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
    end
    object Edit6: TEdit
      Left = 64
      Height = 23
      Top = 40
      Width = 80
      TabOrder = 1
    end
    object Label7: TLabel
      Left = 10
      Height = 15
      Top = 40
      Width = 36
      Caption = 'St. Dev'
      ParentColor = False
    end
  end
  object Button2: TButton
    Left = 8
    Height = 72
    Top = 352
    Width = 153
    Caption = 'CROSS CORELATION'
    Color = clMenuHighlight
    OnClick = Button2Click
    TabOrder = 6
  end
  object GroupBox2: TGroupBox
    Left = 8
    Height = 152
    Top = 24
    Width = 153
    Caption = 'Input Signal'
    ClientHeight = 132
    ClientWidth = 149
    TabOrder = 7
    object Edit1: TEdit
      Left = 64
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 64
      Height = 23
      Top = 40
      Width = 80
      TabOrder = 1
    end
    object Edit3: TEdit
      Left = 64
      Height = 23
      Top = 72
      Width = 80
      TabOrder = 2
    end
    object Edit4: TEdit
      Left = 64
      Height = 23
      Top = 104
      Width = 80
      TabOrder = 3
    end
    object Label1: TLabel
      Left = 8
      Height = 15
      Top = 8
      Width = 24
      Caption = 'Data'
      ParentColor = False
    end
    object Label2: TLabel
      Left = 8
      Height = 15
      Top = 40
      Width = 11
      Caption = 'Fs'
      ParentColor = False
    end
    object Label3: TLabel
      Left = 8
      Height = 15
      Top = 72
      Width = 29
      Caption = 'Amp.'
      ParentColor = False
    end
    object Label4: TLabel
      Left = 8
      Height = 15
      Top = 104
      Width = 23
      Caption = 'Freq'
      ParentColor = False
    end
  end
  object Label8: TLabel
    Left = 336
    Height = 22
    Top = 0
    Width = 202
    Caption = 'CROSS CORELATION'
    Font.CharSet = ANSI_CHARSET
    Font.Height = -19
    Font.Name = 'Futura XBlk BT'
    Font.Pitch = fpVariable
    Font.Quality = fqDraft
    ParentColor = False
    ParentFont = False
  end
end
