object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 387
  ClientWidth = 576
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object TrackBar1: TTrackBar
    Left = 152
    Top = 296
    Width = 400
    Height = 33
    Max = 100
    Min = 1
    Position = 1
    TabOrder = 0
    OnChange = TrackBar1Change
  end
  object TrackBar2: TTrackBar
    Left = 152
    Top = 345
    Width = 400
    Height = 32
    Max = 100
    Min = 1
    Position = 1
    TabOrder = 1
    OnChange = TrackBar2Change
  end
  object StaticText3: TStaticText
    Left = 558
    Top = 284
    Width = 4
    Height = 4
    TabOrder = 2
  end
  object StaticText4: TStaticText
    Left = 558
    Top = 335
    Width = 4
    Height = 4
    TabOrder = 3
  end
  object MaskEdit1: TMaskEdit
    Left = 25
    Top = 345
    Width = 121
    Height = 21
    TabOrder = 4
    Text = '1000'
  end
  object StaticText1: TStaticText
    Left = 25
    Top = 322
    Width = 75
    Height = 17
    Caption = 'Freq. Sampling'
    TabOrder = 5
  end
  object StaticText2: TStaticText
    Left = 160
    Top = 273
    Width = 97
    Height = 17
    Caption = 'Resistance (k Ohm)'
    TabOrder = 6
  end
  object StaticText5: TStaticText
    Left = 160
    Top = 331
    Width = 76
    Height = 17
    Caption = 'Capasitor (u F)'
    TabOrder = 7
  end
  object Chart1: TChart
    Left = 25
    Top = 8
    Width = 527
    Height = 250
    BackWall.Brush.Gradient.Direction = gdBottomTop
    BackWall.Brush.Gradient.EndColor = clWhite
    BackWall.Brush.Gradient.StartColor = 15395562
    BackWall.Brush.Gradient.Visible = True
    BackWall.Transparent = False
    Foot.Font.Color = clBlue
    Foot.Font.Name = 'Verdana'
    Gradient.Direction = gdBottomTop
    Gradient.EndColor = clWhite
    Gradient.MidColor = 15395562
    Gradient.StartColor = 15395562
    Gradient.Visible = True
    LeftWall.Color = 14745599
    Legend.Font.Name = 'Verdana'
    Legend.Shadow.Transparency = 0
    Legend.Visible = False
    RightWall.Color = 14745599
    Title.Font.Name = 'Verdana'
    Title.Text.Strings = (
      'Kernel Orde 2')
    BottomAxis.Axis.Color = 4210752
    BottomAxis.Grid.Color = 11119017
    BottomAxis.LabelsFormat.Font.Name = 'Verdana'
    BottomAxis.TicksInner.Color = 11119017
    BottomAxis.Title.Font.Name = 'Verdana'
    Chart3DPercent = 100
    DepthAxis.Axis.Color = 4210752
    DepthAxis.Grid.Color = 11119017
    DepthAxis.Inverted = True
    DepthAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthAxis.TicksInner.Color = 11119017
    DepthAxis.Title.Font.Name = 'Verdana'
    DepthTopAxis.Axis.Color = 4210752
    DepthTopAxis.Grid.Color = 11119017
    DepthTopAxis.Inverted = True
    DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthTopAxis.TicksInner.Color = 11119017
    DepthTopAxis.Title.Font.Name = 'Verdana'
    LeftAxis.Axis.Color = 4210752
    LeftAxis.Grid.Color = 11119017
    LeftAxis.LabelsFormat.Font.Name = 'Verdana'
    LeftAxis.TicksInner.Color = 11119017
    LeftAxis.Title.Caption = 'Tau 1'
    LeftAxis.Title.Font.Name = 'Verdana'
    RightAxis.Axis.Color = 4210752
    RightAxis.Grid.Color = 11119017
    RightAxis.LabelsFormat.Font.Name = 'Verdana'
    RightAxis.TicksInner.Color = 11119017
    RightAxis.Title.Caption = 'Tau 2'
    RightAxis.Title.Font.Name = 'Verdana'
    TopAxis.Axis.Color = 4210752
    TopAxis.Grid.Color = 11119017
    TopAxis.LabelsFormat.Font.Name = 'Verdana'
    TopAxis.TicksInner.Color = 11119017
    TopAxis.Title.Font.Name = 'Verdana'
    View3DOptions.Elevation = 338
    View3DOptions.Orthogonal = False
    View3DOptions.Rotation = 307
    View3DOptions.Zoom = 56
    TabOrder = 8
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series1: TSurfaceSeries
      HoverElement = []
      Selected.Hover.Visible = False
      SideBrush.Style = bsClear
      XValues.Name = 'X'
      XValues.Order = loNone
      YValues.Name = 'Y'
      YValues.Order = loNone
      ZValues.Name = 'Z'
      ZValues.Order = loNone
    end
  end
end
