unit UMAD;

interface

uses
  Windows, Messages, SysUtils, Classes, Forms, Dialogs,
  Bde,Db,DBTables,Dictios,HeCtn, CtnHecOpe50Lib, CtnHecAdr50Lib,UMessages,
  ComCtrls,UMadinit,IniFiles,
  CtnHecExp50Lib, CtnHecBib50Lib, CtnHecLoc50Lib, CtnHecDnr50Lib,
  CtnHecIrd50Lib, CtnHecDna50Lib, CtnHecDme50Lib, CtnHecDol50Lib,
  CtnHecDrl50Lib, CtnHecENR50Lib, CtnHecIrr50Lib, CtnHecSmi50Lib,
  CtnHecPbr50Lib, CtnHecSem50Lib, CtnHecInt50Lib, CtnHecIma50Lib,
  CtnHecImp50Lib, CtnHecAna50Lib, CtnHecRel50Lib, CtnHecAME50Lib,
  CtnHecPre50Lib, CtnHecTra50Lib, CtnHecSol50Lib, CtnHecRen50Lib,
  CtnHecMes50Lib, CtnHecErl50Lib, CtnHecMrl50Lib, CtnHecInd50Lib,
  CtnHecEnn50Lib, CtnHecRac50Lib, CtnHecPar50lib, CtnHecIar50Lib,
  CtnHecIpr50Lib, CtnHecTob50Lib, ExtCtrls, CtnHecToc50Lib, CtnHecPro50Lib,
  CtnHecReg50Lib, CtnHecIde50Lib, ObjetsBlocDefEssai, CtnHecRam50Lib,
  CtnHecStm50Lib, CtnHecVen50Lib;

