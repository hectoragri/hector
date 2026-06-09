unit uRaveENRDNR;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,mad_raveeng, Vcl.ExtCtrls, Vcl.DBCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, RpCon, RpConDS, RpRender,
  RpRenderCanvas, RpRenderPreview, RpDefine, RpRave;

type
  TfrmRaveEnrDnr = class(TForm)
    Button1: TButton;
    Rv: TRvProject;
    RvRenderPreview1: TRvRenderPreview;
    RvEnr: TRvDataSetConnection;
    RvDnr: TRvDataSetConnection;
    DIC: TRvDataSetConnection;
    procedure Button1Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure execReport(sql:String='');
  end;

var
  frmRaveEnrDnr: TfrmRaveEnrDnr;

implementation

{$R *.dfm}

procedure TfrmRaveEnrDnr.Button1Click(Sender: TObject);
begin
   execReport;
end;

procedure TfrmRaveEnrDnr.execReport(sql: String);
begin
   if not assigned( raveENG)  then
   begin
      raveEng:= TraveEng.Create(self);
      raveEng.Prepare;
   end;
   RaveENG.ENR.Open;
   RV.Active:=true;
   RV.Execute;
end;

end.
