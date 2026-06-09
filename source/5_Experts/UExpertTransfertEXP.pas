{ 12/02/2015 20:25:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.26)  }
{ 18/04/2012 20:38:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UExpertTransfertEXP;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, Data.DB, HeCtn,umadEXP,
  CtnHecBib50Lib, Vcl.Grids, dbgridsVert, dbGridVertPlus, Vcl.StdCtrls,
  FIBQuery, pFIBQuery, FIBDataSet, pFIBDataSet, CtnHecExp50Lib;

type
  TExpertTransfertEXP = class(TAexpert)
    grCible: TDBControlGridVert;
    BIB_CibleEXP: TCtnHECBIB50;
    sBIB_cible: TDataSource;
    setBib_Cible: TCtnDataSet;
    setBib_CibleIdentObjEx: TStringField;
    Label1: TLabel;
    grSource: TDBControlGridVert;
    Label2: TLabel;
    ckTransfererParcelles: TCheckBox;
    ckTransfererEssais: TCheckBox;
    ckSupprimerAdresses: TCheckBox;
    ckSupprimerExploitation: TCheckBox;
    Label3: TLabel;
    Effecteur: TpFIBQuery;
    DBControlGridVert1: TDBControlGridVert;
    Label4: TLabel;
    SetEXPBaseEXP: TCtnDataSet;
    EXPCible: TCtnHECEXP50;
    SEXPBaseEXP: TDataSource;
    ckTransfertInformations: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure grCibleCloseUp(Sender: TObject; FieldName: string);
    procedure ckTransfererParcellesClick(Sender: TObject);
  private
    { Déclarations privées }
    function ExecSQL(sql:TstringList):string;
    function GetQueryResult(sql: string): String;

  public
    { Déclarations publiques }
  end;



implementation

uses
   CtnFibDB,ctnDbTools,ctnConsts,uBrExp, UMADLookup;


{$R *.dfm}


procedure TExpertTransfertEXP.btn_okClick(Sender: TObject);
var
  fichier:string;
  source,Cible,idEnqueteSite:string;
  IdAdresse, idpaiement : integer;
  Ordres:TStringList;

begin
  inherited;
  //si rien n'est sélectionné on ne fait rien
	 if not
			(ckTransfertInformations.Checked or
			ckTransfererParcelles.checked or
			ckTransfererEssais.Checked or
			ckSupprimerExploitation.Checked or
			ckSupprimerAdresses.checked)
	 then
      begin
         ShowMessage('Aucune action possible : Vous n''avez coché aucune case');
         modalResult:=mrNone;
         exit;
      end;

   //si la cible égale la source
   if (Bib_CibleExp.IdentObjEx=MADExp.EXPBaseEXP.IdentObj) then
   begin
      ShowMessage('Erreur de saisie : La cible est égale à la source : '+Bib_CibleExp.IdentObjEx);
      ModalResult:=mrNone;
      exit;
	 end;


//ichier:='.\ScriptTransfert_'+FormatDateTime('yyyymmdd',date)+'.txt';

	Ordres:=TStringList.Create;
	try
	Cible:=Bib_CibleEXP.IdentObjEx;
	Source:=MADExp.EXPBaseEXP.IdentObj;
	//1-Transfert des parcelles
	if ckTransfererParcelles.checked then
		Ordres.Add('UPDATE HECPAR50 SET IdentObjEX='''+Cible+''' WHERE IdentObjEX='''+Source+'''');
	//2-Transfert des essais
	if ckTransfererEssais.Checked then
		Ordres.Add('UPDATE HECBIB50 SET IdentObjEX='''+Cible+''' WHERE IdentObjEX='''+Source+'''');
	//3-Transfert des informations
	if ckTransfertInformations.Checked then
		Ordres.Add('UPDATE HECLOC50 SET IdentObj='''+Cible+''' WHERE IdentObj='''+Source+'''');
	//4-Suppression des adresses
  idAdresse := MadExp.ExpBaseEXP.IdAdresse;
	idPaiement := MadExp.ExpBaseEXP.IdPaiement;
	if ckSupprimerAdresses.checked then
	 begin
		 if not MadLookup.GetEXPExistforIdAdresse (IdAdresse) then
				Ordres.Add('DELETE FROM HECADR50 WHERE Idadresse='+intToStr(idadresse));
		 if not MadLookup.GetEXPExistforIdAdresse (IdPaiement) then
				Ordres.Add('DELETE FROM HECADR50 WHERE Idadresse='+intToStr(idPaiement));
	 end;
	ExecSQL(Ordres);
	//5-Suppression de l'exploitation source
	if ckSupprimerExploitation.Checked then
		 TBrExp(owner).MoinsClick (sender);

//			Ordres.Add('UPDATE HECEXPUSAGE SET IdentObj='''+Cible+''' WHERE IdentObj='''+Source+'''');
//		idEnqueteSite:=self.GetQueryResult('SELECT IDENQUETESITE FROM HECEXPUSAGE WHERE IdentObj='''+Source+'''');
//		if idEnqueteSite<>'' then
//		 begin
//			 Ordres.Add('UPDATE HECEXPUSAGE SET IdenqueteSite='''+idEnqueteSite+''' WHERE IdentObj='''+Cible+'''');
//		 end;
		//rattachement des usages : préciser
//    Ordres.Add('UPDATE HECEXPUSAGE SET IdentObj='''+Cible+''' WHERE IdentObj='''+Source+'''');
	finally
   ordres.free;
   ordres:=nil;
  end;
end;

function TExpertTransfertEXP.ExecSQL(sql:TStringList): string;
Var i : Integer;
begin
	result:='';
	try
	 for I := 0 to sql.Count-1 do
		begin
			effecteur.Close;
			effecteur.SQL.Clear;
			effecteur.SQL.Add(sql[i]);
			effecteur.Transaction.Active := true;
			effecteur.ExecQuery;
		end;

//   effecteur.SQL.AddStrings(sql);
//	 effecteur.Transaction.Active := true;
//	 effecteur.ExecQuery;
	except
    on e:Exception do
    begin
      effecteur.Transaction.RollBack;
      effecteur.Transaction.Active := true;
      Abort;
      result:=e.Message;
    end;
  end;
  sql.Clear;
  effecteur.Transaction.Commit;
end;


//pour petite requête rapide - obtention de données ponctuelles
function TExpertTransfertEXP.GetQueryResult(sql:string):String;
var
 req:TpFIBDataset;
begin
  result:='';
  req:=TpFIBDataset.Create(self);
  try
  CreateQuery(self,req,stAliasHector_base,nil);
  req.SelectSQL.Add(sql);
  req.Active := TRUE;
  if req.RecordCount=0 then begin req.Free; exit; end else
  if req.RecordCount=1 then
  begin
     result:=req.Fields[0].AsString;
     req.Free;
     exit;
  end;
  if req.RecordCount>1 then
  begin
     req.First;
     while not req.Eof do
     begin
        result:=result+req.Fields[0].AsString+' ';
        req.Next;
     end;
     result:=trim(result);
  end;
  finally
   req.Free;
  end;
end;



procedure TExpertTransfertEXP.FormCreate(Sender: TObject);
begin
  inherited;
  CreateQuery (self,TCtnFIBQuery(Effecteur),stAliasHector_Base,nil);
  TransactionActive(Effecteur.Transaction);
end;



procedure TExpertTransfertEXP.grCibleCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  btn_OK.Enabled:=(Bib_CibleExp.IdentObjEx<>'');
  ExpCible.IdentObj := Bib_CibleExp.IdentObjEx;
  EXPCible.Load;
end;

procedure TExpertTransfertEXP.ckTransfererParcellesClick(Sender: TObject);
begin
  inherited;
   btn_OK.Enabled:=(Bib_CibleExp.IdentObjEx<>'');
end;

end.