type
  TMAD = class(TDataModule)
    SetBib: TCtnDataSet;
    EXP: TCtnHECEXP50;
    SetEXP: TCtnDataSet;
    SEXP: TDataSource;
    SADR: TDataSource;
    LOC: TCtnHecloc50;
    ADR: TCtnHECADR50;
    SetADR: TCtnDataSet;
    SBIB: TDataSource;
    SBEXP: TDataSource;
    SBadr: TDataSource;
    SetADRI: TCtnDataSet;
    Sadri: TDataSource;
    SBTOB: TDataSource;
    SBTOC: TDataSource;
    IPR: TCtnHECIPR50;
    SetIPR: TCtnDataSet;
    SIPR: TDataSource;
    TOC: TCtnHECTOC50;
    SetTOC: TCtnDataSet;
    STOC: TDataSource;
    TOB: TCtnHECTOB50;
    SetTOB: TCtnDataSet;
    STOB: TDataSource;
    SLOC: TDataSource;
    BIB: TCtnHECBIB50;
    LLOC: TCtnObjectList;
    ADRI: TCtnHECADR50;
    SBREG: TDataSource;
    SetREG: TCtnDataSet;
    SREG: TDataSource;
    LIDE: TCtnObjectList;
    SBBIB: TDataSource;
    REG: TCtnHECREG50;
    IDE: TCtnHECIDE50;
    L2: TCtnObjectList;
    SetBibIdentObj: TStringField;
    SetBibIdRecord: TIntegerField;
    SetBibAnnee: TStringField;
    SetBibCodeRegion: TStringField;
    SetBibRubrique: TStringField;
    SetBibCloture: TBooleanField;
    SetBibDateCloture: TDateField;
    SetBibTypeExperimentation: TStringField;
    SetBibTypeEssai: TStringField;
    SetBibLieuEssai: TStringField;
    SetBibDateSemis: TDateField;
    SetBibDateRecolte: TDateField;
    SetBibIdentObjEx: TStringField;
    SetBibParcelle: TStringField;
    SetBibIdentObjParc: TStringField;
    SetBibIdTypeEssai: TIntegerField;
    SetBibValide: TBooleanField;
    SetLOC: TCtnDataSet;
    ADRBaseAdresses: TCtnHECADR50;
    SetADRbaseadresses: TCtnDataSet;
    SourceADRBaseAdresses: TDataSource;
    SetTOBIdentObj: TStringField;
    SetTOBIdRecord: TIntegerField;
    SetTOBIdTypeObjet: TIntegerField;
    SetTOBDateCreation: TDateField;
    SetTOBNom: TStringField;
    SetTOBNomProvisoire: TStringField;
    SetTOBIdObtenteur: TIntegerField;
    SetTOBIdDistributeur: TIntegerField;
    SetTOBIdSpecification: TIntegerField;
    SetTOBIdPloidie: TIntegerField;
    SetTOBAnneeInscription: TDateField;
    SetTOBReInscription: TDateField;
    SetTOBCodeGEVES: TStringField;
    SetTOBCodeGNIS: TStringField;
    SetTOBDescription: TStringField;
    SetEXPIdentObj: TStringField;
    SetEXPIdRecord: TIntegerField;
    SetEXPUsine: TStringField;
    SetEXPIdAdresse: TIntegerField;
    SetEXPIdPaiement: TIntegerField;
    SetEXPExperimentateur: TStringField;
    SetEXPIdUsage: TIntegerField;
    Param: TCtnhecram50;
    ExpBaseEXP: TCtnHECEXP50;
    ADRBaseEXP: TCtnHECADR50;
    ADRIBaseEXP: TCtnHECADR50;
    SetADRBASEEXP: TCtnDataSet;
    SetADRIBaseEXP: TCtnDataSet;
    SetEXPBaseEXP: TCtnDataSet;
    SourceEXPBaseEXP: TDataSource;
    SADRBaseEXP: TDataSource;
    SADRIBaseEXP: TDataSource;
    LParBaseEXP: TCtnObjectList;
    PARBaseEXP: TCtnHECPAR50;
    setPARBaseEXP: TCtnDataSet;
    SParBaseEXP: TDataSource;
    IARBaseExp: TCtnHECIAR50;
    ESS: TCtnDefEssai;
    LPar: TCtnObjectList;
    PAR: TCtnHECPAR50;
    SetADRIdAdresse: TIntegerField;
    SetADRIdRecord: TIntegerField;
    SetADRDenomination: TStringField;
    SetADRTitre: TStringField;
    SetADRNom: TStringField;
    SetADRPrenom: TStringField;
    SetADRInfoAdresse: TMemoField;
    SetADRCodePostal: TStringField;
    SetADRCodeRegion: TStringField;
    SetADRCommune: TStringField;
    SetADRPays: TStringField;
    SetADRTelephone: TStringField;
    SetADRTelecopie: TStringField;
    SetADRIIdAdresse: TIntegerField;
    SetADRIIdRecord: TIntegerField;
    SetADRIDenomination: TStringField;
    SetADRITitre: TStringField;
    SetADRINom: TStringField;
    SetADRIPrenom: TStringField;
    SetADRIInfoAdresse: TMemoField;
    SetADRICodePostal: TStringField;
    SetADRICodeRegion: TStringField;
    SetADRICommune: TStringField;
    SetADRIPays: TStringField;
    SetADRITelephone: TStringField;
    SetADRITelecopie: TStringField;
    SetADRBASEEXPIdAdresse: TIntegerField;
    SetADRBASEEXPIdRecord: TIntegerField;
    SetADRBASEEXPDenomination: TStringField;
    SetADRBASEEXPTitre: TStringField;
    SetADRBASEEXPNom: TStringField;
    SetADRBASEEXPPrenom: TStringField;
    SetADRBASEEXPInfoAdresse: TMemoField;
    SetADRBASEEXPCodePostal: TStringField;
    SetADRBASEEXPCodeRegion: TStringField;
    SetADRBASEEXPCommune: TStringField;
    SetADRBASEEXPPays: TStringField;
    SetADRBASEEXPTelephone: TStringField;
    SetADRBASEEXPTelecopie: TStringField;
    SetADRIBaseEXPIdAdresse: TIntegerField;
    SetADRIBaseEXPIdRecord: TIntegerField;
    SetADRIBaseEXPDenomination: TStringField;
    SetADRIBaseEXPTitre: TStringField;
    SetADRIBaseEXPNom: TStringField;
    SetADRIBaseEXPPrenom: TStringField;
    SetADRIBaseEXPInfoAdresse: TMemoField;
    SetADRIBaseEXPCodePostal: TStringField;
    SetADRIBaseEXPCodeRegion: TStringField;
    SetADRIBaseEXPCommune: TStringField;
    SetADRIBaseEXPPays: TStringField;
    SetADRIBaseEXPTelephone: TStringField;
    SetADRIBaseEXPTelecopie: TStringField;
    setPARBaseEXPIdentObjEx: TStringField;
    setPARBaseEXPIdentObjPar: TStringField;
    setPARBaseEXPIdObj: TWordField;
    setPARBaseEXPIdRecord: TIntegerField;
    setPARBaseEXPCleDate: TDateField;
    setPARBaseEXPAnnee: TStringField;
    setPARBaseEXPNom: TStringField;
    setPARBaseEXPIdTopologie: TIntegerField;
    setPARBaseEXPCadastre: TStringField;
    setPARBaseEXPDescription: TStringField;
    setPARBaseEXPCommune: TStringField;
    setPARBaseEXPSurface: TFloatField;
    setPARBaseEXPIdOrientation: TIntegerField;
    setPARBaseEXPIdPente: TIntegerField;
    SetTOCAnnee: TStringField;
    SetTOCCodeProtocole: TStringField;
    SetTOCRubrique: TStringField;
    SetTOCTypeExperimentation: TStringField;
    SetTOCTypeEssai: TStringField;
    SetTOCPermutation: TBooleanField;
    SetTOCValide: TBooleanField;
    SetTOCIdentObj: TStringField;
    BBIB: TQuery;
    BBIBIDENTOBJ: TStringField;
    BBIBIDRECORD: TIntegerField;
    BBIBANNEE: TStringField;
    BBIBCLEANNEE: TSmallintField;
    BBIBCODEPROTOCOLE: TStringField;
    BBIBIDPROTOCOLE: TIntegerField;
    BBIBCODEIMPLANTATION: TStringField;
    BBIBCODEREGION: TStringField;
    BBIBRUBRIQUE: TStringField;
    BBIBCLOTURE: TStringField;
    BBIBDATECLOTURE: TDateTimeField;
    BBIBTYPEEXPERIMENTATION: TStringField;
    BBIBTYPEESSAI: TStringField;
    BBIBLIEUESSAI: TStringField;
    BBIBDATESEMIS: TDateTimeField;
    BBIBDATERECOLTE: TDateTimeField;
    BBIBIDENTOBJEX: TStringField;
    BBIBPARCELLE: TStringField;
    BBIBIDENTOBJPARC: TStringField;
    BBIBIDTYPEESSAI: TIntegerField;
    BBIBVALIDE: TStringField;
    BBIBAfficheEssai: TStringField;
    BEXP: TQuery;
    BEXPIDENTOBJ: TStringField;
    BEXPIDRECORD: TIntegerField;
    BEXPCODEREGION: TStringField;
    BEXPUSINE: TStringField;
    BEXPIDADRESSE: TIntegerField;
    BEXPIDPAIEMENT: TIntegerField;
    BEXPEXPERIMENTATEUR: TStringField;
    BEXPIDUSAGE: TIntegerField;
    BADR: TQuery;
    BTOB: TQuery;
    BTOC: TQuery;
    BREG: TQuery;
    BADRAffich: TStringField;
    BADRIDADRESSE: TIntegerField;
    BADRIDRECORD: TIntegerField;
    BADRCODEREGION: TStringField;
    BADRDENOMINATION: TStringField;
    BADRTITRE: TStringField;
    BADRNOM: TStringField;
    BADRPRENOM: TStringField;
    BADRINFOADRESSE: TMemoField;
    BADRCODEPOSTAL: TStringField;
    BADRCOMMUNE: TStringField;
    BADRPAYS: TStringField;
    BADRTELEPHONE: TStringField;
    BADRTELECOPIE: TStringField;
    UpdateBIB: TUpdateSQL;
    BBIBDATEIMPLANTATION: TDateTimeField;
    UpdateEXP: TUpdateSQL;
    UpdateADR: TUpdateSQL;
    UpdateTOB: TUpdateSQL;
    UpdateTOC: TUpdateSQL;
    UpdateREG: TUpdateSQL;
    BTOBIDENTOBJ: TStringField;
    BTOBIDRECORD: TIntegerField;
    BTOBIDTYPEOBJET: TIntegerField;
    BTOBDATECREATION: TDateTimeField;
    BTOBNOM: TStringField;
    BTOBNOMPROVISOIRE: TStringField;
    BTOBIDOBTENTEUR: TIntegerField;
    BTOBIDDISTRIBUTEUR: TIntegerField;
    BTOBIDSPECIFICATION: TIntegerField;
    BTOBIDPLOIDIE: TIntegerField;
    BTOBDESCRIPTION: TStringField;
    BTOBANNEEINSCRIPTION: TDateTimeField;
    BTOBREINSCRIPTION: TDateTimeField;
    BTOBCODEGEVES: TStringField;
    BTOBCODEGNIS: TStringField;
    setpar: TCtnDataSet;
    spar: TDataSource;
    PARLoc: TCtnHECPAR50;
    IAR: TCtnHECIAR50;
    SetIDE: TCtnDataSet;
    SIDE: TDataSource;
    BADRCPCommune: TStringField;
    UpdateTEO: TUpdateSQL;
    SBTEO: TDataSource;
    BTEO: TQuery;
    BTEOIDSTATION: TIntegerField;
    BTEOANNEE: TSmallintField;
    BTEOMOIS: TSmallintField;
    BTEOJOUR: TSmallintField;
    BTEOIDRECORD: TIntegerField;
    BTEOTN: TSmallintField;
    BTEOTX: TSmallintField;
    BTEORT: TSmallintField;
    BTEORJ: TSmallintField;
    BTEORN: TSmallintField;
    BTEODJ: TSmallintField;
    BTEODT: TSmallintField;
    BTEOHMN: TSmallintField;
    BTEOHMX: TSmallintField;
    BTEOETP: TSmallintField;
    BTEOINS: TSmallintField;
    BTEOTemp: TFloatField;
    BTEOHumi: TFloatField;
    BSTM: TQuery;
    UpdateSTM: TUpdateSQL;
    SBSTM: TDataSource;
    STM: TCtnHECSTM50;
    setSTM: TCtnDataSet;
    SSTM: TDataSource;
    BSTMIDSTATION: TIntegerField;
    BSTMIDRECORD: TIntegerField;
    BSTMNOM: TStringField;
    BSTMCOMMUNE: TStringField;
    BSTMIDTYPE: TIntegerField;
    BSTMIDGESTIONNAIRE: TIntegerField;
    BSTMPROPRIETAIRE: TStringField;
    QDEF: TQuery;
    LVEN: TCtnObjectList;
    VEN: TCtnHECVEN50;
    setVEN: TCtnDataSet;
    SVEN: TDataSource;
    SetTOCIdTypeReception: TIntegerField;
    DEF: TQuery;
    procedure BBIBFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BBIBCalcFields(DataSet: TDataSet);
    procedure BBIBAfterScroll(DataSet: TDataSet);
    procedure BIBAfterLoad(Sender: TObject);
    procedure BEXPAfterScroll(DataSet: TDataSet);
    procedure BADRAfterScroll(DataSet: TDataSet);
    procedure BTOCAfterScroll(DataSet: TDataSet);
    procedure BTOBAfterScroll(DataSet: TDataSet);
    procedure BREGAfterScroll(DataSet: TDataSet);
    procedure BADRCalcFields(DataSet: TDataSet);
    procedure IDEAfterLoadList(Sender: TObject; List: TCtnObjectList);
    procedure TOCAfterLOAD(Sender: TObject);
    procedure MADCreate(Sender: TObject);
    procedure IPRAfterLoadList(Sender: TObject; List: TCtnObjectList);
    procedure BEXPFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BADRFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BREGFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BTOCFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure MADDestroy(Sender: TObject);
    procedure BBIBBeforeOpen(DataSet: TDataSet);
    procedure BDeleteError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure BEXPBeforeOpen(DataSet: TDataSet);
    procedure BADRBeforeOpen(DataSet: TDataSet);
    procedure BTOBBeforeOpen(DataSet: TDataSet);
    procedure BTOCBeforeOpen(DataSet: TDataSet);
    procedure BREGBeforeOpen(DataSet: TDataSet);
    procedure ExpBaseEXPafterLOAD(Sender: TObject);
    procedure STOBDataChange(Sender: TObject; Field: TField);
    procedure ADRBaseAdressesAfterLoad(Sender: TObject);
    procedure SREGDataChange(Sender: TObject; Field: TField);
    procedure SetIDEAfterScroll(DataSet: TDataSet);
    procedure BTEOBeforeOpen(DataSet: TDataSet);
    procedure BTEOCalcFields(DataSet: TDataSet);
    procedure BSTMAfterScroll(DataSet: TDataSet);
    procedure BSTMBeforeOpen(DataSet: TDataSet);
    procedure BSTMDeleteError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);

  private
    { Déclarations privées }
    Madinit : TMadinit;
    FRAMFilter:STRING;
    FMasterLOC:String;
    FMadinitActive:Boolean;
    Function GetRamFilter:String;
    PROCEDURE SetRamFilter(Value : String);
    Procedure SetIdMasterLOC(Value:string);
    Function GetDispositifEssaiCourantExiste:BOOLEAN;
    Procedure SetMadinitActive(value:Boolean);
  public
    FQueryBIBChanged : boolean;
    FBIBSQLText : TStringList;
    FQueryEXPChanged : boolean;
    Property MadInitActive:Boolean Read FmadinitActive Write SetMadInitActive;
    Property RAMFilter:STRING Read GetRAMFilter Write SetRAMFilter;
    Property DispositifEssaiCourantExiste:BOOLEAN read GetDispositifEssaiCourantExiste;
    Property idMasterLOC: String Read FmasterLoc Write SetIdMasterLOC;
    procedure Store (Value : TCustomCtnObject);
    procedure SuppressLocal (Value : TCustomCtnObject; ADataset :TDataset);
    procedure CreeTreeViewChoixDonnee(TV : TTreeView; VoirDonCalc : boolean);
    procedure DatabaseExceptionHandler(Sender: TObject; E: Exception);
    procedure PrepareQueryBIB (QueryActive : boolean; SQLText : TStringList);
    procedure PrepareQueryEXP (QueryActive : boolean; SQLText : TStringList);
    procedure Quitte;
  end;


