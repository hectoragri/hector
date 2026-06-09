{ 13/06/2018 17:54:02 (GMT+2:00) > [herve.escriou] checked in   }
{ 08/06/2018 08:10:51 (GMT+2:00) > [herve.escriou] checked in   }
{ 02/06/2018 21:09:35 (GMT+2:00) > [herve.escriou] checked in   }
{ 22/05/2018 12:51:50 (GMT+2:00) > [herve.escriou] checked in   }
{ 21/05/2018 15:37:13 (GMT+2:00) > [herve.escriou] checked in   }
{ 15/05/2018 22:52:18 (GMT+2:00) > [herve.escriou] checked in   }
{ 03/05/2018 18:01:07 (GMT+2:00) > [herve.escriou] checked in   }
{ 03/05/2018 15:57:50 (GMT+2:00) > [herve.escriou] checked in   }
{ 20/04/2018 15:36:46 (GMT+2:00) > [herve.escriou] checked in   }
{ 13/04/2018 11:07:29 (GMT+2:00) > [herve.escriou] checked in   }
{ 09/04/2018 01:00:26 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/03/2018 16:00:23 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/03/2018 09:06:26 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 01:09:03 (GMT+2:00) > [sysdba] checked in   }
unit uMADDic;

interface

uses
  Windows,SysUtils, Classes, DB, FIBDataSet,pFIBDataset,
  Dictios, CtnHecDic50Lib,
  xSuperObject,xSuperJSon,
  HeCtn, CtnHecDid50Lib, JvCsvData, FireDAC.UI.Intf, FireDAC.ConsoleUI.Wait,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.PG, FireDAC.Phys.PGDef, FireDAC.Comp.Client, FireDAC.Comp.UI,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet;

type
  TMADDic = class(TDataModule)
    SBDID: TDataSource;
    LDic: TCtnObjectList;
    DID: TCtnHECDID501;
    DIC: TCtnHECDIC501;
    setDID: TCtnDataSet;
    sDID: TDataSource;
    setDIC: TCtnDataSet;
    sDIC: TDataSource;
    BDID: TpFIBDataSet;
    Synonymes: TCtnHecdicmemodetail;
    setSyno: TCtnDataSet;
    sSyno: TDataSource;
    MSYN: TMasterCtnHecDicsyn;
    SYN: TCtnHecDicsyn;
    LSYN: TCtnObjectList;
    MAgroEdi: TMasterCtnHecDicAgroedi;
    AgroEdi: TCtnHecDicAgroEdi;
    lAgroEdi: TCtnObjectList;
    sAgroEdi: TDataSource;
    setAgroEdi: TCtnDataSet;
    ds: TJvCsvDataSet;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    PGBetadigitis: TFDConnection;
    procedure BDIDAfterScroll(DataSet: TDataSet);
    procedure setDICAfterInsert(DataSet: TDataSet);
    procedure DIDAfterLoad(Sender: TObject);
    procedure setDICAfterScroll(DataSet: TDataSet);
    procedure setDICBeforeScroll(DataSet: TDataSet);
  private
    { Déclarations privées }
    function storeData(const aCollectionName: string; aFieldsData, aWhereClause: ISuperObject): boolean;
    function RemoveData(const aCollectionName : string; aWhereClause: iSuperObject): boolean;
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure PrepareQueryDID (QueryChanged, QueryActive:boolean; aLocalChercheText : string; sqlWhereClause : TStringList; typerechercheLibre:Integer;recherchelibre:string);
    procedure ImporterSynonymes (aLcid,aIdCulture : integer);
    procedure ImporterItems (IdDic, aLCID, aIdCulture : integer; aListe : TStrings);
//    procedure ExportMongoDB;
    procedure ExportPGSQL;
  end;

var
  MADDic: TMADDic;

implementation

{$R *.dfm}

uses
  Forms,CtndbTools,CtnConsts,
  UMap,ObjetsStatutLib,
  UMessages,Controls,uMadlogin,
  system.json,
  fmx.dictios,
  IdDictios;

