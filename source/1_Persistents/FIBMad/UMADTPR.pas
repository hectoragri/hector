{ 07/11/2015 15:55:01 (GMT+1:00) > [escriou2] checked in   }
{ 07/11/2015 15:54:01 (GMT+1:00) > [escriou2] checked in   }
{ 22/09/2015 23:25:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 08/06/2013 23:52:10 (GMT+2:00) > [escriou2] checked in   }
{ 08/06/2013 23:50:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 19:25:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/05/2013 23:16:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:38:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/05/2013 21:49:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.22)  }
{ 13/11/2011 21:22:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/06/2004 17:45:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 21/04/2004 15:40:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 15/03/2004 18:25:38 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/03/2004 18:21:12 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/03/2004 18:49:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include Directives.pas}
unit UMADTPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, FIBDataSet, pFIBDataset, HeCtn, CtnHecUsa50Lib, CtnHecMac50Lib, CtnHecMat50Lib,
//  FIBTables,
  CtnHecTPR50Lib, CtnHecPro50Lib, Informations, CtnHecVen_tprLib;

type
  TMADTPR = class(TDataModule)
    BMAT: TpFIBDataSet;
    SBMAT: TDataSource;
    MAT: TCtnHECMAT50;
    setMAT: TCtnDataSet;
    SMAT: TDataSource;
    MMAC: TMasterCtnHECMAC50;
    MAC: TCtnHECMAC50;
    MUSA: TMasterCtnHECUSA50;
    USA: TCtnHECUSA50;
    LMAC: TCtnObjectList;
    LUSA: TCtnObjectList;
    setMAC: TCtnDataSet;
    setUSA: TCtnDataSet;
    SMAC: TDataSource;
    sUSA: TDataSource;
    BTPR: TpFIBDataSet;
    BTPRIDENTOBJ: TFIBStringField;
    BTPRIDRECORD: TIntegerField;
    BTPRIDELEMENT: TIntegerField;
    BTPRIDTYPEPRODUIT: TIntegerField;
    BTPRDATECREATION: TDateTimeField;
    BTPRNOM: TFIBStringField;
    BTPRNOMPROVISOIRE: TFIBStringField;
    BTPRIDFABRICANT: TIntegerField;
    BTPRIDDISTRIBUTEUR: TIntegerField;
    BTPRIDFORMULATION: TIntegerField;
    BTPRDESCRIPTION: TFIBStringField;
    BTPRANNEEHOMOLOGATION: TDateTimeField;
    BTPRREHOMOLOGATION: TDateTimeField;
    BTPRAPV: TFIBStringField;
    BTPRTYPEPRODUIT: TStringField;
    BTPRFABRICANT: TStringField;
    BTPRDISTRIBUTEUR: TStringField;
    BTPRFORMULATION: TStringField;
    SBTPR: TDataSource;
    TPR: TCtnHECTPR50;
    setTPR: TCtnDataSet;
    STPR: TDataSource;
    SBMelanges: TDataSource;
    BMELANGES: TpFIBDataSet;
    MEL: TCtnMelanges_phyto;
    CtnListPRO: TCtnObjectList;
    PRO: TCtnHECPRO50;
    SetPRO: TCtnDataSet;
    SPRO: TDataSource;
    setMEL: TCtnDataSet;
    SMEL: TDataSource;
    BMELANGESaffStatut: TStringField;
    BMELANGESaffAmm: TStringField;
    BMELANGESaffFiche: TStringField;
    BMELANGESidentobj: TStringField;
    BMELANGESamm: TStringField;
    BMELANGESidfiche: TStringField;
    BMELANGESstatut: TIntegerField;
    BMELANGESidobjloc: TIntegerField;
    BMELANGESidtraitement: TIntegerField;
    BInsertMel: TpFIBDataSet;
    BMELANGESIDDgal: TStringField;
    BTEST: TpFIBDataSet;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    StringField7: TStringField;
    FIBDataSet2: TpFIBDataSet;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    StringField20: TStringField;
    IntegerField7: TIntegerField;
    IntegerField8: TIntegerField;
    IntegerField9: TIntegerField;
    StringField21: TStringField;
    FIBDataSet3: TpFIBDataSet;
    StringField22: TStringField;
    StringField23: TStringField;
    StringField24: TStringField;
    StringField25: TStringField;
    StringField26: TStringField;
    StringField27: TStringField;
    IntegerField10: TIntegerField;
    IntegerField11: TIntegerField;
    IntegerField12: TIntegerField;
    StringField28: TStringField;
    MVEN_tpr: TMasterCtnHECVen_tpr;
    ven_tpr: TCtnHECVEN_tpr;
    lven_tpr: TCtnObjectList;
    setVen_tpr: TCtnDataSet;
    sVen_tpr: TDataSource;
    procedure BTPRAfterScroll(DataSet: TDataSet);
    procedure BTPRCalcFields(DataSet: TDataSet);
    procedure BMATAfterScroll(DataSet: TDataSet);
    procedure TPRAfterLoad(Sender: TObject);
    procedure BMELANGESAfterScroll(DataSet: TDataSet);
    procedure BMELANGESCalcFields(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
    procedure SMATDataChange(Sender: TObject; Field: TField);
  private
    { Déclarations privées }
    slScriptSQLCreation : TStringList;
    slScriptSQLCorrectionDose : TStringList;
    FQueryMELChanged : boolean;
    Procedure GetStringListProduit(var aSL : Tstrings; const Filename, FilenameReport : string; const ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : Integer; const PremiereLigne, DerniereLigne : integer );
    Procedure GetStringListStatut(var aSL : Tstrings; const Filename, FilenameReport : string; const ColStatut : Integer; const PremiereLigne, DerniereLigne : integer );
    Function  GetNomProduit (const fCh : string) : string;
    Function  GetAmmFromNomProduit (DataSet: TFIBDataSet; const fCh : string) : string;
    Function  GetIdProduitFromAmm (DataSet: TFIBDataSet; const fAmm : string) : string;
    Function  IsProduitreference(Dataset : TFIBDataSet; const fAMM : string) : boolean;
    Function  IsStatutValide(Dataset : TFIBDataSet; const fStatut : string) : boolean;
    Procedure GetStringListSommeProduitDoublon(var aSL : Tstrings; const Filename, FilenameReport : string; const colAmm1, colAmm2, colAmm3, colAmm4, colAmm5, colAmm6 : Integer; const PremiereLigne, DerniereLigne : integer );
    Function  CalculSomme (const Amm1, Amm2, Amm3, Amm4, Amm5, Amm6 : string) : double;
    Function  CalculProduit (const Amm1, Amm2, Amm3, Amm4, Amm5, Amm6 : string) : double;
    Function  IsNomCorrespondAMM_Produitreference(DataSet: TFIBDataSet; const fnom, fAMM : string) : string;
    Function  GetIdentobjMelange_from_SommeProduitCalcul (DataSet: TFIBDataSet; const fSomme, fProduit : string) : string;
    Function  IsSommeProduit_doseequivalente(DataSet: TFIBDataSet; const fSomme, fProduit, Amm1, Dose1, Amm2, dose2, Amm3, Dose3, Amm4, Dose4, Amm5, Dose5, Amm6, Dose6 : string) : string;
    Function  ScriptSQL_RemplacementDoses(DataSet: TFIBDataSet; const fIdentobjMelange, fIdProduit, fDose : string) : string;
    Function  Is_Melange_Contient_CeProduitaCetteDose(DataSet: TFIBDataSet; const fIdentobjMelange, fDose, fidproduit : string) : string;
    Function  GetDose (const fDose : string) : string;
    Function  SetInfomelange(aDataSet: TFIBDataSet; const aIdrecord : integer; aDateDepot : Tdatetime; aIDstatut : integer) : boolean;

    Procedure  ExecuteScriptSQL(DataSet : TFIBDataSet; slScriptSql : Tstrings);

  public
    { Déclarations publiques }
    RapportVerification : string;
    RapportImportation : string;

    procedure Prepare;
    procedure PrepareQueryTPR (QueryChanged, QueryActive : boolean; aLocalChercheText : string; SQLWhereClause : TStringList;RechercheLibre : string; TypeRechercheLibre : integer);
    procedure PrepareQueryMAT (QueryChanged, QueryActive : boolean; aLocalChercheText : string);

    Function VerificationAmmProduit(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;

    Function VerificationProduitReference(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;

    Function VerificationCorrespondanceNomProduitAmmProduit(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;

    Function VerificationStatut(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColStatut : Integer) : boolean;

    Function InsertionMelanges(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;

    Procedure  ExecuteScriptSQLCorrectionDose;
    Procedure  ExecuteScriptSQLCreation;
    procedure  PrepareQueryMel (ADataset : TFIBDataset;QueryChanged, QueryActive : boolean ; aLocalChercheText : string; SQLWhereClause : TStringList);

    Function CompteMelanges : integer;
    Function CorrigeMelanges (aDateDepot : Tdatetime; aIdSatut : integer) : boolean;
  end;

var
  MADTPR: TMADTPR;

implementation

{$R *.DFM}
uses
  CtnConsts, IdDictios, Dictios, UMessages, CtnDBTools, ctnsystools, UMadLogin,
  CtnHecRam50Lib;

procedure TMADTPR.BTPRAfterScroll(DataSet: TDataSet);
begin
  TPR.ActiveScrollingLoad(Dataset);
end;

procedure TMADTPR.BTPRCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin
    FieldByName ('FABRICANT').AsString := IDToLibelle (tpr,'idfabricant',
                                                        FieldByName ('IdFabricant').AsInteger,stAliasHector_base);
    FieldByName ('Distributeur').AsString := IDToLibelle (TPR,'iddistributeur',
                                                        FieldByName ('IdDistributeur').AsInteger,stAliasHector_base);
    FieldByName ('TYPEPRODUIT').AsString := IDToLibelle (tpr,'idtypeproduit',
                                                        FieldByName ('IdTypeProduit').AsInteger,stAliasHector_base);
  end;
end;

procedure TMADTPR.BMATAfterScroll(DataSet: TDataSet);
var
  aux:longint;
begin
   MAT.ActiveScrollingLoad(Dataset);
   application.ProcessMessages;
end;

procedure TMADTPR.TPRAfterLoad(Sender: TObject);
var
  St : Ansistring;
begin
  St:=TPR.Nom;
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeTPR,Longint(St));
  SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpUpdateNodeTPR,0);
end;

procedure TMADTPR.Prepare;
begin
  //BTPR
  CreateQuery (self,BTPR,stAliasHector_Base,nil);
  BTPR.Unidirectional := false;
  TransactionActive(BTPR.Transaction);                                       

  //BMAT
  CreateQuery (self,BMAT,stAliasHector_Base,nil);
  BMAT.Unidirectional := false;
  TransactionActive(BMAT.Transaction);

  //BMElanges
  CreateQuery (self,BMelanges,stAliasHector_Base,nil);
  BMelanges.Unidirectional := false;
  TransactionActive(BMelanges.Transaction);

  // Insertion melanges
  CreateQuery (self,BInsertMel,stAliasHector_Base,nil);
  BInsertMel.Unidirectional := false;
  TransactionActive(BInsertMel.Transaction);

  // stockage du script SQL
  slScriptSQLCreation := TStringList.Create;
  slScriptSQLCorrectionDose := TStringList.Create;

  // Correction melanges
  //CreateQuery (self,BTEST,stAliasHector_Base,nil);
  //BTest.Unidirectional := false;
  //BTest.TransactionActive;

end;

procedure TMADTPR.BMELANGESAfterScroll(DataSet: TDataSet);
begin
  MEL.ActiveScrollingLoad(Dataset);
end;

procedure TMADTPR.BMELANGESCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin

    FieldByName ('affAmm').AsString := FieldByName ('amm').AsString;
    FieldByName ('affFiche').AsString := FieldByName ('idfiche').AsString;
    FieldByName ('affStatut').AsString := IDToLibelle (idDic [diDicPhytoStatutDepot],
                                                        FieldByName ('statut').AsInteger,stAliasHector_base);
  end;
end;

// Private //

Procedure TMADTPR.GetStringListProduit(var aSL : Tstrings; const Filename, FilenameReport : string; const ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : Integer; const PremiereLigne, DerniereLigne : integer );
var
  SlFichierSource, SlFichierReport, StringListCourante, slProduit  : TStrings;
  H, J : Integer;
  chProduitCourant : string;

 Procedure TrierSelectionSort( Liste :TStrings );
 (* iquebec.ifrance.com/eraquila *)
 Var
   I, J :Integer;
   PosMin :Integer;
 Begin
     For I := 0 To Liste.Count - 2 Do
     Begin
          PosMin := I;

          For J := PosMin + 1 To Liste.Count - 1 Do
               If Liste.Strings[J] < Liste.Strings[PosMin] Then
               PosMin := J;

          Liste.ExChange( I, PosMin );
     End;
 End;

begin
  SlFichierSource := TStringList.Create;
  SlFichierReport := TStringList.Create;
  slProduit := TStringList.Create;
  try
    SlFichierSource.LoadFromFile(Filename);

    // Pas assez de lignes dans la sl ...
    if (SlFichierSource.Count < DerniereLigne-1) then
        exit;

    For H := PremiereLigne-1 to DerniereLigne-1 do
      begin
            with SlFichierSource do
            begin
              try
                // Chargement du fichier délimité
                StringListCourante := TStringList.Create;
                StringListCourante.Delimiter := ';';
                StringListCourante.QuoteChar := #0;

                // A protéger ...
                GetDelimitedText(StringListCourante,SlFichierSource.Strings[H]);

                // Traitement chaine
                // Ajout des nouveaux produits si ils ne sont pas déjà présents ...
                (*
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit1]);
                AddIfNotStringIsInStringList(slProduit,chProduitCourant);

                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit2]);
                AddIfNotStringIsInStringList(slProduit,chProduitCourant);

                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit3]);
                AddIfNotStringIsInStringList(slProduit,chProduitCourant);

                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit4]);
                AddIfNotStringIsInStringList(slProduit,chProduitCourant);

                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit5]);
                AddIfNotStringIsInStringList(slProduit,chProduitCourant);

                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit6]);
                AddIfNotStringIsInStringList(slProduit,chProduitCourant);

                *)

                if (ColnomProduit1 > StringListCourante.Count) then exit;
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit1]);
                AddIfNotStringIsInStringList(aSl, chProduitCourant);

                if (ColNomProduit2 > StringListCourante.Count) then exit;
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit2]);
                AddIfNotStringIsInStringList(aSl, chProduitCourant);

                if (ColNomProduit3 > StringListCourante.Count) then exit;
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit3]);
                AddIfNotStringIsInStringList(aSl, chProduitCourant);

                if (ColNomProduit4 > StringListCourante.Count) then exit;
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit4]);
                AddIfNotStringIsInStringList(aSl, chProduitCourant);

                if (ColNomProduit5 > StringListCourante.Count) then exit;
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit5]);
                AddIfNotStringIsInStringList(aSl, chProduitCourant);

                if (ColNomProduit6 > StringListCourante.Count) then exit;
                chProduitCourant := GetNomProduit(StringListCourante.Strings[ColnomProduit6]);
                AddIfNotStringIsInStringList(aSl, chProduitCourant);

              finally
                StringListCourante.Free;
              end;
            end;
      end;

      // bilan insertion
      // slProduit.SaveToFile(FilenameReport);

      // renvoi du résultat
      //For J := 0 to slProduit.count-1 do
      //  result.Add(slProduit.Strings[J])

      // aSL := slProduit;
      // tri par ordre alpha
      TrierSelectionSort( aSL );

  finally
    SlFichierSource.Free;
    SlFichierReport.Free;
    slProduit.Free;
  end;
