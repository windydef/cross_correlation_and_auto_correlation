unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, Vcl.StdCtrls,
  Vcl.Mask, Vcl.ComCtrls, VCLTee.TeEngine, VCLTee.TeeSurfa, Vcl.ExtCtrls,
  VCLTee.TeeProcs, VCLTee.Chart;

type
  TForm1 = class(TForm)
    TrackBar1: TTrackBar;
    TrackBar2: TTrackBar;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    MaskEdit1: TMaskEdit;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText5: TStaticText;
    Chart1: TChart;
    Series1: TSurfaceSeries;
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar2Change(Sender: TObject);
    procedure kernel2;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  i, k,fs: integer;
  h2: array [0..9999,0..9999] of extended;
  r, c: extended;
  tau1: integer = 100;
  tau2: integer = 100;

implementation

{$R *.dfm}

procedure Tform1.kernel2;
begin
  series1.Clear;
r:= trackbar1.Position;
c:= trackbar2.Position;
fs:= strtoint(maskedit1.Text);
for i := 0 to tau1 do
begin
  for k := 0 to tau2 do
  begin
    h2[i,k]:=sqr(1/((r*1000)*(c*0.000001)))*exp(-(i/fs + k/fs)/((r*1000)*(c*0.000001)));
    series1.AddXYZ(i,h2[i,k],k);
    end;
    end;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
   statictext3.Caption:= inttostr(trackbar1.Position);
   kernel2;
end;

procedure TForm1.TrackBar2Change(Sender: TObject);
begin
statictext4.Caption:= inttostr(trackbar2.Position);
kernel2;
end;

end.