procedure TMADDic.Prepare;
begin
// Initialisation du fichier ini
  if Assigned (CBSplash) then
     CBSplash ('Préparation des requêtes...');

  CreateQuery (self,BDID,stAliasHector_Base,nil);
  BDID.Unidirectional := false;
  BDID.Transaction.Active := true;
end;

procedure TMADDic.BDIDAfterScroll(DataSet: TDataSet);
begin
  DID.ActiveScrollingLoad (Dataset);
end;

procedure TMADDic.setDICAfterInsert (DataSet: TDataSet);
begin
  DIC.InitChildCtnObject(ldic);
  Dataset.FieldByName('iddictionnaire').AsInteger := DIC.IdDictionnaire;
  Dataset.FieldByName('idculture').AsInteger := DIC.IdCulture;
  Dataset.FieldByName('lcid').AsInteger := DIC.lcid;
  Dataset.FieldByName('idrecord').AsInteger := DIC.IdRecord;
  Dataset.FieldByName('idelement').AsInteger := DIC.IdElement;
  Dataset.FieldByName('idordre').AsInteger := DIC.IdOrdre;
  Dataset.FieldByName('visible').AsBoolean := DIC.visible;
end;

procedure TMADDic.setDICAfterScroll (DataSet: TDataSet);
var
  Ctn : TCustomCtnObject;
  CtnMAgroEdi : TCustomCtnObject ;

begin
  if dataset.State in [dsInsert,dsEdit] then dataset.Post;
  SendMessage (Application.MainForm.handle,WM_TODETFORM,WpAfterScrollDIC,0);
  ctn := maddic.Did.CurrentObjectItems;
  CtnMAgroEdi := ctn.CtnObjectByClassName ('TMasterCtnHecDicAgroEdi') as TMasterCtnHecDicAgroEdi;

   setAgroEdi.CtnObject := CtnMAgroEdi.CtnList.CtnDetail;
   CtnMAgroEdi.CtnList.EnabledAddInsert := true;
end;

procedure TMADDic.setDICBeforeScroll (DataSet: TDataSet);
begin
  SendMessage (Application.MainForm.handle,WM_TODETFORM,WpBeforeScrollDIC,0);
end;

procedure TMADDic.DIDAfterLoad (Sender: TObject);
begin
  SendMessage (Application.MainForm.handle,WM_TODETFORM,wpRefresDetail,0);
end;

procedure TMADDic.ImporterItems (IdDic,aLCID,aIdCulture : integer; aListe: TStrings);
var
  i : integer;

begin
  for i := 0 to aListe.Count-1 do
  begin
    if trim(aListe[i]) <> '' then
    Dictios.CreateNewItem (IdDic,aLCID,0,Trim(aliste[I]),copy (trim(aListe[i]),1,5));
  end;
end;

procedure TMADDic.ImporterSynonymes (aLcid,aIdCulture : integer);
var
  oSyn :  TCtnHecDicMemoDetail;
  i : integer;
(*
  l,l1,l2 : TStringList;
  s : string;
  idxDico : integer;
  idxItem : integer;
  idxSynonyme1 : integer;
  idxSynonyme2 : integer;
*)

begin
  oSyn := TCtnHecDicMemoDetail.CreateWithDataset(self);
(*
  l := TStringList.Create;
  l1 := TStringList.Create;
  l2 := TStringList.Create;
*)
  try
    if Map.Importation.Execute then
       begin
         ActiveProgressBarDlg ('Importation des données...');
         ds.LoadFromFile(Map.Importation.FileName);
         i := 0;
         while not ds.eof do
         begin
           ProgressBarDlg (Trunc(i/ ds.recordCount)*100);
           oSyn.IdDictionnaire := ds.fieldByName ('Num dico').AsInteger;
           oSyn.IdElement := ds.fieldByName ('Identifiant').AsInteger;
           oSyn.LCID := alcid;
           oSyn.IdCulture := aIdCulture;
           oSyn.Load;
//           if not oSyn.LoadResult then continue;
           oSyn.IdDictionnaire := ds.fieldByName ('Num dico').AsInteger;
           oSyn.IdElement := ds.fieldByName ('Identifiant').AsInteger;
           oSyn.Memo.AsString := ds.fieldByName ('Type de matériel agricole').AsString+
           ' '+ds.fieldByName ('Détail du type de matériel').AsString;
           oSyn.Modified := true;
           oSyn.Store;
           inc(i);
           ds.Next;
         end;