var
  MAD: TMAD;

implementation

{$R *.DFM}

uses
  Constantes,Registry,CtnSysTools,IdDictios,DbOutils,UMessagesDialogs,
  Usplash,UDBException,CtnHecRep50Lib;


procedure TMAD.MADDestroy(Sender: TObject);
begin
  FBIBSQLText.Free;
end;

procedure TMAD.Quitte;
begin
  if not Param.LoadResult then exit;
  Param.HeureFin := SysUtils.Time;
  Param.Connected := false;
  Param.Modified := true;
  Param.Store;
end;

procedure TMAD.MADCreate(Sender: TObject);
var
  s : string;
  i : integer;
  Reg : TRegistry;
  t1,t2,t3 : string;
  FIniSettings : TIniFile;

begin
  Application.OnException := DatabaseExceptionHandler;
  IPHost := IPHostAdress;
  if Assigned (CBSplash) then
     CBSplash ('Identification de la station...');

  Param.Utilisateur := UpperCase (NomUtilisateurReseau);
  Param.Application := 'HECTOR';
  Param.Load;
  if not Param.LoadResult then
     begin
       ShowMessage (LoadResString (@NonUtilisateur));
       Halt;
     end;
  if Assigned (CBSplash) then
     CBSplash ('Station '+Param.Utilisateur +' Ok');

  if Param.IsDelegation then
     DBOutils.Utilisateur := Param.CodeRegion
   else
     DBOutils.Utilisateur := 'P';

  Param.Jour := SysUtils.Date;
  Param.HeureDebut := SysUtils.Time;
  Param.Connected := true;
  Param.Version := GetVersion;
  Param.Modified := true;
  Param.Store;

  Reg := TRegistry.Create;