end;

Procedure TMADTPR.GetStringListStatut(var aSL : Tstrings; const Filename, FilenameReport : string; const ColStatut : Integer; const PremiereLigne, DerniereLigne : integer );
//
// Chargement dans une liste des libellés de la colonne statuts du fichier importé
//
var
  SlFichierSource, SlFichierReport, StringListCourante, slProduit  : TStrings;
  H, J : Integer;
  chStatutCourant : string;

begin
  SlFichierSource := TStringList.Create;
  // SlFichierReport := TStringList.Create;
  // slProduit := TStringList.Create;
  try
    SlFichierSource.LoadFromFile(Filename);

    // Pas assez de lignes dans la sl ...
    if (SlFichierSource.Count < DerniereLigne-1) then
        exit;

    For H := PremiereLigne-1 to DerniereLigne-1 do
      begin
            with SlFichierSource do
            begin
              try
                // Chargement du fichier délimité
                StringListCourante := TStringList.Create;
                StringListCourante.Delimiter := ';';
                StringListCourante.QuoteChar := #0;

                // A protéger ...
                GetDelimitedText(StringListCourante,SlFichierSource.Strings[H]);

                if (ColStatut >= StringListCourante.Count) then
                  exit;

                chStatutCourant := StringListCourante.Strings[ColStatut];

                // Ajout à la string list
                AddIfNotStringIsInStringList(aSl, chStatutCourant);

              finally
                StringListCourante.Free;
              end;
            end;
      end;

  finally
    SlFichierSource.Free;
    // SlFichierReport.Free;
    // slProduit.Free;
  end;
end;

Function TMADTPR.GetNomProduit (const fCh : string) : string;
var
  chaine : string;
  unite : string;
  I : integer;
  areal : real;
begin
  if (fCh <> '') then
  begin
    // Remplacement des caractères accentués
    chaine := ReplaceAccentStr(fCh);

    // tout en majuscules
    chaine := UpperCase(chaine);

    // retire espace au début ch
    if (LeftStr (chaine,1) = ' ') then
       chaine := RightStr(chaine, length(chaine) -1);

    // retire "/HA" si present
    if ( pos('/HA',chaine) <> 0 ) then
       chaine := LeftStr (chaine,length(chaine) -3);
{

Tronque Agil :
    // Unité G ou L
    if ( chaine[Length(chaine)] = 'L' ) then
     begin
        unite := '2700267';
       // retire unité
       chaine := LeftStr (chaine,length(chaine)-1);
     end
    else
      // Kg ...
      if ( (chaine[Length(chaine)] = 'G') AND (chaine[Length(chaine)-1] = 'K') ) then
       begin
         unite := '2700268';
         // retire unité
         chaine := LeftStr (chaine,length(chaine)-2);
       end
      else
        unite := 'Pb !';
}

{
 // Pb Avadex 480 --> Avadex ...

    // Retire les dernier caractères jusqu'à trouver une lettre
    // Qui ne soit pas un nombre ...
    // Ou un espace !
    if (unite <> 'Pb !') then
      begin
        while ( (RightStr(chaine, 1) = '1') Or
          (RightStr(chaine, 1) = '2') Or
          (RightStr(chaine, 1) = '3') Or
          (RightStr(chaine, 1) = '4') Or
          (RightStr(chaine, 1) = '5') Or
          (RightStr(chaine, 1) = '6') Or
          (RightStr(chaine, 1) = '7') Or
          (RightStr(chaine, 1) = '8') Or
          (RightStr(chaine, 1) = '9') Or
          (RightStr(chaine, 1) = '0') Or
          (RightStr(chaine, 1) = ',') Or
          (RightStr(chaine, 1) = '.') Or
          (RightStr(chaine, 1) = ' ') ) do
          begin
            chaine := LeftStr (chaine,length(chaine)-1)
          end;
      end;
}
  end;
  Result := Chaine;
end;

Function TMADTPR.GetAmmFromNomProduit (DataSet: TFIBDataSet; const fCh : string) : string;
var
  chaine : string;
  unite : string;
  I : integer;
  areal : real;
