{ 25/11/2011 22:54:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit URaveADR;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UARaveDatamodule, RpRenderPrinter, RpRenderCanvas, RpRenderPreview,
  RpRender, RpRenderRTF, RpDefine, RpRave, RpCon, RpConDS, DB, FIBDataSet,
  pFIBDataSet, FIBDatabase, pFIBDatabase, RpBase, RpSystem;

type

  TRaveADR = class(TARaveDM)
    srcADR: TDataSource;
    QADR: TpFIBDataSet;
    RvADR: TRvDataSetConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure RvADRValidateRow(Connection: TRvCustomConnection;var ValidRow: Boolean);
  protected
    function  GetrequeteBrForm: String; Override;
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation
{$R *.dfm}
 uses
    UMad,CtnDbTools,CtnConsts,SqlTxtRtns, //Ajouter le nom de l'unité du browse
    UmadADR;

procedure TRaveADR.DataModuleCreate(Sender: TObject);
begin
  inherited;
  FMasterOne:=QADR;//ajt desc
  FNomRapport:='RvADR';//Nom du rapport à imprimer si plusieurs.
end;

function TRaveADR.GetrequeteBrForm: String;
begin
   //Va chercher la requête du browser dans le module de départ.
   //FibBRdataset.selectSql.text;
   result:=madADR.BADR.SelectSQL.Text;
end;

   (*procedure TRaveADR.preparerapport;
     begin
     prepareRapportADR;
     end; *)

procedure TRaveADR.RvADRValidateRow(Connection: TRvCustomConnection; var ValidRow: Boolean);
begin
   inherited;
   // self.rafraichitDetails; //Pour mémoire pas de détails pour l'instant.
end;


end.



(* Sert que pour le déboguage
procedure TRaveADR.PrepareRapportADR;
var
  s : string;
  i,j:integer;
begin

  if (QADR.Database=nil) then
  begin
      CreateQuery(self,QADR,stAliasHector_Base,nil);
      QADR.Unidirectional := false;
      TransactionActive (QADR.Transaction);
  end;
  //run
  with QADR do
  begin
    Active := false;
    SelectSQL.Text:=MadADR.BADR.SelectSQL.Text;
       try
          QADR.Prepare;
          Active := true;
       except
          TransactionCommit(QADR.Transaction);
          exit;
       end;
  end;
       Rapport.Open;
       Rapport.selectReport( 'RvADR',false); //Attention : sort toutes les pages....
       Rapport.execute;
       rapport.Close;
       TransactionCommit(QADR.Transaction);
end; *)