(*
         l.LoadFromFile(Map.Importation.FileName);
         l1.Delimiter := #9;
         l1.StrictDelimiter := true;
         L1.DelimitedText := l[0];  // titre des colonnes

         ActiveProgressBarDlg ('Importation des données...');

         idxDico := l1.IndexOf('Num dico');
         idxItem := l1.IndexOf('Identifiant');
         idxSynonyme1 := l1.IndexOf('Type de matériel agricole');
         idxSynonyme2 := l1.IndexOf('Détail du type de matériel');
         for i := 1 to l.Count-1 do
         begin
           ProgressBarDlg (Trunc(i/ l.Count)*100);
           l2.Delimiter := #9;
           l2.StrictDelimiter := true;
           L2.DelimitedText := l[i]; // valeur des colonnes
           if l2.Count <> l1.Count then continue;
           oSyn.IdDictionnaire := StrToInt(L2[idxDico]);
           oSyn.IdElement := StrToInt(L2[idxItem]);
           oSyn.Load;
//           if not oSyn.LoadResult then continue;
           oSyn.IdDictionnaire := StrToInt(L2[idxDico]);
           oSyn.IdElement := StrToInt(L2[idxItem]);
           oSyn.Memo.AsString := l2[idxSynonyme1]+' '+l2[idxSynonyme2];
           oSyn.Modified := true;
           oSyn.Store;
         end;
*)
       end;
  finally
(*
    l.Free;
    l1.Free;
    l2.Free;
*)
    oSyn.Free;
    DesactiveProgressBarDlg;
  end;
end;

//-----------------------------------------------------------------------------
procedure TMADDic.PrepareQueryDid (QueryChanged, QueryActive:boolean; aLocalChercheText : string; sqlWhereClause : TStringList; typeRechercheLibre:Integer;recherchelibre:string);
var
  S : string;
  i : integer;
  OldActive : boolean;
  s2 : string;
  SaveCursor : TCursor;

const
  AliasTable ='did';
  atableName ='hecdid50';

begin
  if (not QueryChanged)  and (bdid.Active) then Exit;

  with MadLogin do
  begin
    S := '';
    case typeRechercheLibre of
      0 : s2 := 'TS$Select_AND';
      1 : s2 := 'TS$Select_OR';
    end;
    if not QueryActive  then
       begin
         s := 'SELECT distinct '+AliasTable+'.* '+
              ' from '+aTableName+' '+AliasTable+
            aLocalChercheText;

         s := s +' where '+aliasTable+'.actif=''T'' ';