//  Reg.LazyWrite := False;
  try
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    Reg.OpenKey('\Software\FIBDatabase', True);
    {See if any of the BDE registry keys are missing. If so all of
     the keys will be created from the values in the ini file.}
    if Reg.ReadString('Hector_Base') = '' then
       Reg.WriteString('Hector_Base','bolero:f:\data\hector\hector.gdb');
    if Reg.ReadString('Hector_Local') = '' then
       if Param.isdelegation then
          begin
            Reg.WriteString('Hector_Local','LocalHost:c:\data\hector\hector.gdb');
          end
        else
            Reg.WriteString('Hector_Local','bolero:f:\data\hector\hector.gdb');
  finally
    Reg.Free;
  end; //try

// Initialisation du fichier ini
  T1 :='L''apport d''azote à effectuer pour la betterave est de : ';
  T2 := 'L''ITB préconise de ne pas dépasser : ';
  T3 :='Le calcul du bilan préconise un apport pour la betterave de : ';

  FIniSettings := TIniFile.Create(IniFileName);
  try
    FIniSettings.WriteString('AZOTE','L1',T1);
    FIniSettings.WriteString('AZOTE','L2',T2);
    FIniSettings.WriteString('AZOTE','L3',T3);
  finally
    FIniSettings.Free;
  end;

  Ess.Site := Dictionnaires.LibelleReduitToLibelle (idDic[diDicDelegation],Param.CodeRegion);
  
  if Assigned (CBSplash) then
     CBSplash ('Préparation des requêtes...');

  FQueryBIBChanged := true;
  FBIBSQLText := TStringList.Create;
  PrepareQueryBIB (false,nil);

  FQueryEXPChanged := true;
  PrepareQueryEXP (false,nil);

  //BADR
  with BADR do
  begin
    Active := false;
    S := '';
    Active := false;
    SQL.Clear;
    Params.Clear;
    SQL.Add ('select * from hecadr50');
    if (not Param.isAdministrateur) and (not Param.isSiege) then
       begin
         SQL.Add ('where');
         S := '(';
         for i := 1 to length (Param.DroitRegion) do
         begin
           if i = Length (Param.DroitRegion) then
            S := S+'CodeRegion="'+copy (Param.DroitRegion,i,1)+'")'
          else
            S := S + 'CodeRegion="'+copy (Param.DroitRegion,i,1)+'" or ';
          end;
       end;
    SQL.Add (S);
    SQL.Add ('order by Denomination,Nom,Prenom');
    Prepare;
//    ExecSQL;
  end;

  with BTOC do
  begin
    Active := false;
    S := '';
    Active := false;
    SQL.Clear;
    Params.Clear;
    SQL.Add ('select * from hectoc50');
    if (not Param.isAdministrateur) and (not Param.isSiege) then
       begin
         SQL.Add ('where');
         S := 'cleannee<='+YearToString(now);
       end;
    SQL.Add (S);
    SQL.Add ('order by CleAnnee,CodeProtocole');
    Prepare;
