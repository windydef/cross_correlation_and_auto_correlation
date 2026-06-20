unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, TAGraph, TAFuncSeries, Forms, Controls, Graphics,
  Dialogs, StdCtrls, ComCtrls, math;

type
  arraybaru= array [-99999..99999] of extended;

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Chart1: TChart;
    Chart1BSplineSeries1: TBSplineSeries;
    Chart2: TChart;
    Chart2BSplineSeries1: TBSplineSeries;
    Chart3: TChart;
    Chart3BSplineSeries1: TBSplineSeries;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ScrollBar1: TScrollBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure inputsignal;
    procedure outputsignal;
    procedure corelation(sig1: arraybaru; sig2: arraybaru);
    procedure ScrollBar1Change(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  A, f, stdev, mean, Ay, Fy: extended;
  fs, jmldata, k: integer;
  i, j, h, m, n: integer;
  w, x, y, cr, Yy, wn2: arraybaru;
  mean2, stdev2: extended;
implementation

{$R *.frm}

procedure Tform1.inputsignal;
begin
  chart1bsplineseries1.Clear;
  A:= strtofloat(edit1.Text);
  f:= strtofloat(edit2.Text);
  mean:= strtofloat(edit3.Text);
  stdev:= strtofloat(edit4.Text);
  jmldata:= strtoint(edit5.Text);
  fs:= strtoint(edit6.Text);

  for i:= 0 to (jmldata-1) do
 begin
  w[i]:= 0;
  x[i]:= 0;
 end;

  for i:= 0 to (jmldata-1) do
  begin
    w[i]:= randg(mean, stdev);
    x[i]:= (A* sin(2*pi*f*i/fs)) + w[i];
    chart1bsplineseries1.AddXY(i, x[i]);
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  inputsignal;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
 chart2bsplineseries1.Clear;
 Ay:= strtofloat(edit7.Text);
 Fy:= strtofloat(edit8.Text);

 for i:= 0 to (jmldata-1) do
 begin
  Yy[i]:= 0;
 end;

 for i:= 0 to (jmldata-1) do
 begin
   Yy[i]:= (Ay*sin(2*pi*Fy*i/fs));
   chart2bsplineseries1.AddXY(i, Yy[i]);
 end;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
 corelation(x,yy)
end;


procedure TForm1.Button1Click(Sender: TObject);
begin
  corelation(x,x);
end;

procedure Tform1.outputsignal;
begin
  chart2bsplineseries1.Clear;
  k:= scrollbar1.Position;

  for i:= 0 to (jmldata-1) do
  begin
    x[-i]:= x[0];
  end;

  for i:= 0 to (jmldata-1) do
  begin
    y[i]:= 0;
  end;

  for i:= 0 to (jmldata-1) do
  begin
    y[i]:= x[i-k];
    chart2bsplineseries1.AddXY(i, y[i]);
  end;
end;


procedure TForm1.ScrollBar1Change(Sender: TObject);
begin
  jmldata:= strtoint(edit5.Text);
  scrollbar1.Max:= jmldata;
  label1.Caption:= 'K='+ inttostr(scrollbar1.Position);
  outputsignal;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  corelation(y,x);
end;

procedure Tform1.corelation(sig1: arraybaru; sig2: arraybaru);
begin
  chart3bsplineseries1.Clear;
   for i:= 0 to (jmldata-1) do
   begin
   cr[i] := cr[0];
   sig2[-i]:= sig2[0];
   end;

  for n:= 0 to (jmldata-1) do
  begin
       for m:= 0 to (jmldata-1) do
        begin
        cr[n]:= cr[n] + (sig1[m]*sig2[m - n]);
        end;
       chart3bsplineseries1.AddXY(n,cr[n]);
  end;

  for i:= 0 to (jmldata-1) do
   begin
     cr[i]:= 0;
   end;
end;


end.