begin
  Result := '';
  if (fCh <> '') then
  begin
    Dataset.Close;
    // Dataset.SelectSQL.Clear;
    Dataset.SelectSQL.Text := 'select apv from hectpr50 where nom=''' +UpperCase(fCh)+ '''';
    Dataset.Open;
    if (Dataset.RecordCount = 0) then
      // pas d'amm pour ce produit ...
      // Memo2.lines.Add('GetAmmFromNomProduit - pas AMM trouvée pour le produit :' +fCh)
    else
      if (Dataset.RecordCount = 1) then
          // un seul produit trouvé ...
          // Result := True;
          Result := Dataset.FieldByName('apv').AsString
      else
          // plus d'un porduit trouvé !
          // Memo2.lines.Add('GetAmmFromNomProduit - plusieurs produits correspondent au nom :' +fCh);
  end;
end;

Function  TMADTPR.GetIdProduitFromAmm (DataSet: TFIBDataSet; const fAmm : string) : string;
var
  chaine : string;
  unite : string;
  I : integer;
  areal : real;
begin
  Result := '';
  if (fAmm <> '') then
  begin
    Dataset.Close;
    // Dataset.SelectSQL.Clear;

    Dataset.SelectSQL.Text := 'select idelement from hectpr50 where apv=''' +UpperCase(fAmm)+ '''';
    Dataset.Open;
    if (Dataset.RecordCount = 0) then
      // pas d'amm pour ce produit ...
      // Memo2.lines.Add('GetAmmFromNomProduit - pas AMM trouvée pour le produit :' +fCh)
    else
      if (Dataset.RecordCount = 1) then
          // un seul produit trouvé ...
          // Result := True;
          Result := Dataset.FieldByName('idelement').AsString
      else
          // plus d'un porduit trouvé !
          // Memo2.lines.Add('GetAmmFromNomProduit - plusieurs produits correspondent au nom :' +fCh);
  end;
end;

Function TMADTPR.IsProduitreference(Dataset : TFIBDataSet; const fAMM : string) : boolean;
var
  sql : string;
begin
if (fAMM='1') then
  // colonne vide
  result := true
else
  begin
    Dataset.Close;
    // Dataset.SelectSQL.Clear;
    Dataset.SelectSQL.Text := 'select idproduitreference,idelement from hectpr50 where apv=''' +fAMM+ '''';
    Dataset.Open;
    if (Dataset.RecordCount = 0) then
      // amm non def dans tpr ...
      //// Memo1.lines.Add('AMM non def ds tpr :' +fAMM)
    else
      if (Dataset.FieldByName('idproduitreference').AsString = '') then
        // pb pas dequivalence definie ...
        //// Memo1.lines.Add('AMM ss equivalence :' +fAMM)
      else
        if (Dataset.FieldByName('idelement').AsString = Dataset.FieldByName('idproduitreference').AsString) then
          // c'est un produit de reference
          result := true
        else
          result := false;
  end;
end;

Function  TMADTPR.IsStatutValide(Dataset : TFIBDataSet; const fStatut : string) : boolean;
//
// Cette chaine appartient - elle aux libéllés réduits du dictionnaire des Statuts ...
// 
var
  sql : string;
begin
if (fStatut = '') then
  result := false
else
  begin
    Dataset.Close;
    Dataset.SelectSQL.Text := 'select libellereduit from hecdic50 where  iddictionnaire =' +IntToStr(IdDic[diDicPhytoStatutDepot])+ '  and libellereduit= ''' +UpperCase(fStatut)+ '''';
    Dataset.Open;

    if (Dataset.RecordCount = 0) then
      result := false
    else
      result := true;
  end;
end;


Procedure TMADTPR.GetStringListSommeProduitDoublon(var aSL : Tstrings; const Filename, FilenameReport : string; const colAmm1, colAmm2, colAmm3, colAmm4, colAmm5, colAmm6 : Integer; const PremiereLigne, DerniereLigne : integer );
var
  SlFichierSource, SlFichierReport, StringListCourante, slDoublonsSomProd  : TStrings;
  H, J : Integer;
  chProduit, chSomme : string;

 Function StringIsInStringList(const aSl : Tstrings; aCH : String) : boolean;
 var
   i : Integer;
 begin
   Result := False;
   For I := 0 to aSl.count-1 do
   begin
     if (aSL.Strings[I] = aCH) then
       begin
         Result := true;
         Exit;
       end;
   end;
 end;

 Procedure AddIfNotStringIsInStringList(var aSl : Tstrings; const aCH : String);
 begin
   if (aCH <> '') then
     if Not(StringIsInStringList(aSl, aCh)) then
        aSl.Add(aCh);
 end;


 Procedure TrierSelectionSort( Liste :TStrings );
 (* iquebec.ifrance.com/eraquila *)
 Var
   I, J :Integer;
   PosMin :Integer;
 Begin
     For I := 0 To Liste.Count - 2 Do
     Begin
          PosMin := I;

          For J := PosMin + 1 To Liste.Count - 1 Do
               If Liste.Strings[J] < Liste.Strings[PosMin] Then
               PosMin := J;

          Liste.ExChange( I, PosMin );
     End;
 End;

begin
  SlFichierSource := TStringList.Create;
  SlFichierReport := TStringList.Create;
  slDoublonsSomProd := TStringList.Create;
  try
    SlFichierSource.LoadFromFile(Filename);

    // pb assez de lignes dans la sl par rapport au balayge demandé ...
    if (SlFichierSource.Count < DerniereLigne-1) then
      exit;


    For H := PremiereLigne-1 to DerniereLigne-1 do
      begin
            with SlFichierSource do
            begin
              try
                // Chargement du fichier délimité
                StringListCourante := TStringList.Create;
                StringListCourante.Delimiter := ';';
                StringListCourante.QuoteChar := #0;
                GetDelimitedText(StringListCourante,SlFichierSource.Strings[H]);

                //  a protéger ... try
                chSomme :=  floattostr(calculSomme(StringListCourante.Strings[ColAmm1], StringListCourante.Strings[ColAmm2], StringListCourante.Strings[ColAmm3], StringListCourante.Strings[ColAmm4], StringListCourante.Strings[ColAmm5], StringListCourante.Strings[ColAmm6]));
                chProduit :=  floattostr(calculProduit(StringListCourante.Strings[ColAmm1], StringListCourante.Strings[ColAmm2], StringListCourante.Strings[ColAmm3], StringListCourante.Strings[ColAmm4], StringListCourante.Strings[ColAmm5], StringListCourante.Strings[ColAmm6]));

                // Ajout
                // AddIfNotStringIsInStringList(aSl, chSomme + chProduit);

                if (chSomme + chProduit<> '') then
                  if (StringIsInStringList(slDoublonsSomProd, chSomme + chProduit)) then
                    begin
                      //Memo2.lines.Add('Doublon : ' + chSomme + chProduit);
                      aSl.add(chSomme + chProduit);
                    end
                  else
                    slDoublonsSomProd.add(chSomme + chProduit);
                    
              finally
                StringListCourante.Free;
              end;
            end;
      end;

      // bilan insertion
      // slProduit.SaveToFile(FilenameReport);

      // renvoi du résultat
      //For J := 0 to slProduit.count-1 do
      //  result.Add(slProduit.Strings[J])

      // aSL := slProduit;
      // tri par ordre alpha
      TrierSelectionSort( aSL );

  finally
    SlFichierSource.Free;
    SlFichierReport.Free;
    slDoublonsSomProd.Free;
  end;
end;

Function TMADTPR.CalculSomme (const Amm1, Amm2, Amm3, Amm4, Amm5, Amm6 : string) : double;
var
  intAmm1, intAmm2, intAmm3, intAmm4, intAmm5, intAmm6 : integer;
begin
  if ((Amm1='') or (Amm1='1') or (Amm1='0')) then
    intAmm1 := 0
  else
    intAmm1 := StrToInt(Amm1);

  if ((Amm2='') or (Amm2='1') or (Amm2='0')) then
    intAmm2 := 0
  else
    intAmm2 := StrToInt(Amm2);

  if ((Amm3='') or (Amm3='1') or (Amm3='0')) then
    intAmm3 := 0
  else
    intAmm3 := StrToInt(Amm3);

  if ((Amm4='')  or (Amm4='1') or (Amm4='0')) then
    intAmm4 := 0
  else
    intAmm4 := StrToInt(Amm4);

  if ((Amm5='') or (Amm5='1') or (Amm5='0')) then
    intAmm5 := 0
  else
    intAmm5 := StrToInt(Amm5);

  if ((Amm6='') or (Amm6='1') or (Amm6='0')) then
    intAmm6 := 0
  else
    intAmm6 := StrToInt(Amm6);

  result := intAmm1 + intAmm2 + intAmm3 + intAmm4 + intAmm5 + intAmm6;
end;

Function TMADTPR.CalculProduit (const Amm1, Amm2, Amm3, Amm4, Amm5, Amm6 : string) : double;
var
  intAmm1, intAmm2, intAmm3, intAmm4, intAmm5, intAmm6 : integer;
begin
  if ((Amm1='') or (Amm1='1') or (Amm1='0')) then
    intAmm1 := 1
  else
    intAmm1 := StrToInt(Amm1);

  if ((Amm2='') or (Amm2='1') or (Amm2='0')) then
    intAmm2 := 1
  else
    intAmm2 := StrToInt(Amm2);

  if ((Amm3='') or (Amm3='1') or (Amm3='0')) then
    intAmm3 := 1
  else
    intAmm3 := StrToInt(Amm3);

  if ((Amm4='') or (Amm4='1') or (Amm4='0')) then
    intAmm4 := 1
  else
    intAmm4 := StrToInt(Amm4);

  if ((Amm5='') or (Amm5='1') or (Amm5='0')) then
    intAmm5 := 1
  else
    intAmm5 := StrToInt(Amm5);

  if ((Amm6='') or (Amm6='1') or (Amm6='0')) then
    intAmm6 := 1
  else
    intAmm6 := StrToInt(Amm6);

  result := 0.0;
  result := intAmm1;
  result := result * intAmm2;
  result := result * intAmm3;
  result := result * intAmm4;
  result := result * intAmm5;
  result := result * intAmm6;
end;

Function TMADTPR.IsNomCorrespondAMM_Produitreference(DataSet: TFIBDataSet; const fnom, fAMM : string) : string;
begin
//
if ((fnom <> '') and (fAMM <> '')) then
  begin
    Dataset.Close;
    // Dataset.SelectSQL.Clear;
    Dataset.SelectSQL.Text := 'select idproduitreference,idelement from hectpr50 where apv=''' +fAMM+ ''' and nom =''' +fnom+ '''';
    Dataset.Open;
    if (Dataset.RecordCount = 0) then
      // couple amm/nom non def dans tpr ...
      Result := 'Aucun produit trouvé avec le couple nom / amm suivant : "' +fnom+ '"/' + fAmm
    else
      if (Dataset.FieldByName('idproduitreference').AsString = '') then
        // pb pas d'equivalence definie ...
        Result := 'Aucune équivalence n''est définie pour le produit : "' +fnom+ '"/' + fAmm
      else
        if Not(Dataset.FieldByName('idelement').AsString = Dataset.FieldByName('idproduitreference').AsString) then
          // c'est pas un produit de reference
          result := 'Le produit suivant n''est pas un produit de référence : "' +fnom+ '"/' + fAmm
        else
          result := '';
  end
end;


Function TMADTPR.GetIdentobjMelange_from_SommeProduitCalcul (DataSet: TFIBDataSet; const fSomme, fProduit : string) : string;
var
  sql : string;
begin
  result := '';
  if ((fSomme <> '') and (fProduit <> '') ) then
  begin
    // Variante Somme / Produits
    // sélection des mélanges sur leur somme
    // Balayage et comparaison d'un Produit calculé
    Dataset.Close;
    Dataset.SelectSQL.Text := 'select TPR.identobj, tpr1.apv as P1,  tpr2.apv as P2,  tpr3.apv as P3,  tpr4.apv as P4,  tpr5.apv as P5,  tpr6.apv as P6  from HECTPR_MELANGE TPR   left join hectpr50 tpr1 on (tpr.P1 = tpr1.idelement)'
      +  ' left join hectpr50 tpr2 on (tpr.P2 = tpr2.idelement)   left join hectpr50 tpr3 on (tpr.P3 = tpr3.idelement)   left join hectpr50 tpr4 on (tpr.P4 = tpr4.idelement)   left join hectpr50 tpr5 on (tpr.P5 = tpr5.idelement)'
      +  ' left join hectpr50 tpr6 on (tpr.P6 = tpr6.idelement) where TPR.sommeAmm = ' +fSomme;
    Dataset.Open;

    if (Dataset.RecordCount > 0) then
      while Not(dataset.Eof) do
      begin
        // Des mélanges avec la même somme
        // Test du produit par calcul :
        if (fProduit = FloatToStr( calculProduit(Dataset.FieldByName('P1').AsString, Dataset.FieldByName('P2').AsString, Dataset.FieldByName('P3').AsString, Dataset.FieldByName('P4').AsString, Dataset.FieldByName('P5').AsString, Dataset.FieldByName('P6').AsString))) then
        begin
          result := Dataset.FieldByName('Identobj').AsString;
          exit;
        end
        else
          dataset.Next;
        end;
  end;
end;

Function TMADTPR.IsSommeProduit_doseequivalente(DataSet: TFIBDataSet; const fSomme, fProduit, Amm1, Dose1, Amm2, dose2, Amm3, Dose3, Amm4, Dose4, Amm5, Dose5, Amm6, Dose6 : string) : string;
var
  sql : string;
  identobj_melange : string;
  idproduit1, idproduit2, idproduit3, idproduit4, idproduit5, idproduit6 : string;
begin
  result := '';
  if ((fSomme <> '') and (fProduit <> '') ) then
  begin
    // selection melanges sur leur somme / produit :
    Dataset.Close;
    Dataset.SelectSQL.Text := 'select identobj, sommeamm, produitamm, P1, P2, P3, P4, P5, P6 from HECTPR_MELANGE TPR where TPR.sommeAmm = ' +fSomme+ ' AND TPR.produitAmm = ''' + fProduit + '''';
    // Dataset.SelectSQL.Text := 'select sommeamm, produitamm from MELANGES_PHYTO_DGAL where sommeAmm = ' +fSomme+ ' AND produitAmm = ''' + fProduit + '''';
    Dataset.Open;
    if Not(Dataset.RecordCount = 0) then
      begin
        // oui un couple équivalent
        // recherche des doses pour vérifier quelles sont bien les mêmes ...

        // select distinct dose from hecpro50 where identobj = '00111225' and idproduit='9800210'
        identobj_melange := Dataset.FieldByName('identobj').AsString;

        // conversion Amm en idProduit
        idproduit1 := GetIdProduitFromAmm(BInsertMel,Amm1);
        idproduit2 := GetIdProduitFromAmm(BInsertMel,Amm2);
        idproduit3 := GetIdProduitFromAmm(BInsertMel,Amm3);
        idproduit4 := GetIdProduitFromAmm(BInsertMel,Amm4);
        idproduit5 := GetIdProduitFromAmm(BInsertMel,Amm5);
        idproduit6 := GetIdProduitFromAmm(BInsertMel,Amm6);

        // Verification correspondance produit / dose :
        if ( Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose1, idproduit1) = '') then
          if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose2, idproduit2) = '') then
            if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose3, idproduit3) = '') then
              if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose4, idproduit4 ) = '') then
                if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose5, idproduit5) = '') then
                  if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose6, idproduit6) = '') then
                    Result := ''
                  else
                    begin
                      Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose6, idproduit6);
                      slScriptSQLCorrectionDose.Add( ScriptSQL_RemplacementDoses(BInsertMel, identobj_melange, idproduit6, Dose6) );
                    end
                else
                  begin
                    Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose5, idproduit5);
                    slScriptSQLCorrectionDose.Add( ScriptSQL_RemplacementDoses(BInsertMel, identobj_melange, idproduit5, Dose5) );
                  end
              else
                begin
                  Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose4, idproduit4);
                  slScriptSQLCorrectionDose.Add( ScriptSQL_RemplacementDoses(BInsertMel, identobj_melange, idproduit4, Dose4) );

                end
            else
              begin
                Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose3, idproduit3);
                slScriptSQLCorrectionDose.Add( ScriptSQL_RemplacementDoses(BInsertMel, identobj_melange, idproduit3, Dose3) );
              end

          else
            begin
              Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose2, idproduit2);
              slScriptSQLCorrectionDose.Add( ScriptSQL_RemplacementDoses(BInsertMel, identobj_melange, idproduit2, Dose2) );
            end
        else
          begin
            Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose1, idproduit1);
            slScriptSQLCorrectionDose.Add( ScriptSQL_RemplacementDoses(BInsertMel, identobj_melange, idproduit1, Dose1) );
          end;
      end;
  end;
end;

Function  TMADTPR.ScriptSQL_RemplacementDoses(DataSet: TFIBDataSet; const fIdentobjMelange, fIdProduit, fDose : string) : string;
begin
    // Identobj mélange + idproduit --> remplace la valeur dose
    { ex :
     update hecpro50
     set dose = 1
     where identobj = '00112934'
     and idproduit = 8600389
     }

    result := 'update hecpro50 set dose = ' +fDose+ ' where identobj = ''' +fIdentobjMelange+  ''' and idproduit = ' +fIdProduit;

    {
    Dataset.Close;
    Dataset.SelectSQL.Text := 'select identobj, sommeamm, produitamm, P1, P2, P3, P4, P5, P6 from HECTPR_MELANGE TPR where TPR.sommeAmm = ' +fSomme+ ' AND TPR.produitAmm = ''' + fProduit + '''';
    // Dataset.SelectSQL.Text := 'select sommeamm, produitamm from MELANGES_PHYTO_DGAL where sommeAmm = ' +fSomme+ ' AND produitAmm = ''' + fProduit + '''';
    Dataset.Open;
    if Not(Dataset.RecordCount = 0) then
      begin
        // oui un couple équivalent
        // recherche des doses pour vérifier quelles sont bien les mêmes ...

        // select distinct dose from hecpro50 where identobj = '00111225' and idproduit='9800210'
        identobj_melange := Dataset.FieldByName('identobj').AsString;

        // conversion Amm en idProduit
        idproduit1 := GetIdProduitFromAmm(BInsertMel,Amm1);
        idproduit2 := GetIdProduitFromAmm(BInsertMel,Amm2);
        idproduit3 := GetIdProduitFromAmm(BInsertMel,Amm3);
        idproduit4 := GetIdProduitFromAmm(BInsertMel,Amm4);
        idproduit5 := GetIdProduitFromAmm(BInsertMel,Amm5);
        idproduit6 := GetIdProduitFromAmm(BInsertMel,Amm6);

        // Verification correspondance produit / dose :
        if ( Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose1, idproduit1) = '') then
          if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose2, idproduit2) = '') then
            if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose3, idproduit3) = '') then
              if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose4, idproduit4 ) = '') then
                if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose5, idproduit5) = '') then
                  if (Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose6, idproduit6) = '') then
                    Result := ''
                  else
                    Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose6, idproduit6)
                else
                  Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose5, idproduit5)
              else
                Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose4, idproduit4)
            else
              Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose3, idproduit3)
          else
            Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose2, idproduit2)
        else
          Result := Is_Melange_Contient_CeProduitaCetteDose(BInsertMel, identobj_melange, Dose1, idproduit1)

      end;
      }

  end;


Function TMADTPR.Is_Melange_Contient_CeProduitaCetteDose(DataSet: TFIBDataSet; const fIdentobjMelange, fDose, fidproduit : string) : string;
 var
  sql : string;
begin
  // 1 produit à 1 dose
  // si deux doses <> -> renvoie false !
  Result := '';
  if ( (fIdentobjMelange <> '') and (fDose <> '') and (fidproduit <> '') ) then
  begin
    Dataset.Close;
    Dataset.SelectSQL.Text := 'select distinct dose from hecpro50 where identobj = ''' +fIdentobjMelange+ ''' and idproduit=''' +fidproduit+ '''';
    Dataset.Open;
    if (Dataset.RecordCount = 0) then
      begin
        result := 'Le produit Amm='+ fidproduit + ' n''apparait pas dans le mélange : ' + fIdentobjMelange;
      end
    else
      if (Dataset.RecordCount = 1) then
        begin
        // Une seule dose définie
        // Vérification de la valeur de la dose :
        If (Dataset.FieldByName('dose').AsString <> fDose) then
            result := 'Doses pour le produit Amm='+ fidproduit + ' // dose dans la base : ' + Dataset.FieldByName('dose').AsString + ' dose dans le fichier :' +  fDose;
        end
      else
        result := 'Le produit apparait à plusieurs doses (' + inttostr(Dataset.RecordCount) + ') dans le mélange : ' + fIdentobjMelange;
  end;
end;

Function TMADTPR.GetDose (const fDose : string) : string;
var
  chaine : string;
  unite : string;
  I : integer;
  areal : real;
begin
  chaine := '';
  if (fDose <> '') then
  begin
    // retire espaces
    chaine := ReplaceStrStr(fDose,' ','');
    // convertit , en .
    chaine := ReplaceStrStr(chaine,',','.');
  end;
  Result := Chaine;
end;

Function  TMADTPR.SetInfomelange(aDataSet: TFIBDataSet; const aIdrecord : integer; aDateDepot : Tdatetime; aIDstatut : integer) : boolean;
var
  SelectStr, UpdateStr, InsertStr : string;
  Alias : string;
  UseSoapTmp : boolean;
  whereClause : string;
  colonneWhere : string;
  ValueColonneName : integer;
begin
    colonneWhere := 'IDFICHE';

    if ( ( aIdrecord <> 0 ) AND  ( ( aDateDepot <> DateVide ) OR (aIDstatut <> 0) ) ) then
      begin
        // infos de la requete active ...
        try
          // Paramètre de connection à la base
          Alias := MadLogin.Param.AliasDatabase;
          UseSoapTmp := MadLogin.Param.UseSoapAccess;

          // Clause where ... en fonction de la requete active ...
          whereclause := 'where identobj = ''00111225''';
          ValueColonneName := 2;
          // quel variable est corrigée ...

          {

          UpdateRecords(UseSoapTmp, Alias, stMelangesPhyto,
                 whereclause,
           [],
           [ftInteger],
           [ValueColonneName]);

           }
        finally
        end;
      end;
