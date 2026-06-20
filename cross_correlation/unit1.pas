unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, TAGraph, TAFuncSeries, TASeries, Forms, Controls,
  Graphics, Dialogs, StdCtrls, ComCtrls, math;

type
  arraybaru= array [-9999..9999] of extended;

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Chart1: TChart;
    Chart1BSplineSeries1: TBSplineSeries;
    Chart2: TChart;
    Chart2BarSeries1: TBarSeries;
    Chart2LineSeries1: TLineSeries;
    Chart3: TChart;
    Chart3BSplineSeries1: TBSplineSeries;
    Chart3BSplineSeries2: TBSplineSeries;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    TrackBar1: TTrackBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure impulse;
    procedure Unitstep;
    procedure corelation(sig1: arraybaru; sig2: arraybaru);
  private

  public

  end;

var
  Form1: TForm1;
  fs, jmldata, a1, f1, i, m, n, delta, p: integer;
  sinus, x, y, cr,stp, wn: arraybaru;
  a, b: extended;


implementation

{$R *.frm}

{ TForm1 }

procedure TForm1.Button1Click(Sender: TObject);
begin
  chart1bsplineseries1.clear;
  jmldata:= strtoint(edit1.text);
  fs:= strtoint(edit2.text);
  a1:= strtoint(edit3.Text);
  f1:= strtoint(edit4.Text);
  a:= strtofloat(edit5.Text);
  b:= strtofloat(edit6.Text);
  for i:= 0 to (jmldata- 1) do begin
    wn[i]:= (randg(a,b));
    sinus[i]:= (a1*sin(2*pi*f1*i/fs)) + wn[i];
    chart1bsplineseries1.AddXY(i, sinus[i]);
  end;

end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  corelation(sinus, x);
end;


procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  jmldata:= strtoint(edit1.text);
  trackbar1.Max:= jmldata;;
  chart2barseries1.Clear;
  impulse;
end;

procedure Tform1.impulse;
begin
  delta:= trackbar1.Position;
  label5.Caption:= inttostr(delta);
  jmldata:= strtoint(edit1.text);
  for i:= 0 to (jmldata-1) do
  begin
    if i = delta then
    x[i]:= 1 else
    x[i]:= 0;
    end;
  for i:= 0 to (jmldata-1) do
  begin
    chart2barseries1.AddXY(i, x[i]);
  end;
end;

procedure TForm1.Unitstep;
begin
  for p:= 0 to (jmldata-1) do
  begin
   if (p < 0) then
   begin
   stp[p]:= 0;
  end else
    if (p >= 0) then
   begin
   stp[p]:= 1;
  end;
  chart2lineseries1.AddXY(p, stp[p]);
  end;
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


{procedure Tform1.crosscorrelation;
begin
  for n:= 0 to (jmldata-1) do
  begin
  cr[n]:= 0;
  end;

  for n:= 0 to (jmldata-1) do
   begin
   cr[-n] := cr[0];
   x[-n]:= x[0];
   end;

  for n:= 0 to (jmldata-1) do
  begin
       for m:= 0 to (jmldata-1) do
        begin
        cr[n]:= cr[n] + (sinus[m]*x[m - n]);
        end;
       chart3bsplineseries1.AddXY(n,cr[n]);
  end;
end; }


end.