//         s := s+' order by '+aliasTable+'.nom';
         s:=S+' order by '+aliasTable+'.famille,'+aliasTable+'.sousfamille, '+aliasTable+'.idobj, '+aliasTable+'.lcid , '+aliasTable+'.idculture ';
       end
     else
       begin
         if RechercheLibre <> '' then
            s := ' select distinct '+AliasTable+'.* from '+s2+'('''+UpperCase(AtableName)+''',''' +Recherchelibre+''', 0) TS  '+
            ' inner join '+ATableName+' '+AliasTable+' on '+AliasTable+'.fts_id = ts.obj_id '+
            aLocalChercheText
           else
            s := 'SELECT distinct '+AliasTable+'.* '+
              ' from '+aTableName+' '+AliasTable+
            aLocalChercheText;

(*
         if sqlWhereClause <> nil then
            begin
              s2 := SqlWhereClause.Text;
              if s2 <> '' then
                 begin
                   s := s+' where '+S2;
                 end;
            end;
*)

         s := s +' where '+aliasTable+'.actif=''T'' ';
//         if aLocalChercheText = '' then
            s:=S+' order by '+aliasTable+'.famille,'+aliasTable+'.sousfamille, '+aliasTable+'.idobj, '+aliasTable+'.lcid , '+aliasTable+'.idculture ';

       end;

    SaveCursor := Screen.Cursor;
    OldActive := bDID.Active;
    try
      Screen.Cursor := crHourGlass;
      BDID.Active := false;
      BDID.SelectSql.Text := s;
      bDID.Prepare;
      BDID.Active := OldActive;
    finally
      Screen.Cursor := SaveCursor;
    end;
  end;
end;
//-----------------------------------------------------------------------------

(*
procedure TMadDic.ExportMongoDB;
var
  didMongo : tListBeta_dictio;
  dicMongo : tBeta_Itemdictio;
  i : integer;
  ldic : TCustCtnHecDic50;
  dDic : TCtnHecdicmemodetail;
  Coll: TMongoCollection;
  doc: variant;
  Client: TMongoClient;
  DB: TMongoDatabase;
  serverTime: TDateTime;
  res: variant; // we will return the command result as TDocVariant
  errmsg: RawUTF8;
  s : string;

function CleanUUID (aValue : string) : string;
begin
  Result := aValue;
  Result := Result.Replace('-','',[rfReplaceall]);
  Result := Result.Replace('{','',[rfReplaceall]);
  Result := Result.Replace('}','',[rfReplaceall]);
end;

function CreateUUId : string;
var
  u : TGuid;

begin
  if CreateGuid(u) = 0 then
    Result := GuidToString(u)
  else
    Result := '';
  Result := Result.Replace('-','',[rfReplaceall]);
  Result := Result.Replace('{','',[rfReplaceall]);
  Result := Result.Replace('}','',[rfReplaceall]);
end;

function ConvertToMongoJSON (ajson : string; aId : string) : string; overload;
var
  j,jk,j2 : TJsonObject;

begin
{$ifndef Android}
  aId := CleanUUID (aId);
  if aId ='' then
     aId := CreateUUID;
  jk := TJsonObject.Create;
  j := TJsonObject.Create;
  try
    j2 := TJSonObject.Create;
    j2.AddPair ('$oid',aId); //ObjectID);
    j.AddPair('_id',J2);
    j.AddPair('dataset',TJSONObject.ParseJSONValue(aJson));
    Result := j.ToString;
  finally
   j.Free;
  end;
{$else}
  Result := '';
{$endif}
end;




begin
  didMongo := tListBeta_dictio.Create;
  dDic := TCtnHecdicmemodetail.CreateWithDataset(self);
  try
    didMongo.IdDictio := did.IdObj;
    didMongo.IdObjSource := did.IdObjSource;
    didMongo.famille := did.Famille;
    didMongo.sousfamille := did.sousFamille;
    didMongo.description := did.description;
    didMongo.actif := did.actif;
    didMongo.ordrealpha := did.ordrealpha;
    didMongo.lcid := did.lcid;
    didMongo.lang := GetLangRec (did.lcid).cultureCode; //Dictionnaires.IdToLibelleReduit (idDic[diDiclangue],did.lcid);
    didMongo.DateExport := now; //did.DateExport;
    didMongo.LastModified := didmongo.DateExport;
    didmongo.idculture := did.idculture;
//    for I := 0 to did.CountElement-1 do
    for ldic in did do
    if ldic.Visible then
       begin
//        dic := did.ObjectItems[i] as TCustCtnHecDic50;
        dDic.IdDictionnaire := ldic.IdDictionnaire;
        dDic.IdElement := ldic.IdElement;
        dDic.LCID := lDic.LCId;
        dDic.Load;
        dicMongo := tBeta_itemDictio.Create;
        dicMongo.lib := ldic.Libelle.SubString (0,1).ToUpper + (ldic.Libelle).toLower.Remove (0,1);
        dicMongo.libreduit := ldic.LibelleReduit;
        dicMongo.idelement := ldic.IdElement;
        dicMongo.unite := ldic.IdUnite;
        dicMongo.iddictio := ldic.IdDictionnaire;
        dicMongo.ordre := ldic.IdOrdre;
        dicMongo.idsousdictio := ldic.IdSousDictionnaire;
        dicmongo.usage := ldic.Usage;
        dicMongo.societe := ldic.IdSociete;
        dicmongo.lcid := ldic.lcid;
        dicmongo.idculture := ldic.idculture;
        dicmongo.visible := ldic.visible;
        if dDic.LoadResult then
           dicMongo.description := ddic.Memo.AsString
         else
           dicMongo.description := '';
        didMongo.add (dicMongo);
      end;
    didMongo.Pack;
    Client := TMongoClient.Create('192.168.1.142',27017);
    try
      DB := Client.Database['betadigitis'];
      errmsg := DB.RunCommand('hostInfo',res); // run a command
      if errmsg<>'' then
         exit; // quit on any error
      serverTime := res.system.currentTime; // direct conversion to TDateTime

      Coll := DB.CollectionOrCreate['beta_dictionnaires'];
      Coll.Remove(BSONVariant('{dataset.fields.lang:"'+didMongo.Lang+
                                '",dataset.fields.iddictio:'+IntToStr(didMongo.Iddictio)+
                                ',dataset.fields.lcid:'+IntToStr (didMongo.lcid)+
                                ',dataset.fields.idculture:'+IntToStr(didMongo.idculture)+'}')); //'{dataset.fields.IdDictio:91925681,dataset.fields.idlanguage:"fr-fr"}'
      s := didMongo.toJson;
      doc := TDocVariant.NewJSON(ConvertToMongoJSON (s,''),[dvoValueCopiedByReference]);
      coll.Save(doc);

    finally
      Client.Free; // will release the DB instance
    end;

  finally
    didmongo.Free;
    dDic.Free;
  end;
end;
*)
function TMadDic.storeData(const aCollectionName: string; aFieldsData, aWhereClause: ISuperObject): boolean;
var
  q : TfdQuery;
  rec : integer;
  oItem : ICast;
  s,s2 : string;
  afName : string;

  function dsetJson (aJson : string) : string;
  var
    x : ISuperObject;

  begin
    Result := '';
    x := so ();
    x.o['dataset'] := so (aJson);
    Result := x.asJson;
  end;

begin
  Result := true;
  q := tfdQuery.create (self);
  try
    q.connection := PGBetadigitis;
    s := ' where ';
    for oItem in awhereClause do
    begin
      if s <> ' where ' then
         s := s+' and ';

      s := s+oItem.name+'=:'+oItem.name;

      case oItem.dataType of
        xSuperJSon.dtString : q.Params.add(oItem.name,oItem.AsString); //q.ParamByName (oItem.name).AsString := oItem.AsString;

        xSuperJSon.dtInteger : q.Params.add(oItem.name,oItem.AsInteger);
        xSuperJSon.dtFloat : q.Params.add(oItem.name,oItem.AsFloat);
        xSuperJSon.dtBoolean : q.Params.add(oItem.name,oItem.AsBoolean);
        xSuperJSon.dtDateTime,
        xSuperJSon.dtDate,
        xSuperJSon.dtTime : q.Params.add(oItem.name,oItem.AsDateTime);
      end;

      aFName := oItem.name;
    end;

    q.sql.text := 'select '+aFName+' from '+aCollectionName+s;
    try
      q.Active := true;
    except
      exit;
    end;
    rec := q.recordCount;
    q.Active := false;
    q.sql.text := '';
    if rec > 0 then
       begin
         s := ' set ';
         for oItem in aFieldsData do
         begin
           if s <> ' set ' then
              s := s+',';

           s := s+oItem.name+'=:'+oItem.name;

           if sameText ('jsondata',oItem.name) then
              begin
                q.Params.add (oItem.name, dsetJson (oItem.asString));
                q.ParamByName (oItem.name).DataTypeName := 'json';
              end
            else
             case oItem.dataType of
               xSuperJSon.dtString : q.Params.add(oItem.name,oItem.AsString);
               xSuperJSon.dtInteger : q.Params.add(oItem.name,oItem.AsInteger);
               xSuperJSon.dtFloat : q.Params.add(oItem.name,oItem.AsFloat);
               xSuperJSon.dtBoolean : q.Params.add(oItem.name,oItem.AsBoolean);
               xSuperJSon.dtDateTime,
               xSuperJSon.dtDate,
               xSuperJSon.dtTime : q.Params.add(oItem.name,oItem.AsDateTime);
             end;
         end;

         q.sql.text := 'update '+aCollectionName+s;
         s := ' where ';
         for oItem in awhereClause do
         begin
           if s <> ' where ' then
              s := s+' and ';

           s := s+oItem.name+'=:'+oItem.name;

           case oItem.dataType of
             xSuperJSon.dtString : q.ParamByName (oItem.name).AsString := oItem.AsString;
             xSuperJSon.dtInteger : q.ParamByName (oItem.name).AsInteger := oItem.AsInteger;
             xSuperJSon.dtFloat : q.ParamByName (oItem.name).AsFloat := oItem.AsFloat;
             xSuperJSon.dtBoolean : q.ParamByName (oItem.name).AsBoolean := oItem.AsBoolean;
             xSuperJSon.dtDateTime,
             xSuperJSon.dtDate,
             xSuperJSon.dtTime : q.ParamByName (oItem.name).AsDateTime := oItem.AsDateTime;
           end;

         end;
         q.sql.text := q.sql.text+s;
       end
     else
       begin
         s := ' ( ';
         s2 := ' ( ';
         for oItem in aFieldsData do
         begin
           if s <> ' ( ' then
              s := s+',';
           s := s+oItem.name;
           if s2 <> ' ( ' then
              s2 := s2+',';
           s2 := s2+':'+oItem.Name;

           if sameText ('jsondata',oItem.name) then
              begin
                q.Params.add(oItem.name,dsetJson (oItem.asString));
                q.ParamByName (oItem.name).DataTypeName := 'json';
              end
            else
             case oItem.dataType of
               xSuperJSon.dtString : q.Params.add(oItem.name,oItem.AsString);
               xSuperJSon.dtInteger : q.Params.add(oItem.name,oItem.AsInteger);
               xSuperJSon.dtFloat : q.Params.add(oItem.name,oItem.AsFloat);
               xSuperJSon.dtBoolean : q.Params.add(oItem.name,oItem.AsBoolean);
               xSuperJSon.dtDateTime,
               xSuperJSon.dtDate,
               xSuperJSon.dtTime : q.Params.add(oItem.name,oItem.AsDateTime);
             end;
         end;
         q.sql.text := 'insert into '+aCollectionName+
         s+' ) values '+s2+' ) ';

       end;
    try
      q.ExecSQL;
    except
    end;
  finally
    q.free;
  end;
end;

function TMadDic.RemoveData(const aCollectionName : string; aWhereClause: iSuperObject): boolean;
var
  oItem : ICast;
  s : string;
  q: TFdquery;

begin
  Result := true;
  s := ' where ';
  q := TFdquery.create (self);
  try
    q.connection := PGBetadigitis;
    for oItem in awhereClause do
    begin
      if s <> ' where ' then
         s := s+' and ';

      s := s+oItem.name+'=:'+oItem.name;

      case oItem.dataType of
        xSuperJSon.dtString : q.Params.add(oItem.name,oItem.AsString); //q.ParamByName (oItem.name).AsString := oItem.AsString;

        xSuperJSon.dtInteger : q.Params.add(oItem.name,oItem.AsInteger);
        xSuperJSon.dtFloat : q.Params.add(oItem.name,oItem.AsFloat);
        xSuperJSon.dtBoolean : q.Params.add(oItem.name,oItem.AsBoolean);
        xSuperJSon.dtDateTime,
        xSuperJSon.dtDate,
        xSuperJSon.dtTime : q.Params.add(oItem.name,oItem.AsDateTime);
      end;

    end;
    q.sql.text := 'delete from '+aCollectionName+ s;

    q.ExecSQL
  finally
    q.free;
  end;
end;


procedure TMADDic.ExportPGSQL;
var
  didMongo : tListBeta_dictio;
  dicMongo : tBeta_Itemdictio;
  odic : TBeta_itemDictio;
  i : integer;
  ldic : TCustCtnHecDic50;
  dDic : TCtnHecdicmemodetail;
  s : string;
  obj : iSuperObject;

function CleanUUID (aValue : string) : string;
begin
  Result := aValue;
  Result := Result.Replace('-','',[rfReplaceall]);
  Result := Result.Replace('{','',[rfReplaceall]);
  Result := Result.Replace('}','',[rfReplaceall]);
end;

function CreateUUId : string;
var
  u : TGuid;

begin
  if CreateGuid(u) = 0 then
    Result := GuidToString(u)
  else
    Result := '';
  Result := Result.Replace('-','',[rfReplaceall]);
  Result := Result.Replace('{','',[rfReplaceall]);
  Result := Result.Replace('}','',[rfReplaceall]);
end;

function ConvertToMongoJSON (ajson : string; aId : string) : string; overload;
var
  j,jk,j2 : TJsonObject;

begin
{$ifndef Android}
  aId := CleanUUID (aId);
  if aId ='' then
     aId := CreateUUID;
  jk := TJsonObject.Create;
  j := TJsonObject.Create;
  try
    j2 := TJSonObject.Create;
    j2.AddPair ('$oid',aId); //ObjectID);
    j.AddPair('_id',J2);
    j.AddPair('dataset',TJSONObject.ParseJSONValue(aJson));
    Result := j.ToString;
  finally
   j.Free;
  end;
{$else}
  Result := '';
{$endif}
end;




begin
  didMongo := tListBeta_dictio.Create;
  dDic := TCtnHecdicmemodetail.CreateWithDataset(self);
  try
    didMongo.IdDictio := did.IdObj;
    didMongo.IdObjSource := did.IdObjSource;
    didMongo.famille := did.Famille;
    didMongo.sousfamille := did.sousFamille;
    didMongo.description := did.description;
    didMongo.actif := did.actif;
    didMongo.ordrealpha := did.ordrealpha;
    didMongo.lcid := did.lcid;
    didMongo.lang := GetLangRec (did.lcid).cultureCode; //Dictionnaires.IdToLibelleReduit (idDic[diDiclangue],did.lcid);
    didMongo.DateExport := now; //did.DateExport;
    didMongo.LastModified := didmongo.DateExport;
    didmongo.idculture := did.idculture;
//    for I := 0 to did.CountElement-1 do
    for ldic in did do
    if ldic.Visible then
       begin
//        dic := did.ObjectItems[i] as TCustCtnHecDic50;
        dDic.IdDictionnaire := ldic.IdDictionnaire;
        dDic.IdElement := ldic.IdElement;
        dDic.LCID := lDic.LCId;
        dDic.Load;
        dicMongo := tBeta_itemDictio.Create;
        dicMongo.lib := ldic.Libelle.SubString (0,1).ToUpper + (ldic.Libelle).toLower.Remove (0,1);
        dicMongo.libreduit := ldic.LibelleReduit;
        dicMongo.idelement := ldic.IdElement;
        dicMongo.unite := ldic.IdUnite;
        dicMongo.iddictio := ldic.IdDictionnaire;
        dicMongo.ordre := ldic.IdOrdre;
        dicMongo.idsousdictio := ldic.IdSousDictionnaire;
        dicmongo.usage := ldic.Usage;
        dicMongo.societe := ldic.IdSociete;
        dicmongo.lcid := ldic.lcid;
        dicmongo.idculture := ldic.idculture;
        dicmongo.visible := ldic.visible;
        if dDic.LoadResult then
           dicMongo.description := ddic.Memo.AsString
         else
           dicMongo.description := '';
        didMongo.add (dicMongo);
      end;
    didMongo.Pack;

    removeData (tBeta_itemDictio.tableName,didMongo.whereFieldsData);

    try
      for odic in didMongo do
      begin
        obj := odic.UpdateAndWhereFieldsData;
        storeData (tBeta_itemDictio.tablename,obj.o['Storedata'],obj.o['Primarykey']);
      end;
    finally
    end;

    obj := didMongo.UpdateAndWhereFieldsData;
    storeData (tListBeta_dictio.tableName,obj.o['Storedata'],obj.o['Primarykey']);

  finally
    didmongo.Free;
    dDic.Free;
  end;
end;


initialization
  MADDic := nil;
end.
