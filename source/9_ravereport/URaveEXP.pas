{ 25/11/2011 22:54:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit URaveEXP;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UARaveDatamodule, RpRave, RpRenderPrinter, RpRenderCanvas,
  RpRenderPreview, RpDefine, RpRender, RpRenderRTF, DB, RpCon, RpConDS,
  FIBDataSet, pFIBDataSet, RpBase, RpSystem;

type
  TRaveEXP = class(TARaveDM)
    QEXP: TpFIBDataSet;
    RvEXP: TRvDataSetConnection;
    srcEXP: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Déclarations privées }
  protected
     function  GetrequeteBrForm: String; Override;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
    UMad,CtnDbTools,CtnConsts,SqlTxtRtns, //Ajouter le nom de l'unité du browse
    UmadEXP;


    

procedure TRaveEXP.DataModuleCreate(Sender: TObject);
begin
   inherited;
   FMasterOne:=QEXP;//ajt desc
   FNomRapport:='RvEXP';//Nom du rapport à imprimer si plusieurs.
end;

 //Va chercher la requête du browser dans le module de départ.
function TRaveEXP.GetrequeteBrForm: String;
begin
   result:=madEXP.BEXP.SelectSQL.Text;
end;

end.