end;

procedure TMADTPR.SMATDataChange(Sender: TObject; Field: TField);
var
  aux:Integer;
begin
   aux:=mat.Code_AgriTox;
   application.ProcessMessages;
   sendMessage(application.MainFormHandle,WM_TODETFORM,wpRefreshDetail,aux); //13.03.2012 AgriTox
   application.ProcessMessages;
end;


Procedure  TMADTPR.ExecuteScriptSQL(DataSet : TFIBDataSet; slScriptSql : Tstrings);
var
  I : Integer;
begin
  // execution des instructions sql contenues dans une string liste
  // les unes après les autres ...

  // verification de la stringliste
  if (slScriptSql.Count = 0) then exit;
  for I := 0 to  slScriptSql.Count-1 do
  begin
    // Dataset.Close;
    // Dataset.UpdateSQL.Text := slScriptSql.Strings[I];
    // Dataset.QUpdate.ExecQuery;
    // DataSet.Post;

{
              ScriptSQL.Script.clear;
              ScriptSQL.Script.Add( InsertDGALSql(StringListCourante.Strings[ColIDDGAL], StringListCourante.Strings[colAMMProduit1], StringListCourante.Strings[colAMMProduit2], StringListCourante.Strings[colAMMProduit3], StringListCourante.Strings[colAMMProduit4], StringListCourante.Strings[colAMMProduit5], StringListCourante.Strings[colAMMProduit6]) );
              ScriptSQL.Execute;
              try
                ScriptSQL.Script.clear;
                // Calcul  Somme / Produit
                ScriptSQL.Script.Add( 'update MELANGES_PHYTO_DGAL set statut=statut where iddgal=''' + StringListCourante.Strings[ColIDDGAL] + '''; ^');
                ScriptSQL.Execute;
              finally
                if (IsSommeAMMMELANGES_PHYTO_DGALNonDef(StringListCourante.Strings[ColIDDGAL])) then
                begin
                  ScriptSQL.Script.clear;
                  // si pas de calcul de somme produit --> alors somme produit déjà présent ...
                  ScriptSQL.Script.Add( 'delete from MELANGES_PHYTO_DGAL where iddgal=''' + StringListCourante.Strings[ColIDDGAL] + '''; ^');
                  ScriptSQL.Execute;
                end
              end;
}

  end;
end;

// fin private //

Function TMADTPR.VerificationAmmProduit(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;
var
  SlSource : TStrings;
  SlLigneCourante : TStrings;
  SlProduits : Tstrings;
  SlResultat : Tstrings;
  I : Integer;
  NomProduitACorriger : Integer;
begin
  // vérifie que les noms produits renvoie bien à une amm dans hector
  SlSource := TStringList.Create;
  SlProduits := TStringList.Create;
  SlResultat := TStringList.Create;
  NomProduitACorriger := 0;
  try
    // ouverture fichier source
    try
      SlSource.LoadFromFile(Filename);
    except
      RapportVerification := 'Erreur à l''ouverture du fichier' + chr(13);
    end;
    if (SlSource.count = 0) then exit;

    SLResultat.Add('---------------------------------------------------------------------');
    SLResultat.Add(' --> Etape de vérification des noms de produits : ');
    SLResultat.Add('---------------------------------------------------------------------');

    // liste des noms des produits ajoutés :
    GetStringListProduit(SlProduits, Filename, FilenameReport, colNomProduit1, colNomProduit2, colNomProduit3, colNomProduit4, colNomProduit5, colNomProduit6, PremiereLigne, DerniereLigne);

    if (SlProduits.Count = 0) then
      begin
        RapportVerification := 'Erreur de chargement de la liste des produits lors de la vérification des noms de produits'+chr(13);
        exit;
      end;

    // 1. Tous les produits ajoutés ont ils une AMM ?
    for I := 0 to SlProduits.Count-1 do
    begin
      if (GetAmmFromNomProduit(BInsertMel,SlProduits.strings[I]) <> '') then
        SLResultat.Add( 'Produit : ' + SlProduits.strings[I] + ' / Amm correspondant : ' + GetAmmFromNomProduit(BInsertMel,SlProduits.strings[I]) )
      else
        begin
          SLResultat.Add('Produit non trouvé dans la base hector : ' +  SlProduits.strings[I]);
          Inc(NomProduitACorriger);
        end;
    end;
    result := true;
    If (NomProduitACorriger <> 0) then
      begin
        SLResultat.Add('');
        SLResultat.Add('Nombre de produit(s) ayant un nom non valide : ' + IntToStr(NomProduitACorriger) );
        Result := false;
      end                                                               
    else
      begin
        SLResultat.Add('');
        SLResultat.Add('Etape réussie : tous les noms de produits du fichier sont valides ...');
        Result := true;
      end;

    // SLResultat.Add('---------------------------------------------------------------------');
    RapportVerification := SLResultat.Text;
  finally
    SlProduits.Free;
    SlSource.Free;
    SlResultat.Free;
  end;

end;

Function TMADTPR.VerificationProduitReference(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;
var
  SlSource : TStrings;
  SlLigneCourante : TStrings;
  SlProduits : Tstrings;
  SlResultat : Tstrings;
  I : Integer;
  NombreProduitACorriger : Integer;
  strAmm : string;
begin
  //   nom produit --> Amm --> est-ce un produit de ref ...
  SlSource := TStringList.Create;
  SlProduits := TStringList.Create;
  SlResultat := TStringList.Create;
  NombreProduitACorriger := 0;
  try
    // ouverture fichier source
    try
      SlSource.LoadFromFile(Filename);
    except
      RapportVerification := 'Erreur à l''ouverture du fichier' + chr(13);
    end;
    if (SlSource.count = 0) then exit;

    SLResultat.Add('---------------------------------------------------------------------');
    SLResultat.Add(' --> Tous les produits saisits sont ils des produits de référence : ');
    SLResultat.Add('---------------------------------------------------------------------');

    // liste des noms des produits ajoutés :
    GetStringListProduit(SlProduits, Filename, FilenameReport, colNomProduit1, colNomProduit2, colNomProduit3, colNomProduit4, colNomProduit5, colNomProduit6, PremiereLigne, DerniereLigne);

    if (SlProduits.Count = 0) then
      begin
        RapportVerification := 'Erreur de chargement de la liste des produits lors de la vérification : les produits saisits sont ils des produits de référence' + chr(13);
        exit;
      end;

    for I := 0 to SlProduits.Count-1 do
    begin
      strAmm := GetAmmFromNomProduit(BInsertMel,SlProduits.strings[I]);
      If Not(IsProduitreference(DataSet,strAmm)) then
        begin
         SLResultat.Add( 'Le produit Produit : ' + SlProduits.strings[I] + ' / Amm correspondant : ' + strAmm + ' n''est pas un produit de référence.');
         inc(NombreProduitACorriger);
        end;
    end;

    If (NombreProduitACorriger <> 0) then
      begin
        SLResultat.Add('');
        SLResultat.Add('Nombre de produit(s) n''étant pas des produits de référence : ' + IntToStr(NombreProduitACorriger) );
        Result := false;
      end
    else
      begin
        SLResultat.Add('');
        SLResultat.Add('Etape réussie : tous les noms de produits du fichier sont des produits de référence ...');
        Result := true;
      end;

    // SLResultat.Add('---------------------------------------------------------------------');
    RapportVerification := SLResultat.Text;
  finally
    SlProduits.Free;
    SlSource.Free;
    SlResultat.Free;
  end;
end;

Function TMADTPR.VerificationCorrespondanceNomProduitAmmProduit(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;
var
  SlSource : TStrings;
  SlLigneCourante : TStrings;
  SlProduits : Tstrings;
  SlResultat : Tstrings;
  H : Integer;
  NombreProduitACorriger : Integer;
  strResultat : string;
begin
  // Correspondance Nom / Amm
  SlSource := TStringList.Create;
  SlProduits := TStringList.Create;
  SlResultat := TStringList.Create;
  NombreProduitACorriger := 0;
  try
    // ouverture fichier source
    try
      SlSource.LoadFromFile(Filename);
    except
      RapportVerification := 'Erreur à l''ouverture du fichier' + chr(13);
    end;
    if (SlSource.count = 0) then exit;

    SLResultat.Add('---------------------------------------------------------------------');
    SLResultat.Add(' --> Correspondance entre les noms des produits et leurs  AMM : ');
    SLResultat.Add('---------------------------------------------------------------------');

    if (SlSource.Count < DerniereLigne-1) then
      exit;

    For H := PremiereLigne-1 to DerniereLigne-1 do
      begin
            // Memo2.lines.Add('Analyse Fichier ITB');
            with SlSource do
            begin
              try
                // Chargement du fichier délimité
                SlLigneCourante := TStringList.Create;
                SlLigneCourante.Delimiter := ';';
                SlLigneCourante.QuoteChar := #0;
                GetDelimitedText(SlLigneCourante,SlSource.Strings[H]);

                // test amm/nom + amm prod ref
                if (SlLigneCourante.Count < ColnomProduit1) then exit;
                if (SlLigneCourante.Count < ColnomProduit2) then exit;
                if (SlLigneCourante.Count < ColnomProduit3) then exit;
                if (SlLigneCourante.Count < ColnomProduit4) then exit;
                if (SlLigneCourante.Count < ColnomProduit5) then exit;
                if (SlLigneCourante.Count < ColnomProduit6) then exit;

                strResultat := IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit1]),SlLigneCourante.Strings[ColAmmProduit1]);
                if (strResultat <> '') then
                begin
                  SLResultat.Add(strResultat);
                  inc(NombreProduitACorriger);
                end;

                strResultat := IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit2]),SlLigneCourante.Strings[ColAmmProduit2]);
                if (strResultat <> '') then
                begin
                  SLResultat.Add(strResultat);
                  inc(NombreProduitACorriger);
                end;

                strResultat := IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit3]),SlLigneCourante.Strings[ColAmmProduit3]);
                if (strResultat <> '') then
                begin
                  SLResultat.Add(strResultat);
                  inc(NombreProduitACorriger);
                end;

                strResultat := IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit4]),SlLigneCourante.Strings[ColAmmProduit4]);
                if (strResultat <> '') then
                begin
                  SLResultat.Add(strResultat);
                  inc(NombreProduitACorriger);
                end;

                strResultat := IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit5]),SlLigneCourante.Strings[ColAmmProduit5]);
                if (strResultat <> '') then
                begin
                  SLResultat.Add(strResultat);
                  inc(NombreProduitACorriger);
                end;

                strResultat := IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit6]),SlLigneCourante.Strings[ColAmmProduit6]);
                if (strResultat <> '') then
                begin
                  SLResultat.Add(strResultat);
                  inc(NombreProduitACorriger);
                end;
              finally
              end
            end
      end;

{
    // liste des noms des produits ajoutés :
    GetStringListProduit(SlProduits, Filename, FilenameReport, colNomProduit1, colNomProduit2, colNomProduit3, colNomProduit4, colNomProduit5, colNomProduit6, PremiereLigne, DerniereLigne);

    for I := 0 to SlProduits.Count-1 do
    begin
      strAmm := GetAmmFromNomProduit(BInsertMel,SlProduits.strings[I]);
      If Not(IsProduitreference(DataSet,strAmm)) then
        begin
         SLResultat.Add( 'Le produit Produit : ' + SlProduits.strings[I] + ' / Amm correspondant : ' + strAmm + ' n''est pas un produit de référence.');
         inc(NombreProduitACorriger);
        end;
    end;
}

    If (NombreProduitACorriger <> 0) then
      begin
        SLResultat.Add('');
        SLResultat.Add('Nombre de correspondances fausses : ' + IntToStr(NombreProduitACorriger) );
        Result := false;
      end
    else
      begin
        SLResultat.Add('');
        SLResultat.Add('Etape réussie : tous les noms de produits employés correspondent aux AmmS');
        Result := true;
      end;

    // SLResultat.Add('---------------------------------------------------------------------');
    RapportVerification := SLResultat.Text;
  finally
    SlProduits.Free;
    SlSource.Free;
    SlResultat.Free;
  end;
end;

Function TMADTPR.VerificationStatut(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColStatut : Integer) : boolean;
var
  SlStatut : Tstrings;
  SLResultat : Tstrings;
  I : Integer;
  NombreStatutACorriger : Integer;
  strResultat : string;

begin
  // Correspondance Nom / Amm
  SlStatut := TStringList.Create;
  SLResultat := TStringList.Create;

  NombreStatutACorriger := 0;
  try
    GetStringListStatut(SlStatut, Filename, FilenameReport, ColStatut, PremiereLigne, DerniereLigne);

    if (SlStatut.Count = 0) then
        SLResultat.Add('Erreur lors du chargement des libellés des statuts des mélanges ...')
    else
      begin
      SLResultat.Add('---------------------------------------------------------------------');
      SLResultat.Add(' --> Validité des statuts : ');
      SLResultat.Add('---------------------------------------------------------------------');

      For I := 0 to SlStatut.Count-1 do
      begin
        //
        if not(IsStatutValide(DataSet, SlStatut.Strings[I])) then
        begin
            SLResultat.Add('Le statut suivant : ' +SlStatut.Strings[I]+  ' n''est pas un statut valide');
            inc(NombreStatutACorriger);
        end;
      end;

      If (NombreStatutACorriger <> 0) then
        begin
          SLResultat.Add('');
          SLResultat.Add('Nombre de statut à corriger : ' + IntToStr(NombreStatutACorriger) );
          Result := false;
        end
      else
        begin
          SLResultat.Add('');
          SLResultat.Add('Etape réussie : tous les statuts employés sont ceux de la base hector');
          Result := true;
        end;
       end;

      // SLResultat.Add('---------------------------------------------------------------------');
      RapportVerification := SLResultat.Text;
  finally
    SlStatut.Free;
    SlResultat.Free;
  end;
end;


function TMADTPR.InsertionMelanges(DataSet: TFIBDataSet; const PremiereLigne, DerniereLigne : Integer;
    const Filename, FilenameReport : string;
    ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6 : Integer;
    ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6 : integer;
    ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6 : integer;
    ColIDDGAL, ColIDFICHE : Integer) : boolean;
// const
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import.csv';
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_all.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report.csv';
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HI\Import.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HI\Report.csv';
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_v3.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_v3.csv';
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_v3bis.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_v3bis.csv';
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_v3bis_test.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_v3bis_test.csv';
  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_2005_v2.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_2005_v2.csv';

  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_vl_v3.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_VL_v3.csv';

  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_vl_v3_non.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_VL_v3_non.csv';

  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_vl_v3_oui.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_VL_v3_oui.csv';

  // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_vl_v3_meltest.csv';
  // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_VL_v3_meltest.csv';

 // Filename = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Import_test1mel.csv';
 // FilenameReport = 'c:\doc\Projets et développements\MELOTO - Base mélanges authorisés\HH\Report_test1mel.csv';

  //    nbSomProdInsert, nbSomProdDoublon, nbSomProdDejaDansBase, nbSomProdPasDansBase, nbSomProdDejaDansBase_dosediff : integer;


var
  SlSource : TStrings;
  SlLigneCourante : TStrings;
  SlProduits : Tstrings;
  SlDoublons : Tstrings;
  SlResultat : Tstrings;

  nbSomProdDejaDansBase : Integer;
  nbSomProdPasDansBase  : Integer;
  nbSomProdDejaDansBase_dosediff : Integer;

  Sql : String;
  H,I,J : Integer;

  chUnite : string;

  aIdentobj : string[8];
  aIdRecord : Integer;
  CountMelanges : integer;

  FichierDGAL : boolean;

  tstDose, tstUnite : string;
  aDouble : double;
  chDouble : string;
  nbr43, NbPbR43, nbMelRef, nbMelRefPbAMM : integer;

  nbPresent : integer;
  chR43 : string;
  Somme, Produit : Double;
  StrSomme, StrProduit : String;

  strAnswer : string;
  strIdentobjMelange : string;

begin
// Comparaison AMM / nm produit !

  // Début : Button1Click

  nbMelRef := 0;
  nbMelRefPbAMM := 0;
  nbSomProdDejaDansBase := 0;
  nbSomProdPasDansBase := 0;
  nbSomProdDejaDansBase_dosediff := 0;

  SlSource := TStringList.Create;
  SlProduits := TStringList.Create;
  SlDoublons := TStringList.Create;
  SlResultat := TStringList.Create;

  result := true;
  
  try
    SlSource.LoadFromFile(Filename);
    CountMelanges := 0;

    // Tests avant insertion ...
    // Tests sur les produits

    {
    // liste des noms des produits ajoutés :
    GetStringListProduit(SlProduits, Filename, FilenameReport, colNomProduit1, colNomProduit2, colNomProduit3, colNomProduit4, colNomProduit5, colNomProduit6, PremiereLigne, DerniereLigne);
    }
    
    {
    // 1. Tous les produits ajoutés ont ils une AMM ?
    for i:= 0 to SlProduits.Count-1 do
    begin
      SLResultat.Add( 'Produit : ' + SlProduits.strings[I] + ' / Amm correspondant : ' + GetAmmFromNomProduit(BInsertMel,SlProduits.strings[I]) );
    end;
    }

    {
    // 2. tous les produits ajoutés sont ils des produits de reférence ?
    // ou n'a pas d'amm ...
    for i:= 0 to SlProduits.Count-1 do
    begin
      if Not( IsProduitreference(BInsertMel, GetAmmFromNomProduit(BInsertMel, SlProduits.strings[I])) ) then
        SLResultat.Add( 'Le produit : ' + SlProduits.strings[I] + ' n''est pas un produit de référence' );
    end;
    }

    // 3. Produit de référence manquant ???

    // 4. Tous les produits équivalents sont ils bien renseignés ???
    //   4.1 AMM
    //   4.2 Classment R43 ...
    //   4.3 Publié sur internet
    //   4.4 Utilisable dans Betsy

    // 5. Dose / Unité
    // 5.1 Dose / Dose compréhensibles ?
    // 5.2 toujours la même dose pour le même produit ?

  // Tests sur les mélanges :
    // 1. Nb de r43 par mélange
    // 2. Nb de mélanges déjà présents ...
    // 3. mélanges en doublon dans la feuille à insérer ?


    {
    // liste des couples uniques Somme Amm / Produit Amm :
    GetStringListSommeProduitDoublon(SlDoublons, Filename, FilenameReport, colAmmProduit1, colAmmProduit2, colAmmProduit3, colAmmProduit4, colAmmProduit5, colAmmProduit6, PremiereLigne, DerniereLigne);
    if (SlDoublons.Count = 0) then
      SLResultat.Add( 'Pas de doublons dans le fichier inséré par rapport aux couples somme / produit !')
    else
      for i:= 0 to SlDoublons.Count-1 do
        SLResultat.Add( 'Doublon : ' + SlDoublons.strings[I] );
    }


    // 4. Nb de sous mélanges générés ...

    For H := PremiereLigne-1 to DerniereLigne-1 do
      begin
            // Memo2.lines.Add('Analyse Fichier ITB');
            with SlSource do
            begin
              try
                // Chargement du fichier délimité
                SlLigneCourante := TStringList.Create;
                SlLigneCourante.Delimiter := ';';
                SlLigneCourante.QuoteChar := #0;
                GetDelimitedText(SlLigneCourante,SlSource.Strings[H]);

                (*
                // Test Nom
                Memo2.lines.Add('Nom produit1 : ' + GetNomProduit(StringListCourante.Strings[ColnomProduit1]));
                Memo2.lines.Add('Nom produit2 : ' + GetNomProduit(StringListCourante.Strings[ColnomProduit2]));
                Memo2.lines.Add('Nom produit3 : ' + GetNomProduit(StringListCourante.Strings[ColnomProduit3]));
                Memo2.lines.Add('Nom produit4 : ' + GetNomProduit(StringListCourante.Strings[ColnomProduit4]));
                Memo2.lines.Add('Nom produit5 : ' + GetNomProduit(StringListCourante.Strings[ColnomProduit5]));
                Memo2.lines.Add('Nom produit6 : ' + GetNomProduit(StringListCourante.Strings[ColnomProduit6]));
                *)

                {
                // test amm/nom + amm prod ref
                SLResultat.Add(IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit1]),SlLigneCourante.Strings[ColAmmProduit1]));
                SLResultat.Add(IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit2]),SlLigneCourante.Strings[ColAmmProduit2]));
                SLResultat.Add(IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit3]),SlLigneCourante.Strings[ColAmmProduit3]));
                SLResultat.Add(IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit4]),SlLigneCourante.Strings[ColAmmProduit4]));
                SLResultat.Add(IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit5]),SlLigneCourante.Strings[ColAmmProduit5]));
                SLResultat.Add(IsNomCorrespondAMM_Produitreference(BInsertMel, GetNomProduit(SlLigneCourante.Strings[ColnomProduit6]),SlLigneCourante.Strings[ColAmmProduit6]));
                }

                // Si produits de ref ...
                //
              if (IsProduitreference(BInsertMel, SlLigneCourante.Strings[colAMMProduit1])) then
                if (IsProduitreference(BInsertMel, SlLigneCourante.Strings[colAMMProduit2])) then
                 if (IsProduitreference(BInsertMel, SlLigneCourante.Strings[colAMMProduit3])) then
                   if (IsProduitreference(BInsertMel, SlLigneCourante.Strings[colAMMProduit4])) then
                     if (IsProduitreference(BInsertMel, SlLigneCourante.Strings[colAMMProduit5])) then
                       if (IsProduitreference(BInsertMel, SlLigneCourante.Strings[colAMMProduit6])) then
                       begin

                       (*
                       // Correspondance analyse des amm / noms :
                       nbMelRef := nbMelRef +1;
                if Not(IsNomCorrespondAMM(GetNomProduit(StringListCourante.Strings[ColnomProduit1]),StringListCourante.Strings[ColAMMProduit1])) then
                  begin
                    Memo2.lines.Add(inttostr(nbMelRefPbAMM) +': Pb correspondance AMM / Nom produit 1 : ' +StringListCourante.Strings[ColIDFICHE]+ '/' +GetNomProduit(StringListCourante.Strings[ColnomProduit1]) + '/' + GetNomProduit(StringListCourante.Strings[ColAMMProduit1]));
                    nbMelRefPbAMM := nbMelRefPbAMM +1;
                  end;

                if Not(IsNomCorrespondAMM(GetNomProduit(StringListCourante.Strings[ColnomProduit2]),StringListCourante.Strings[ColAMMProduit2])) then
                  begin
                    Memo2.lines.Add(inttostr(nbMelRefPbAMM) +': Pb correspondance AMM / Nom produit 2 : ' +StringListCourante.Strings[ColIDFICHE]+ '/' +GetNomProduit(StringListCourante.Strings[ColnomProduit2]) + '/' + GetNomProduit(StringListCourante.Strings[ColAMMProduit2]));
                    nbMelRefPbAMM := nbMelRefPbAMM +1;
                  end;

                if Not(IsNomCorrespondAMM(GetNomProduit(StringListCourante.Strings[ColnomProduit3]),StringListCourante.Strings[ColAMMProduit3])) then
                  begin
                    Memo2.lines.Add(inttostr(nbMelRefPbAMM) +': Pb correspondance AMM / Nom produit 3 : ' +StringListCourante.Strings[ColIDFICHE]+ '/' +GetNomProduit(StringListCourante.Strings[ColnomProduit3]) + '/' + GetNomProduit(StringListCourante.Strings[ColAMMProduit3]));
                    nbMelRefPbAMM := nbMelRefPbAMM +1;
                  end;

                if Not(IsNomCorrespondAMM(GetNomProduit(StringListCourante.Strings[ColnomProduit4]),StringListCourante.Strings[ColAMMProduit4])) then
                  begin
                    Memo2.lines.Add(inttostr(nbMelRefPbAMM) +': Pb correspondance AMM / Nom produit 4 : ' +StringListCourante.Strings[ColIDFICHE]+ '/' +GetNomProduit(StringListCourante.Strings[ColnomProduit4]) + '/' + GetNomProduit(StringListCourante.Strings[ColAMMProduit4]));
                    nbMelRefPbAMM := nbMelRefPbAMM +1;
                  end;

                if Not(IsNomCorrespondAMM(GetNomProduit(StringListCourante.Strings[ColnomProduit5]),StringListCourante.Strings[ColAMMProduit5])) then
                  begin
                    Memo2.lines.Add(inttostr(nbMelRefPbAMM) +': Pb correspondance AMM / Nom produit 5 : ' +StringListCourante.Strings[ColIDFICHE]+ '/' +GetNomProduit(StringListCourante.Strings[ColnomProduit5]) + '/' + GetNomProduit(StringListCourante.Strings[ColAMMProduit5]));
                    nbMelRefPbAMM := nbMelRefPbAMM +1;
                  end;

                if Not(IsNomCorrespondAMM(GetNomProduit(StringListCourante.Strings[ColnomProduit6]),StringListCourante.Strings[ColAMMProduit6])) then
                  begin
                    Memo2.lines.Add(inttostr(nbMelRefPbAMM) +': Pb correspondance AMM / Nom produit 6 : ' +StringListCourante.Strings[ColIDFICHE]+ '/' +GetNomProduit(StringListCourante.Strings[ColnomProduit6]) + '/' + GetNomProduit(StringListCourante.Strings[ColAMMProduit6]));
                    nbMelRefPbAMM := nbMelRefPbAMM +1;
                  end;
                end;
                  *)

                  (*
                  // nb R43 par mélange ...
                  nbR43 := GetNombreProduitR43(StringListCourante.Strings[ColAMMProduit1], StringListCourante.Strings[ColAMMProduit2], StringListCourante.Strings[ColAMMProduit3], StringListCourante.Strings[ColAMMProduit4], StringListCourante.Strings[ColAMMProduit5], StringListCourante.Strings[ColAMMProduit6]);
                  if ( nbR43 > 1 ) then
                    begin
                      // + de 1 R43
                      Memo2.lines.Add('Le mélange :' + StringListCourante.Strings[ColAMMProduit1] + '/' + StringListCourante.Strings[ColAMMProduit2] + '/' + StringListCourante.Strings[ColAMMProduit3] + '/' + StringListCourante.Strings[ColAMMProduit4] + '/' + StringListCourante.Strings[ColAMMProduit5] + '/' + StringListCourante.Strings[ColAMMProduit6] + ':' + inttostr(nbR43) + ' R43' );
                    end;
                  *)
                  try

                  // Calcul Somme / Produit
                  StrSomme := FloatToStr(calculSomme(SlLigneCourante.Strings[ColAMMProduit1], SlLigneCourante.Strings[ColAMMProduit2], SlLigneCourante.Strings[ColAMMProduit3], SlLigneCourante.Strings[ColAMMProduit4], SlLigneCourante.Strings[ColAMMProduit5], SlLigneCourante.Strings[ColAMMProduit6]));
                  StrProduit := FloatToStr(CalculProduit(SlLigneCourante.Strings[ColAMMProduit1], SlLigneCourante.Strings[ColAMMProduit2], SlLigneCourante.Strings[ColAMMProduit3], SlLigneCourante.Strings[ColAMMProduit4], SlLigneCourante.Strings[ColAMMProduit5], SlLigneCourante.Strings[ColAMMProduit6]));

                  // Nb de mélanges déja présents
                  strIdentobjMelange := GetIdentobjMelange_from_SommeProduitCalcul(BInsertMel, StrSomme,StrProduit);
                  if (strIdentobjMelange <> '') then
                     begin
                       // Mélange déjà présent :
                       inc(nbSomProdDejaDansBase);
                       // récupération identobj du mélange

                       SLResultat.Add(inttostr(H) + ': --> Le mélange (' +StrSomme + '/' + StrProduit+ ') composé des produits suivants :' + SlLigneCourante.Strings[ColAMMProduit1] + '/' + SlLigneCourante.Strings[ColAMMProduit2] + '/' + SlLigneCourante.Strings[ColAMMProduit3] + '/' + SlLigneCourante.Strings[ColAMMProduit4] + '/' + SlLigneCourante.Strings[ColAMMProduit5] + '/' + SlLigneCourante.Strings[ColAMMProduit6] + ': est déjà dans la base ...');

                       // Vérification des doses :
                          strAnswer := IsSommeProduit_doseequivalente(BInsertMel, StrSomme, StrProduit, SlLigneCourante.Strings[ColAMMProduit1], GetDose(SlLigneCourante.Strings[ColDoseProduit1]), SlLigneCourante.Strings[ColAMMProduit2], GetDose(SlLigneCourante.Strings[ColDoseProduit2]), SlLigneCourante.Strings[ColAMMProduit3], GetDose(SlLigneCourante.Strings[ColDoseProduit3]), SlLigneCourante.Strings[ColAMMProduit4], GetDose(SlLigneCourante.Strings[ColDoseProduit4]), SlLigneCourante.Strings[ColAMMProduit5], GetDose(SlLigneCourante.Strings[ColDoseProduit5]), SlLigneCourante.Strings[ColAMMProduit6], GetDose(SlLigneCourante.Strings[ColDoseProduit6]));
                         if ( strAnswer = '' ) then
                         begin
                           // SLResultat.Add('Dose égales !');
                         end
                       else
                         begin
                           // Dose différentes
                           SLResultat.Add(' --> --> ' + strAnswer);
                           inc(nbSomProdDejaDansBase_dosediff);

                           // La généaration du script sql de correction des doses
                           // se fait dans IsSommeProduit_doseequivalente

                           // Test valeurs des scripts
                           // SLResultat.Add(slScriptSQLCorrectionDose.Text);
                         end
                     end
                  else
                     begin
                       // mélange non présent ...
                       inc(nbSomProdPasDansBase);
                       SLResultat.Add('Le mélange ' +strIdentobjMelange+ '(' + StrSomme + '/' + StrProduit + ') composé des produits suivants :' + SlLigneCourante.Strings[ColAMMProduit1] + '/' + SlLigneCourante.Strings[ColAMMProduit2] + '/' + SlLigneCourante.Strings[ColAMMProduit3] + '/' + SlLigneCourante.Strings[ColAMMProduit4] + '/' + SlLigneCourante.Strings[ColAMMProduit5] + '/' + SlLigneCourante.Strings[ColAMMProduit6] + ': n''est pas présent dans la base ...');

                       // Génère script sql d'ajout ...
                       // ... 
                       // ...
                       
                     end;

                   except
                     result := false;
                     exit;
                   end;

                  // Nb de mélanges doublonnés ...

                  end;
              finally
                SlLigneCourante.Free;
              end;
            end;

      end;
      // bilan insertion
      // Memo2.lines.Add('NB mel ref : ' + inttostr(nbMelRef) + 'dont ' +inttostr(nbMelRefPbAMM)+ ' avec pb AMM / nom produit ...');

    SLResultat.Add('NB mel déjà en base : ' + inttostr(nbSomProdDejaDansBase));
    SLResultat.Add('dont mel avec doses dif : ' + inttostr(nbSomProdDejaDansBase_dosediff));

    if not directoryExists(extractFilePath(FilenameReport)) then
    CreateDir(extractFilePath(FilenameReport));

    SLResultat.SaveToFile(FilenameReport);
    RapportImportation := SlResultat.Text;

    // Application du sql généré
    // ScriptSQL.Execute;

  finally
    SlProduits.Free;
    SlSource.Free;
    SlDoublons.Free;
    SlResultat.Free;
  end;

end;

Procedure  TMADTPR.ExecuteScriptSQLCorrectionDose;
begin
  // tst
  slScriptSQLCorrectionDose.Clear;

  {
  slScriptSQLCorrectionDose.Add(' update hecpro50      set dose = 1.5      where identobj = ''00112934''      and idproduit = 8600389');
  slScriptSQLCorrectionDose.Add(' update hecpro50      set dose = 1      where identobj = ''00112934''      and idproduit = 8600389');
  }
  
  // Appel Creation des mélanges
  ExecuteScriptSQL(BInsertMel, slScriptSQLCorrectionDose);
end;

Procedure  TMADTPR.ExecuteScriptSQLCreation;
begin
  // Appel Correction Dose
  ExecuteScriptSQL(BInsertMel, slScriptSQLCreation);
end;

procedure TMADTPR.PrepareQueryMAT(QueryChanged, QueryActive: boolean; aLocalChercheText: string);
var
  oldActive : Boolean;

begin
  if (not QueryChanged) and (BMAT.Active) then Exit;
  
  with BMAT do
  begin
    oldActive := Active;
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select * from HECMAT50 mat');
    SelectSQL.Add (aLocalChercheText);
    SelectSQL.Add (' order by nom');
    Prepare;
    Active := OldActive;
  end;
end;

procedure TMADTPR.PrepareQueryMel(ADataset : TFIBDataset; QueryChanged,QueryActive : boolean ; aLocalChercheText: string; SQLWhereClause : TStringList);
var
  S : string;
  i : integer;
  OldActive : boolean;

begin
  if (not QueryChanged)  and (aDataset.Active) then

  with ADataset, MadLogin do
  begin
    S := '';
    OldActive := Active;
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select identobj, idobjloc, idtraitement, iddgal,amm, idfiche, statut ');
    SelectSQL.Add (' from melanges_phyto mel ');
    SelectSQL.Add (aLocalChercheText);
    SelectSQL.Add (' order by idfiche');

    if not Assigned (SQLWhereClause) then
       QueryActive := false
     else
       begin
         SelectSQL.Clear;
         SelectSQL.AddStrings (SQLWhereClause);
       end;

//    InternalPrepare;
    Prepare;
    Active := OldActive;
    Filtered := false;
    MADTPR.FQueryMELChanged := true;
  end;
end;

Function TMADTPR.CompteMelanges : integer;
var
  I : integer;
begin
 // comptage du nombre de lignes dans Bmelanges
 BMELANGES.First;
 I := 0;
 Result := 0;
 while not (BMELANGES.Eof) do
   begin
     BMELANGES.Next;
     Inc(I)
   end;
 Result := I;
 // curseur en première position
 BMELANGES.First;
end;

Function TMADTPR.CorrigeMelanges (aDateDepot : Tdatetime; aIdSatut : integer) : boolean;
begin
  Result := False;
  if ( (aDateDepot <> Datevide) OR (aIdSatut  <> 0) )  then
    begin
      //      Result := SetInfomelange(DSCorrectionMelange, aIdrecord, aDateDepot, aIDstatut);
      Result := SetInfomelange(BTEST, 2939, EncodeDate(2005,5,5), 1095523394);
//      Result := SetInfomelange(BMELANGES, 2939, EncodeDate(2005,5,5), 1095523394);
    end;
end;

procedure TMADTPR.DataModuleDestroy(Sender: TObject);
begin
// est-ce le bon evenement ???
  slScriptSQLCreation.Free;
  slScriptSQLCorrectionDose.Free;
end;

procedure TMADTPR.PrepareQueryTPR (QueryChanged, QueryActive : boolean; aLocalChercheText : string ; SQLWhereClause : TStringList;RechercheLibre : string; TypeRechercheLibre : integer);
var
  S : string;
  i : integer;
  OldActive : boolean;
  s2 : string;
  SaveCursor : TCursor;

const
  AliasTable ='tpr';
  atableName ='hectpr50';

begin
  if (not QueryChanged)  and (btpr.Active) then Exit;

  with MadLogin do
  begin
    S := '';
    case typeRechercheLibre of
      0 : s2 := 'TS$Select_AND';
      1 : s2 := 'TS$Select_OR';
    end;
    if not QueryActive  then
       begin
         s := 'SELECT '+AliasTable+'.* '+
              ' from '+aTableName+' '+AliasTable+
            aLocalChercheText;

         s := s+' order by '+aliasTable+'.nom';
       end
     else
       begin
         if RechercheLibre <> '' then
            s := ' select '+AliasTable+'.* from '+s2+'('''+UpperCase(AtableName)+''',''' +Recherchelibre+''', 0) TS  '+
            ' inner join '+ATableName+' '+AliasTable+' on '+AliasTable+'.fts_id = ts.obj_id '+
            aLocalChercheText
           else
            s := 'SELECT '+AliasTable+'.* '+
              ' from '+aTableName+' '+AliasTable+
            aLocalChercheText;

         if sqlWhereClause <> nil then
            begin
              s2 := SqlWhereClause.Text;
              if s2 <> '' then
                 begin
                   s := s+' where '+S2;
                 end;
            end;

         s := s+' order by '+aliasTable+'.nom ';

       end;

    SaveCursor := Screen.Cursor;
    OldActive := bTpr.Active;
    try
      Screen.Cursor := crHourGlass;
      if CompareText (BTpr.Selectsql[0],s)<> 0 then
         begin
           BTpr.Active := false;
           BTpr.SelectSql.Text := s;
           bTpr.Prepare;
           BTpr.Active := OldActive;
         end
       else
         SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpUpdateNodeTPR,0);
    finally
      Screen.Cursor := SaveCursor;
    end;
    BTpr.Filtered := false;

  end;
end;


end.