//    ExecSQL;
  end;
   //
  with BSTM do
  begin
    S := '';
    Active := false;
    SQL.Clear;
    Params.Clear;
    SQL.Add ('select * from HECSTM50');
    (*
    if (not Param.isAdministrateur) and (not Param.isSiege) then
       begin
        Rien de prévu ds ce sens ds la base (Code région n'existe pas)
         SQL.Add ('where');
         S := '(';
         for i := 1 to length (Param.DroitRegion) do
         begin
           if i = Length (Param.DroitRegion) then
            S := S+'CodeRegion="'+copy (Param.DroitRegion,i,1)+'")'
           else
            S := S + 'CodeRegion="'+copy (Param.DroitRegion,i,1)+'" or ';
         end;
       end;
    SQL.Add (S);
    *)
    SQL.Add ('order by Nom');  //'OrderBy IdStation,Nom' Classe selon département
    Prepare;
//    ExecSQL;
  end;
  //
  DEF.Active := false;
//  DEF0.TableName := CreateTableName (DEF0.DatabaseName,'HECDEF50');
end;


procedure TMAD.PrepareQueryBIB(QueryActive : boolean; SQLText : TStringList);
var
  S : string;
  i : integer;
  OldActive : boolean;

begin
  with BBIB do
  begin
    S := '';
    OldActive := Active;
    Active := false;
    SQL.Clear;
    Params.Clear;
    SQL.Add ('select * from hecbib50');
    SQL.Add ('where');
    FBIBSQLText.Clear;
    if not Assigned (SQLText) then
       QueryActive := false
     else
       FBIBSQLText.AddStrings (SQLText);

    if (QueryActive) and (SQLText.Count > 0) then
       begin
         SQL.AddStrings (SQLText);
       end
      else
        SQL.Add ('CleAnnee < '+IntToStr (-Year(Now)+3));

    if (not Param.isAdministrateur) and (not Param.isSiege) then
       begin
         S := 'and (';
         for i := 1 to length (Param.DroitRegion) do
         begin
           if i = Length (Param.DroitRegion) then
              S := S+'CodeRegion="'+copy (Param.DroitRegion,i,1)+'")'
            else
             S := S + 'CodeRegion="'+copy (Param.DroitRegion,i,1)+'" or ';
         end;
       end;

    if (not Param.isAdministrateur) and Param.isSiege then
       begin
         S := 'and ';
         S := S+'IDTYPEESSAI <> '+IntToStr (28500002);
       end;

    SQL.Add (S);
    SQL.Add ('order by CleAnnee,CodeProtocole,CodeRegion,CodeImplantation');
    Prepare;
    ExecSQL;
    Active := OldActive;
    Filtered := false;
    FQueryEXPChanged := true;
  end;
end;

procedure TMAD.PrepareQueryEXP(QueryActive : boolean; SQLText : TStringList);
var
  S : string;
  i : integer;
  OldActive : boolean;

begin
  with BEXP do
  begin
    S := '';
    OldActive := Active;
    Active := false;
    SQL.Clear;
    Params.Clear;
    sql.add('SELECT DISTINCT exp.IDENTOBJ, exp.IDRECORD, exp.CODEREGION, exp.USINE, exp.IDADRESSE, exp.IDPAIEMENT, exp.EXPERIMENTATEUR, exp.IDUSAGE');
    sql.add('from hecexp50 exp');
    if (not Param.isAdministrateur) and (not Param.isSiege) then
       begin
         if not Assigned (SQLText) then
            QueryActive := false;
         if (QueryActive) and (SQLText.Count > 0) then
            begin
             SQL.AddStrings (SQLText);
             SQL.Add ('where');
             if FBIBSQLText.Count > 0 then
                begin
                  SQL.Add ('(');
                  SQL.AddStrings (FBIBSQLText);
                  SQL.Add (') and');
                end;
            end
          else
           SQL.Add ('where');
         S := '(';
         for i := 1 to length (Param.DroitRegion) do
         begin
           if i = Length (Param.DroitRegion) then
            S := S+'CodeRegion="'+copy (Param.DroitRegion,i,1)+'")'
          else
            S := S + 'CodeRegion="'+copy (Param.DroitRegion,i,1)+'" or ';
          end;
       end
     else
       begin
         if not Assigned (SQLText) then
            QueryActive := false;
         if (QueryActive) and (SQLText.Count > 0) then
            begin
             SQL.AddStrings (SQLText);
             if FBIBSQLText.Count > 0 then
                begin
                  SQL.Add ('where');
                  SQL.AddStrings (FBIBSQLText);
                end;
            end;
       end;
    SQL.Add (S);
    SQL.Add ('order by Experimentateur');
    Prepare;
//    ExecSQL;
    Active := OldActive;
    Filtered := false;
  end;
end;

procedure TMAD.BBIBCalcFields(DataSet: TDataSet);
begin
   With BBIB DO  //Champ calculé pour affichage du CodeEssai
   BEGIN
     FieldByName('AfficheEssai').AsString:=
     Copy(FieldByName('IdentOBj').asString,3,5);
   END;

end;

{---------------------CtnHecBIB50.LOADCURRENT----------------}

procedure TMAD.BBIBAfterScroll(DataSet: TDataSet);
begin
  BIB.ActiveScrollingLoad (Dataset);   //charge lors d'un scroll
end;
{----------------------------------------------------------}


procedure TMAD.BIBAfterLoad(Sender: TObject);
VAR
  St:String; //st contient le code du type : "98711AN#"
begin
  St:=BIB.IdentObj+' '+Bib.TypeExperimentation+' '+Bib.Lieuessai;
  SendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeBIB,Longint(St));
  st:='BIB';
  //Message pour DetTOC  et autres forms avec un objet basé sur BIB
  //charge l'objet ESS de DetTOC quand on scrolle ds la base
  SendMessage(Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(st));
  Ess.Cloture := Bib.Cloture;
  If BIB.Cloture Then
     begin
       SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpCLOTURE,0);
       SendMessage(Application.MainForm.Handle,WM_TOBRFORM,WpCLOTURE,0);
     end
   Else
     begin
       SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpNoCLOTURE,0);
       SendMessage(Application.MainForm.Handle,WM_TOBrFORM,WpNoCLOTURE,0);
     end;
end;

procedure TMAD.BEXPAfterScroll(DataSet: TDataSet);
begin
  EXPBaseEXP.ActiveScrollingLOAD(Dataset);
end;

procedure TMAD.BADRAfterScroll(DataSet: TDataSet);
begin
  ADRBaseAdresses.ActiveScrollingLOAD(BADR);
