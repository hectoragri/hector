{ 08/06/2013 23:50:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:21:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:03:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/06/2004 17:44:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UMADDesh;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, FIBDataSet,pFIBDataset,
//  FIBTables,
  HeCtn, CtnHecBetDes50Lib, CtnHecPro50Lib,
  CtnHecTPR50Lib, CtnHecMac50Lib, CtnHecMat50Lib, Informations;

type
  TMADDesh = class(TDataModule)
    BDesh: TpFIBDataSet;
    SBDesh: TDataSource;
    BETDES: TCtnHECBETDES50;
    setBETDES: TCtnDataSet;
    SBETDES: TDataSource;
    LPRO: TCtnObjectList;
    PRO: TCtnHECPRO50;
    setPRO: TCtnDataSet;
    SPRO: TDataSource;
    BDeshIDENTOBJ: TFIBStringField;
    BDeshIDOBJLOC: TIntegerField;
    BDeshIDTRAITEMENT: TIntegerField;
    BDeshIDRECORD: TIntegerField;
    BDeshIDQUESTIONNAIRE: TIntegerField;
    BDeshDATECREATION: TDateTimeField;
    BDeshIDAUTEUR: TIntegerField;
    BDeshIDTRIBU: TIntegerField;
    BDeshSELECTIVITE: TFloatField;
    BDeshEFFICACITE: TFloatField;
    BDeshCODEREGION: TFIBStringField;
    BDeshPROFILCOMPO: TIntegerField;
    BDeshTribu: TStringField;
    BDeshNiveauTraitement: TStringField;
    BDeshIDTYPDES: TIntegerField;
    BDeshCOMMENTAIRE: TMemoField;
    BDeshIBU: TpFIBDataSet;
    SBDeshIBU: TDataSource;
    BDeshIBUNomTribu: TStringField;
    BDeshIBUIDTRIBU: TIntegerField;
    BDeshIBUCodeRegion: TStringField;
    MSelMelRegion: TMasterCtnSelectMelange;
    SelMelRegion: TCtnSelectMelange;
    LSelMelRegion: TCtnObjectList;
    SetSelMelRegion: TCtnDataSet;
    SSelMelRegion: TDataSource;
    MSelMelParis: TMasterCtnSelectMelange;
    SelMelParis: TCtnSelectMelange;
    LSelMelParis: TCtnObjectList;
    SetSelMelParis: TCtnDataSet;
    SSelMelParis: TDataSource;
    BDeshIBUCodeRegion2: TStringField;
    MMAC: TMasterCtnHECMAC50;
    MAC: TCtnHECMAC50;
    LMAC: TCtnObjectList;
    MAT: TCtnHECMAT50;
    SetSelMelRegionIdStadeMin: TIntegerField;
    SetSelMelRegionNomStadeMin: TStringField;
    SetSelMelRegionNomStadeMax: TStringField;
    SetSelMelRegionIdTribu: TIntegerField;
    SetSelMelRegionCodeRegionPropose: TStringField;
    SetSelMelRegionCodeRegionSelect: TStringField;
    SetSelMelRegionIDTYPDES: TIntegerField;
    SetSelMelRegionIDTRAITEMENT: TIntegerField;
    SetSelMelRegionMELRED: TStringField;
    SetSelMelRegionEFFICACITE: TFloatField;
    SetSelMelRegionSELECTIVITE: TFloatField;
    SetSelMelRegionSELECTED: TBooleanField;
    SetSelMelRegionPROFILCOMPO: TIntegerField;
    SetSelMelRegionIDOBJLOC: TIntegerField;
    SetSelMelRegionIDRECORD: TIntegerField;
    SetSelMelRegionIDENTOBJ: TStringField;
    SetSelMelRegionIdStadeMax: TIntegerField;
    SetSelMelParisCodeRegionPropose: TStringField;
    SetSelMelParisCodeRegionSelect: TStringField;
    SetSelMelParisIdTribu: TIntegerField;
    SetSelMelParisIDRECORD: TIntegerField;
    SetSelMelParisIDENTOBJ: TStringField;
    SetSelMelParisIDTYPDES: TIntegerField;
    SetSelMelParisIDTRAITEMENT: TIntegerField;
    SetSelMelParisIDSTADEMIN: TIntegerField;
    SetSelMelParisIDSTADEMAX: TIntegerField;
    SetSelMelParisMELRED: TStringField;
    SetSelMelParisEFFICACITE: TFloatField;
    SetSelMelParisSELECTIVITE: TFloatField;
    SetSelMelParisSELECTED: TBooleanField;
    SetSelMelParisPROFILCOMPO: TIntegerField;
    SetSelMelParisIDOBJLOC: TIntegerField;
    SetSelMelParisNomStadeMin: TStringField;
    SetSelMelParisNomStadeMax: TStringField;
    FIBDSDoseProduit: TpFIBDataSet;
    FIBDSDoseProduitBis: TpFIBDataSet;
    procedure BDeshAfterScroll(DataSet: TDataSet);
    procedure BDeshCalcFields(DataSet: TDataSet);
    procedure setPROAfterInsert(DataSet: TDataSet);
    procedure BDeshIBUCalcFields(DataSet: TDataSet);
    procedure BDeshIBUAfterScroll(DataSet: TDataSet);
    procedure SetSelMelRegionCalcFields(DataSet: TDataSet);
    procedure SetSelMelRegionAfterScroll(DataSet: TDataSet);
    procedure SetSelMelParisCalcFields(DataSet: TDataSet);
    procedure SetSelMelParisAfterScroll(DataSet: TDataSet);
    procedure BDeshIBUBeforeScroll(DataSet: TDataSet);
    
    procedure ChangerDoseBetsy(DataSet: TFIBDataSet; const IdProduit : string; const IdUnite : string; const Dose : string; const NouvelleIdUnite : integer);
    procedure ChangerDoseProduitBetsy(DataSet: TFIBDataSet; const IdProduit : string; const IdUnite : string; const Dose : string; const NouveauIdProduit : integer; const NouvelleIdUnite : integer; const NouvelleDose : real);
  private
    { Déclarations privées }
    FCodeRegion : string;
  public
    { Déclarations publiques }
    FidentObj_Melange : string;
(*    Fidobjloc_Melange : integer;
    Fidtraitement_Melange : integer;
    Fidtypdes_Melange : integer;  *)
    FMelange_region : boolean;
    procedure Prepare;
    procedure PrepareQueryBetsySommeProduit;
    procedure PrepareQueryDesh (QueryChanged, QueryActive : boolean; aLocalChercheText : string; SQLWhereClause : TStringList;RechercheLibre : string; TypeRechercheLibre : integer);
  end;

var
  MADDesh: TMADDesh;

implementation

uses
  UMADLogin,CtnDbTools, UMAD,IdDictios,Dictios,Constantes,CtnConsts,UMessages;

{$R *.DFM}

procedure TMadDesh.Prepare;
var
  S : string;
  i : integer;

begin
  FCodeRegion := CtnDbTools.CodeRegion;
  //det BDESH
  CreateQuery (self,BDESH,stAliasHector_Base,nil);
  BDESH.Unidirectional := false;
  BDESH.Transaction.Active := true;

  with BDESH,MADLogin do
  begin
    Active := false;
    S := '';
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hecbetdes50');
    if (not Param.isAdministrateur) and (not Param.isSiege) then
       begin
         SelectSQL.Add ('where');
         S := '(';
         for i := 1 to length (Param.DroitRegion) do
         begin
           if i = Length (Param.DroitRegion) then
            S := S+'CodeRegion='''+copy (Param.DroitRegion,i,1)+''')'
          else
            S := S + 'CodeRegion='''+copy (Param.DroitRegion,i,1)+''' or ';
          end;
       end;
    SelectSQL.Add (S);
    SelectSQL.Add ('order by idtribu, coderegion,idtraitement');
//    InternalPrepare;
    Prepare;
  end;

//detail DesIBU
  CreateQuery (self,BDESHIbu,stAliasHector_Base,nil);
  BDESHIBU.Unidirectional := false;
  BDESHIBU.Transaction.Active := true;
  PrepareQueryBetsySommeProduit;
end;

procedure TMADDesh.PrepareQueryBetsySommeProduit;
begin
  CreateQuery (self, FIBDSDoseProduit, stAliasHector_Base, nil);
  FIBDSDoseProduit.Unidirectional := false;
  TransactionActive (FIBDSDoseProduit.Transaction);
  FIBDSDoseProduit.Close;
  FIBDSDoseProduit.SelectSQL.Clear;
  FIBDSDoseProduit.SelectSQL.Add ('select * from betsy_selectmelange(''P'',''P'', 57005072, 0)');
  FIBDSDoseProduit.Open;
end;

procedure TMADDesh.PrepareQueryDesh(QueryChanged, QueryActive: boolean;
  aLocalChercheText: string; SQLWhereClause: TStringList;
  RechercheLibre: string; TypeRechercheLibre: integer);
begin
  if (not QueryChanged)  and (BDesh.Active) then Exit;

end;

procedure TMADDesh.BDeshAfterScroll(DataSet: TDataSet);
begin
   BetDes.ActiveScrollingLoad(Dataset);
end;

procedure TMADDesh.BDeshCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin
    FieldByName ('Tribu').AsString := IDToLibelle (idDic [diDicTribu],
                                                        FieldByName ('IdTribu').AsInteger,stAliasHector_base);
    FieldByName ('NiveauTraitement').AsString := IDToLibelle (idDic [diDicNiveauDesherbage],
                                                        FieldByName ('IdTraitement').AsInteger,stAliasHector_base);
  end;
end;

procedure TMADDesh.setPROAfterInsert(DataSet: TDataSet);
begin
  if setPRO.State in [dsInsert,dsEdit] then
     setPRO.Post;
// Modif 30/05/2001
  if not (setPRO.State in [dsInsert,dsEdit]) then
     setPro.Edit;
  setPRO.FieldByName ('IdTypeProduit').AsInteger := idTraitementHerbicide;
// Fin modif

end;

procedure TMADDesh.BDeshIBUCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin
    FieldByName ('NomTribu').AsString := IDToLibelle (idDic [diDicTribu],
                                                        FieldByName ('IdTribu').AsInteger,stAliasHector_base);
    FieldByName ('CodeRegionSelect').AsString := FCodeRegion;
  end;
end;

procedure TMADDesh.BDeshIBUAfterScroll(DataSet: TDataSet);
begin
//   Dataset.FieldByName ('CodeRegionPropose').AsString := 'P';
   MSelMelParis.CodeRegionPropose := 'P';
   MSelMelParis.CodeRegionSelect := Dataset.FieldByName ('CodeRegionSelect').AsString;
   MSelMelParis.IDTRIBU := Dataset.FieldByName ('IdTribu').AsInteger;

   MSelMelRegion.CodeRegionPropose := FCodeRegion;
   MSelMelRegion.CodeRegionSelect := Dataset.FieldByName ('CodeRegionSelect').AsString;
   MSelMelRegion.IDTRIBU := Dataset.FieldByName ('IdTribu').AsInteger;
//   Dataset.FieldByName ('CodeRegionPropose').AsString := FCoderegion;
   MSelMelParis.ActiveScrollingLoad(Dataset,false);
   MSelMelRegion.ActiveScrollingLoad(Dataset,false);
end;

procedure TMADDesh.SetSelMelRegionCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin
// quel dictionnaire utiliser pour les stades (ss-dic de la tribu)
// champs calculés : les libellés des stades appartiennent à des dictionnaires différents
// pb decalage de 1 entre id et libelle affiché pour la fonction lib réduits!!
    FieldByName ('NomStadeMin').AsString := IDToLibelle (IdToIdSousDictio(idDic [diDicTribu],FieldByName ('IdTribu').AsInteger,stAliasHector_base),
                                                        FieldByName ('IdStadeMin').AsInteger,stAliasHector_base);
    FieldByName ('NomStadeMax').AsString := IDToLibelle (IdToIdSousDictio(idDic [diDicTribu],FieldByName ('IdTribu').AsInteger,stAliasHector_base),
                                                        FieldByName ('IdStadeMax').AsInteger,stAliasHector_base);
  end;
end;
procedure TMADDesh.SetSelMelParisCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin
// champs calculés : les libellés des stades appartiennent à des dictionnaires différents
    FieldByName ('NomStadeMin').AsString := IDToLibelle (IdToIdSousDictio(idDic [diDicTribu],FieldByName ('IdTribu').AsInteger,stAliasHector_base),
                                                        FieldByName ('IdStadeMin').AsInteger,stAliasHector_base);
    FieldByName ('NomStadeMax').AsString := IDToLibelle (IdToIdSousDictio(idDic [diDicTribu],FieldByName ('IdTribu').AsInteger,stAliasHector_base),
                                                        FieldByName ('IdStadeMax').AsInteger,stAliasHector_base);
  end;
end;

procedure TMADDesh.SetSelMelRegionAfterScroll(DataSet: TDataSet);
begin
  // servent a la transmission param panel 1/2
  FidentObj_Melange := Dataset.FieldByname('identobj').AsString;
  FMelange_Region := true;
end;

procedure TMADDesh.SetSelMelParisAfterScroll(DataSet: TDataSet);
begin
  FidentObj_Melange := Dataset.FieldByname('identobj').AsString;
  FMelange_Region := false;
end;

procedure TMADDesh.BDeshIBUBeforeScroll(DataSet: TDataSet);
begin
  // Changement de tribu...
  SendMessage(Application.MainForm.Handle,WM_TODETFORM,wpBeforeScrollDeshIBU,0)
end;


procedure TMADDesh.ChangerDoseBetsy(DataSet: TFIBDataSet; const IdProduit : string; const IdUnite : string; const Dose : string; const NouvelleIdUnite : integer);
var
 WhereClause : string;
 Alias : string;
 UseSoap : boolean;
begin

  // fabrication de la whereClause

  Dataset.Close;
//  Dataset.SelectSQL.Text := 'select identobj, idobjloc, idtraitement from hecbetdes50';
  Dataset.SelectSQL.Clear;
  Dataset.SelectSQL.Add('select des.identobj, des.idobjloc, des.idtraitement, pro.idobj from hecpro50 pro join hecbetdes50 des   on (pro.identobj = des.identobj and pro.idobjloc = des.idobjloc and pro.idtraitement = des.idtraitement) ');
  Dataset.SelectSQL.Add(' where pro.idproduit = ' +idproduit);

  if (dose <> '0') then
    Dataset.SelectSQL.Add(' and pro.dose = ' + dose);

  Dataset.SelectSQL.Add(' and pro.idunite = ' +IdUnite);

  Dataset.Open;

  if (Dataset.RecordCount = 0) then
    // pas d'amm pour ce produit ...
    // Memo2.lines.Add('GetAmmFromNomProduit - pas AMM trouvée pour le produit :' +fCh)
  else

    begin
      whereClause := ' ( identobj = ''aaa'' and idobjloc = 0 and idtraitement = 0 and idobj=0 )';

      while NOT(Dataset.Eof) do
      begin
        whereClause := whereClause + ' or ( identobj = ''' +Dataset.FieldByName('identobj').AsString+ ''' and idobjloc = ''' +Dataset.FieldByName('idobjloc').AsString+ ''' and idtraitement = '''+Dataset.FieldByName('idtraitement').AsString+ ''' and idobj = ''' +Dataset.FieldByName('idobj').AsString+ ''' )';
        Dataset.Next;
      end;

    end;

  Alias := stAliasHector_base;
  UseSoap := false;
{
  // application du update :
  updaterecords(UseSoap, Alias, stHecpro50,
  WhereClause,
  [stidunite],
  [ftInteger],
  [NouvelleIdUnite]);
}
end;

procedure TMADDesh.ChangerDoseProduitBetsy(DataSet: TFIBDataSet; const IdProduit : string; const IdUnite : string; const Dose : string; const NouveauIdProduit : integer; const NouvelleIdUnite : integer; const NouvelleDose : real);
var
  WhereClause : string;
  Alias : string;
  UseSoap : boolean;
begin

  // fabrication de la whereClause
  Dataset.Close;
  Dataset.SelectSQL.Clear;
  Dataset.SelectSQL.Add('select des.identobj, des.idobjloc, des.idtraitement, pro.idobj from hecpro50 pro join hecbetdes50 des   on (pro.identobj = des.identobj and pro.idobjloc = des.idobjloc and pro.idtraitement = des.idtraitement) ');
  Dataset.SelectSQL.Add(' where pro.idproduit = ' +idproduit);
  Dataset.SelectSQL.Add(' and pro.dose = ' + dose);
  Dataset.SelectSQL.Add(' and pro.idunite = ' +IdUnite);
  Dataset.Open;

  if (Dataset.RecordCount = 0) then
    // pas d'amm pour ce produit ...
    // Memo2.lines.Add('GetAmmFromNomProduit - pas AMM trouvée pour le produit :' +fCh)
  else

    begin
      whereClause := ' ( identobj = ''aaa'' and idobjloc = 0 and idtraitement = 0 and idobj=0 )';
      while NOT(Dataset.Eof) do
      begin
        whereClause := whereClause + ' or ( identobj = ''' +Dataset.FieldByName('identobj').AsString+ ''' and idobjloc = ''' +Dataset.FieldByName('idobjloc').AsString+ ''' and idtraitement = '''+Dataset.FieldByName('idtraitement').AsString+ ''' and idobj = ''' +Dataset.FieldByName('idobj').AsString+ ''' )';
        Dataset.Next;
      end;
    end;

  Alias := stAliasHector_base;
  UseSoap := false;

  {
  // application du update :
  updaterecords(UseSoap, Alias, stHecpro50,
  WhereClause,
  [stidunite, stDose, stIdproduit],
  [ftInteger, ftFloat, ftInteger],
  [NouvelleIdUnite, NouvelleDose, NouveauIdProduit]);
  }

end;


end.