end;

procedure TMAD.BTOCAfterScroll(DataSet: TDataSet);
begin
  TOC.ActiveScrollingLOAD(DataSet);
end;

procedure TMAD.BTOBAfterScroll(DataSet: TDataSet);
begin
  TOB.ActiveScrollingLoad(Dataset);
end;

procedure TMAD.BREGAfterScroll(DataSet: TDataSet);
begin
  REG.ActiveScrollingLOAD(DataSet);
end;

procedure TMAD.BADRCalcFields(DataSet: TDataSet);
Var
 st:string;
begin
//  BADR.OPEN;
  With Dataset do
  Begin
  St := FieldByName ('Denomination').AsString+' '+
        FieldByName ('Nom').AsString+' '+
        FieldByName ('Prenom').AsString;
  FieldByname('LibelleAffichage').asString := Trim (st);
  St := FieldByName ('Codepostal').AsString+' '+
        FieldByName ('Commune').AsString;

  FieldByname('CPCommune').asString := Trim(st);
  End;
end;

procedure TMAD.IDEAfterLoadList(Sender: TObject; List: TCtnObjectList);
begin
//   ShowMessage('AfterLoadList');//Ne marche pas
//   sendmessage(application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,0);
end;

procedure TMAD.TOCAfterLOAD(Sender: TObject);
Var
 st:string;
begin
  St:='TOC';
  Sendmessage(application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(st));
  //treeView
  St:=TOC.Annee+' '+TOC.CodeProtocole+' '+TOC.TypeExperimentation;
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeTOC,Longint(St));
end;


procedure TMAD.IPRAfterLoadList(Sender: TObject; List: TCtnObjectList);
Var
  st:String;
begin
  st:='IPR';
  IF TOC.CodeProtocole=IPR.CodeProtocole THEN
  SendMessage(Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(st));
end;

//Définit la Requête LOC selon qu'on est sur PAR ou sur BIB
procedure TMAD.SetIDMasterLOC(Value: string);
var
  st:String;
begin
  if Value = FMasterLoc then exit;
  FMasterLOC := Value;
  IF FMasterLOC = 'PAR' Then
     Begin   {  L1=CtnParentList de LOC }
//       If LparBaseExp.count = 0 then exit; //Pas de parcelle
       LLOC.CtnMaster := PARLoc; //Parcelles exploitant
       St:=' Informations Parcelles';
      End
   else
  IF FMasterLOC = 'EXP' then
     begin   //Infos Exploitation
       LLOC.CtnMaster := ExpBaseEXP;
       St:=' Informations Exploitation';
      end
   else
  IF FMasterLOC = 'BIB' Then
     Begin
       LLOC.CtnMaster := BIB;
       St:=' Informations Essai';
    End
    else
        begin
           LLOC.CtnMaster := nil;
           exit;
        end;
  SendMessage(Application.mainform.handle,WM_TOBRFORM,WpSetTitle,Longint(st));
end;


//Fonction privée appelée par main à chaque LOAD de BIB
function TMAD.GetDispositifEssaiCourantExiste: BOOLEAN;
Var
 Ec:string;
begin
  Result:=False;
  Ec:=Trim(BIB.IdentObj);
  If ec='' then exit;
  ESS.IdentObj:=Ec;
//  ESS.LOAD; //Charge juste CAR
  Result:=Ess.DispositifExiste(False);
end;


//*************************************************************************
//       DROITS D'ACCES ET FILTRAGES de AUX,TOC,REG,ADR,EXP
//*************************************************************************


procedure TMAD.BBIBFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  //  Filtrage données par parametres CtnHecRAM50
  if (Param.AnneeEnCours <> '') and (Param.AnneeEnCours <>'*') then
      Accept :=  (Dataset.FieldbyName ('Annee').AsString= Param.AnneeEnCours);
  if not Accept then exit;
  if (Param.IdRubriqueEnCours > 0) then
      Accept :=  (Dataset.FieldbyName ('Rubrique').AsString= Dictionnaires.IdToLibelle (idDic[didicRubrique],Param.IdRubriqueEnCours));

  if not Accept then exit;
  Accept := Param.HaveRight (Dataset.FieldbyName ('CodeRegion').AsString);
end;


procedure TMAD.BEXPFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
   //  Filtrage données par paRAMetres CtnHecRAM50
   Accept := Param.HaveRight (Dataset.FieldbyName ('CodeRegion').AsString);
end;

procedure TMAD.BADRFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  //  Filtrage données par paRAMetres CtnHecRAM50
   Accept := Param.HaveRight (Dataset.FieldbyName ('CodeRegion').AsString);
end;

procedure TMAD.BREGFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  //  Filtrage données par paRAMetres CtnHecRAM50

end;

procedure TMAD.BTOCFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  //  Filtrage données par paRAMetres CtnHecRAM50
  if (Param.IsAdministrateur) or (Param.IsSiege) then
     begin
       Accept := true;
       exit;
     end;
  Accept := Dataset.FieldbyName ('Valide').AsBoolean;
end;

function TMAD.GetRamFilter: String;
begin
  //récupère le filtre De ctnHecRAM50
  FRamFilter:='*';
  result:=FramFilter;
end;

procedure TMAD.SetRamFilter(Value: String);
begin
  // Applique le filtre chtHecRAM50

end;


procedure TMAD.BBIBBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base d''essais...');
end;

procedure TMAD.BEXPBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base d''expérimentateurs...');
end;

procedure TMAD.BADRBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base d''adresses...');
end;

procedure TMAD.BTOBBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base variétés...');
end;


procedure TMAD.BTOCBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base protocoles...');
end;

procedure TMAD.BREGBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base de regroupements...');
end;

 procedure TMAD.BTEOBeforeOpen(DataSet: TDataSet);
 begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base météo...');
 end;

//MAD auxilliaire

procedure TMAD.SetMadInitActive(Value:Boolean);
begin //active ou Désactive le MAD local
 IF not param.isDelegation then exit;
 TRY
   CASE value OF
   TRUE:
     BEGIN
       IF assigned(Madinit) then exit;
       MadInit := TMadinit.Create(Application);
       FmadInitActive := Value;
     end;
    FALSE:
      Begin
        IF not assigned (MadInit) Then exit;
        MadInit.free;
        MadInit:=NIL;
      end;
    end;
   EXCEPT
     Showmessage('Erreur de mise à jour base locale...');
   end;
   FMadInitActive:=Value;
 end;

procedure TMAD.BDeleteError(DataSet: TDataSet; E: EDatabaseError;
  var Action: TDataAction);
begin
  Action := daAbort;
end;

procedure TMAD.Store (Value : TCustomCtnObject);
var
  CtnLocal : TCustomCtnObject;
  Reference : TCtnClass;
  ClName : string;

begin
  Value.StoreWithPing;

(*
  if not Param.IsDelegation then exit;
  ClName := Value.ClassName+'Local';
  Reference := TCtnClass (GetClass (ClName));
  CtnLocal := nil;
  if Assigned (Reference) then
     CtnLocal := Reference.Create (self);
  if Assigned (CtnLocal) then
     begin
       CtnLocal.CreateDataset := true;
       CtnLocal.CopyContentFrom (Value);
       CtnLocal.Store;
       CtnLocal.Free;
     end;
*)

end;

procedure TMAD.SuppressLocal (Value : TCustomCtnObject;ADataset : TDataset);
var
  CtnLocal : TCustomCtnObject;
  Reference : TCtnClass;
  ClName : string;

begin
//  Value.Suppress;

  if Param.IsDelegation then
     begin
       ClName := Value.ClassName+'Local';
       Reference := TCtnClass (GetClass (ClName));
       CtnLocal := nil;
       if Assigned (Reference) then
          CtnLocal := Reference.Create (self);
       if Assigned (CtnLocal) then
          begin
            CtnLocal.CreateDataset := true;
            CtnLocal.CopyContentFrom (Value);
            CtnLocal.Suppress;
            CtnLocal.Free;
          end;
     end;

  if Assigned (ADataset) then
     with ADataset as TDBDataset do
     begin
       Delete; //On est en cache
       try
         ApplyUpdates; //Envoie sur serveur
         CommitUpdates; //Vide le cache *)
       except
       end;
     end;
end;


procedure TMad.CreeTreeViewChoixDonnee(TV : TTreeView; VoirDonCalc : boolean);
var
 Nd:TTreeNode;

 function SearchNode (T : TTreeView; Data : longint) : TTreeNode;
 var
   i : integer;
   n : TTreeNode;

 begin
   Result := nil;
   for i := 0 to T.Items.Count-1 do
   begin
     n := T.Items [i];
     if longint(n.Data) = data then
        begin
          Result := n;
          Break;
        end;
   end;
 end;

begin
  with DEF do
  begin
    Open;
    while not eof do
    begin
//      if FieldByName ('numtyp').AsInteger = 0 then
         begin
           if FieldByName ('idpreced').AsInteger= 0 then
              begin
                Nd := TV.Items.Add(NIL,FieldByname('Nom').asString)
              end
             else
              begin
                Nd := SearchNode (TV,fieldByName ('Idpreced').AsInteger);
                nd:=TV.items.AddChild(Nd,fieldByName('Nom').asString);
              end;
           Nd.Data := pointer(fieldByName ('IdentObj').AsInteger);
         end;
      Next;
    end;
    Close;
  end;
  with QDEf do
  begin
    SQL.Clear;
    SQL.Add ('SELECT Hecdef50.IDENTOBJ, Hecref50.IDTYPEDONNEE, Hecref50.NOM, Hecref50.IDDEF, Hecref50.IDCALC');
    SQL.Add ('FROM HECDEF50 def');
    SQL.Add ('INNER JOIN HECREF50 ref');
    SQL.Add ('ON  (ref.IDDEF = def.IDENTOBJ)');
    if not VoirDonCalc then
       SQL.Add ('WHERE  ref.IDCALC = 0');
    Open;
    while not eof do
    begin
      Nd := SearchNode (TV,fieldByName ('Iddef').AsInteger);
      nd:=TV.items.AddChild(Nd,fieldByName('Nom').asString);
      Nd.SelectedIndex := FieldByName('IdtypeDonnee').AsInteger;
      next;
    end;
    Close;
  end;


(*
VAR
 i:integer;
 Nd:ARRAY[0..10] Of TTreeNode;
 NumNoeud:ARRAY[0..10] of Integer;
 Niveau:Integer;
 Clefs:ARRAY[0..10] Of Integer;
 Premier : integer;

     procedure CreeNoeudEnfant(Maitre:Integer);
       begin
          if maitre=NumPrems then
          begin
             Dec(Niveau);
             EXIT;
          end;

          With Def Do
          begin
             first;
             while not eof do
             begin
                if fieldbyname(NomMaitre).asInteger=Maitre then
                begin
                   nd[niveau]:=TV.items.AddChild(Nd[Niveau-1],fieldByName(NomAffiche).asString);
                   Nd[Niveau].SelectedIndex := FieldByName('NumTYP').AsInteger;
                   Inc(Niveau);
                   clefs[niveau]:=FieldByname(NomChild).asInteger;
                   CreeNoeudEnfant(Clefs[Niveau]);
                   Locate(NomChild,Clefs[niveau],[]);
                   dec(niveau);
                end;
                next;
             end; //Eof
          end;
       end;


begin
  with QDef do
  begin
    SQL.Clear;
    SQL.Add ('SELECT Hecdef50.NOM,Hecdef50.IDENTOBJ,Hecdef50.IDPRECED, Hecref50.IDTYPEDONNEE, Hecref50.NOM, Hecref50.IDDEF, Hecref50.IDCALC');
    SQL.Add ('FROM HECDEF50 Hecdef50');
    SQL.Add ('INNER JOIN HECREF50 Hecref50');
    SQL.Add ('ON  (Hecref50.IDDEF = Hecdef50.IDENTOBJ)');
    if not VoirDonCalc then
       SQL.Add ('WHERE  Hecref50.IDCALC = 0');
    OPEN; //Branches du treeView
   end;

   FOR i:=0 to 10 DO
   Begin
     Nd [i]:=NIL;
     NumNoeud[i]:=0;
     Clefs[i]:=0;
   End;

   With QDef do //amorçage processus
   begin
      first;
      niveau:=0;
//      Premier :=
      while not eof do
      begin
        if fieldbyname(NomMaitre).AsInteger = numPrems then
          begin
             nd[NumNoeud[Niveau]]:=TV.Items.Add(NIL,FieldByname(NomAffiche).asString);
             Inc(Niveau);
             Clefs[0]:=FieldByName(NomChild).AsInteger;
             CreeNoeudEnfant(Clefs[0]);
             Locate(NomChild,Clefs[0],[]);
             Dec(Niveau);
          end;
        next;
      end;
   end;
  QDef.Close; //Branches du treeView
*)
end;

procedure TMad.DatabaseExceptionHandler(Sender: TObject; E: Exception);
var
  i: Word;
//  F: BDEEngineError;
  F :EDBEngineError;
  DBException: TDBException;
  ErrorInfo: DBIErrInfo;
  ErrorString : string;


function ShowErrorContext(eContext: Integer) : string;

var
  Ctxt: string;
begin
  SetLength(Ctxt, DBIMAXMSGLEN);
  DbiGetErrorContext(eContext, PChar(Ctxt));
  SetLength(Ctxt, StrLen(PChar(Ctxt)));
  Result := cTxt;
(*
  if (Ctxt > '') then
    ShowMessage(format('Error context string: %s',[Ctxt]));
*)
end;

begin
  if (E is EDBEngineError) then
      begin
        Application.CreateForm (TDBException,DBException);
        with DBException,Memo1.Lines do
        begin
          Add('== Begin Entries for Exceptions ==');
          Add(E.ClassName);
          F := EDBEngineError(E);
          Add('ErrorCount = ' + IntToStr(F.ErrorCount));
          for i := 0 to F.ErrorCount - 1  do
          begin
            Add(' ');
            Add('----------');
            Add(' ');
            Add('NativeError = ' + IntToStr(F.Errors[i].NativeError));
            Add('Message = ' + F.Errors[i].Message);
            Add('ErrorCode = ' + IntToStr(F.Errors[i].ErrorCode));
          end;
          Memo1.Lines.Add('== Error Informations ==');
          Check(DbiGetErrorInfo(True,ErrorInfo));
          Add('Error Number: ' + IntToStr(ErrorInfo.iError));
          Add('Error Code: ' + StrPas(ErrorInfo.szErrcode));
          if (StrLen(ErrorInfo.szContext[1]) <> 0) then
             Add('Error Context1: ' + StrPas(ErrorInfo.szContext[1]));
          if (StrLen(ErrorInfo.szContext[2]) <> 0) then
             Add('Error Context2: ' + StrPas(ErrorInfo.szContext[2]));
          if (StrLen(ErrorInfo.szContext[3]) <> 0) then
             Add('Error Context3: ' + StrPas(ErrorInfo.szContext[3]));
          if (StrLen(ErrorInfo.szContext[4]) <> 0) then
             Add('Error Context4: ' + StrPas(ErrorInfo.szContext[4]));
          SetLength(ErrorString, dbiMaxMsgLen + 1);
          Check(DbiGetErrorString(F.Errors[0].ErrorCode, PChar(ErrorString)));
          SetLength(ErrorString, StrLen(PChar(ErrorString)));
          Add(ErrorString);
          Memo1.Lines.Add('== End Entries for Exceptions ==');
          ShowModal;
        end;
        DBException.Free;
//        MADDestroy (self);
//        Application.Terminate;
      end;
end;



procedure TMAD.ExpBaseEXPafterLOAD(Sender: TObject);
begin
   //enlever ceci si pb affichage treeview
   sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeEXP,Longint(ExpBaseEXP.Experimentateur));

end;

procedure TMAD.STOBDataChange(Sender: TObject; Field: TField);
var
  st:string;
begin
  St:=TOB.Nom+'-'+Dictionnaires.IDToLibelle(IdDic[DidicObtenteur],Tob.Idobtenteur);
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeTOB,Longint(St));
end;


procedure TMAD.ADRBaseAdressesAfterLoad(Sender: TObject);
var
  st:string;
begin
  St:=ADRBaseAdresses.Nom+' '+ADRbaseAdresses.Prenom+' '+ADRBaseAdresses.Denomination;
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeADR,Longint(St));
end;

procedure TMAD.SREGDataChange(Sender: TObject; Field: TField);
var
  st:string;
begin
  St:=REG.annee+' '+REG.TYperegroup;
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeREG,Longint(St));
end;

procedure TMAD.SetIDEAfterScroll(DataSet: TDataSet);
var
 st:String;
begin
    St:=DataSet.FieldByName('IDObjEssai').AsString;
    If st='' then exit;
    SendMessage(Application.mainForm.Handle,WM_TODETFORM,WpIDEAfterScroll,Longint(St));
end;



procedure TMAD.BTEOCalcFields(DataSet: TDataSet);
begin
  With DataSet DO
  Begin  //chps calculés
   FieldByname('Humi').ASFloat:=(FieldByname('HMN').AsFloat+FieldByname('HMX').AsFloat)/2;
   FieldByname('Temp').ASFloat:=(FieldByname('TN').AsFloat+FieldByname('TX').AsFloat)/2;
  end;
end;

procedure TMAD.BSTMAfterScroll(DataSet: TDataSet);
begin
  STM.ActiveScrollingLoad(Dataset);  //semble défectueux
end;

procedure TMAD.BSTMBeforeOpen(DataSet: TDataSet);
begin
   if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base météo...');
end;

procedure TMAD.BSTMDeleteError(DataSet: TDataSet; E: EDatabaseError;
  var Action: TDataAction);
begin
    Action := daAbort;
end;

end.

