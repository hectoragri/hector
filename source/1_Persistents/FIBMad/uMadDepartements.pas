{ 01/05/2016 21:56:38 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 30/04/2016 21:37:01 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 20:58:24 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 02:42:30 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 23:59:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 00:07:39 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 05/04/2016 20:39:55 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/12/2015 21:21:59 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.63.62)  }
{ 18/12/2015 00:39:10 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 15/12/2015 00:58:14 (GMT+1:00) > [escriou3] checked in   }
{ 10/12/2015 23:32:16 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 27/08/2015 22:39:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.18)  }
{ 26/08/2015 23:53:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.18)  }
{ 25/08/2015 19:13:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.144)  }
{ 14/07/2015 23:16:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 23:22:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 00:19:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 08/07/2015 22:55:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 08/05/2015 13:40:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 29/04/2015 23:45:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.42)  }
{ 04/06/2014 16:03:34 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 30/05/2014 00:18:31 (GMT+2:00) > [escriou2] checked in   }
unit uMadDepartements;

interface

uses
  System.SysUtils, System.Classes,
  HeCtn,HeCtnSession,JvCombobox,
  Data.DB, FIBDataSet, pFIBDataSet,
  CtnDept_betteraveLib, Informations, FIBDatabase, pFIBDatabase, JvCsvData;

type
  TMadDepartements = class(TDataModule)
    BDepartements: TpFIBDataSet;
    SBDepartements: TDataSource;
    setDept: TCtnDataSet;
    dsDept: TDataSource;
    setDept_ref: TCtnDataSet;
    dsDept_ref: TDataSource;
    lDept_ref: TCtnObjectList;
    dept: TCtnDept_betterave;
    Dept_infos: TCtnDept_betterave_detail;
    BExportDep: TpFIBDataSet;
    BDepartementstypezone: TStringField;
    BDepartementscodezone: TStringField;
    BDepartementsDEPARTEMENT: TFIBStringField;
    BDepartementsIDRECORD: TFIBIntegerField;
    BDepartementsNOM: TFIBStringField;
    BDepartementsBETTERAVE: TFIBStringField;
    BDepartementsUUIDRECORD: TFIBStringField;
    BDepartementsTIMESTAMPRECORD: TFIBDateTimeField;
    BDepartementsFTS_ID: TFIBIntegerField;
    BDepartementsCHEFLIEU: TFIBStringField;
    BDepartementsCODEINSEE: TFIBIntegerField;
    BDepartementsLATITUDE: TFIBFloatField;
    BDepartementsLONGITUDE: TFIBFloatField;
    BDepartementsALTITUDE: TFIBFloatField;
    BDepartementsIDTYPEZONE: TFIBIntegerField;
    BDepartementsIDCODEZONE: TFIBIntegerField;
    BDepartementsIDAUTEUR: TFIBIntegerField;
    BDepartementsIDTYPEACCES: TFIBIntegerField;
    ds: TJvCsvDataSet;
    procedure BDepartementsAfterScroll(DataSet: TDataSet);
    procedure deptAfterLoad(Sender: TObject);
    procedure BDepartementsCalcFields(DataSet: TDataSet);
    procedure setDept_refFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure Dept_infosSQLSelectWhere(Sender: TObject; var WhereClause: Ansistring);
  private
    { Déclarations privées }
    fcbChoixOptions: TJvCheckedComboBox;
    fcbChoixAnnees: TJvCheckedComboBox;
    fcbChoixTypesZones: TJvCheckedComboBox;
    fcbChoixZones: TJvCheckedComboBox;
    fcbChoixSource: TJvCheckedComboBox;
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure PrepareQueryDepartements (QueryChanged, QueryActive:boolean ; aLocalChercheText : string; Et_Ou:Integer;recherchelibre:string);
    function ImporterFichier(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession;AFieldSeparator : char; AsService :boolean) : boolean;
    function Importer(const Value: string; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
    function Importer2(const aFileName: string; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
    procedure Exporte (selectSQL : string);
    procedure ExporteDetail;
    function Filtre (cbChoixOptions,cbChoixAnnees,cbChoixTypesZones,cbChoixZones,cbChoixSource :TJvCheckedComboBox; aAliasTableBet : string =''; aAliasTableDet : string='') : string;
  end;

var
  MadDepartements: TMadDepartements;

implementation

{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

uses
  Forms,Clipbrd,Dialogs,
  UdlgChoixDictio,
  Constantes,CtnSysTools,
  uMadLookup,
  Windows,Dictios,CtndbTools,controls,
  IDDictios,StrUtil,UMADLOGIN,ObjetsStatutLib,
  CtnConsts,UMessages,Controltools;

{ TMadDepartements }

procedure TMadDepartements.BDepartementsAfterScroll(DataSet: TDataSet);
begin
  Dept.ActiveScrollingLoad (Dataset);
end;

procedure TMadDepartements.BDepartementsCalcFields(DataSet: TDataSet);
var
  id : integer;

begin
  with Dataset,Dictionnaires do
  begin
    id := FieldByName ('Idtypezone').AsInteger;
    FieldByName ('Typezone').AsString := IDToLibelle (dept.IdDictioFromAttributeName('idtypezone'),id,stAliasHector_base);

    id := IDToIdSousDictio (idDic[diDicSiteTypezone],ID,'');
//    dept.IdDictioFromAttributeName('idtypezone');

    FieldByName ('codezone').AsString := IDToLibelle (id,FieldByName ('Idcodezone').AsInteger,stAliasHector_base);
  end;
end;

procedure TMadDepartements.deptAfterLoad(Sender: TObject);
begin
  SendMessage (Application.MainForm.handle,WM_TODETFORM,wpRefresDetail,0);
end;

procedure TMadDepartements.Dept_infosSQLSelectWhere(Sender: TObject; var WhereClause: Ansistring);
var
  s : AnsiString;

begin
  s := '';
  s := Filtre(fcbChoixOptions,fcbChoixAnnees,fcbChoixTypesZones,fcbChoixZones,fcbChoixSource,'');
  if s <> '' then
     WhereClause := ' where '+s;
end;

procedure TMadDepartements.Exporte(selectSQL: string);
var
  i : Integer;
  sb : TStringBuilder;
  o : TCustCtnDept_betterave_detail;

begin
   try
     ActiveProgressBarDlg('Chargement de la requête...');
     BExportDep.Close;
     BExportDep.SelectSQL.Clear;
     BExportDep.SelectSQL.text:='select bet.nom, det.* from dept_bett_detail det left join dept_betterave bet on bet.departement=det.departement '+selectSQL;
     BExportDep.Open;
     sb := TStringBuilder.Create;
     o := TCustCtnDept_betterave_detail.Create(Self);
     try
       sb.AppendLine (o.AttributesAsString2);
       while not BExportDep.eof do
       begin
         o.TransferFromDataset(bexportDep);
         sb.AppendLine (o.AsString2);
         BExportDep.Next;
         ProgressBarDlg (100*(BExportDep.RecNo/BExportDep.RecordCount),'Export des données...');
       end;
       Clipboard.AsText := sb.ToString;
     finally
       o.Free;
       sb.Free;
       DesactiveProgressBarDlg;
     end;
   except

   end;
   BExportDep.Close;
end;

procedure TMadDepartements.ExporteDetail;
var
  i : Integer;
  sb : TStringBuilder;
  o : TCustCtnDept_betterave_detail;
  oldRecno : integer;

begin
   try
     ActiveProgressBarDlg('Chargement de la requête...');
     sb := TStringBuilder.Create;
     try
       oldRecno := setDept_ref.recNo;
       setDept_ref.DisableControls;
       if Dept_infos.CountDetail>0 then
          begin
            o := Dept_infos.ObjectDetails[0] as TCustCtnDept_betterave_detail;
            sb.AppendLine (o.AttributesAsString2);
          end;
       for i := 0 to Dept_infos.CountDetail -1 do
       begin
         o := Dept_infos.ObjectDetails[i] as TCustCtnDept_betterave_detail;
         sb.AppendLine (o.AsString2);
         ProgressBarDlg (100*(i/Dept_infos.CountDetail),'Export des données...');
       end;
       Clipboard.AsText := sb.ToString;
     finally
       setDept_ref.recno := oldRecno;
       setDept_ref.EnableControls;
       sb.Free;
       DesactiveProgressBarDlg;
     end;
   except
   end;
end;

function TMadDepartements.ImporterFichier(const AFileName: string; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
var
  l : TStringList;

begin
  Result := Importer2(aFileName,UserRegistry,CtnSession,AFieldSeparator,AsService);

(*
  l := TStringList.Create;
  try
    l.LoadFromFile (aFileName);
    Result := Importer(l.Text,UserRegistry,CtnSession,AFieldSeparator,AsService);

  finally
    l.Free;
  end;
*)
end;

function TMadDepartements.Importer(const Value: string; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
var
  ref,lc,l3,l : TStringList;
  i,j,id : Integer;
  s,s1,s2 : string;
  det : TCtnDept_betterave_detail;
  o2 : TCtnDept_betterave;
  oldCursor : TCursor;
//DEPARTEMENT	ANNEE	LIBELLE_OPTION	LIBELLE_UNITE	LIBELLE_SOURCE	VALEUR	DESCRIPTION	AUTEUR	DROIT_UTILISATION	REDRESSEMENT
//Type	Zone	Niveau	Libellé réduit	Année	Type d'information	Valeur	Unité	Source d'information	Donnée validée	Description	Qualité de la donnée	Auteur	Droit d'accès	Redressement	Source

  function IdItem (o : TCustomCtnObject; NomColonne, NomAttribut : string) : longint;
  var
    s11,s12 : string;
    attr : TAttribute;
    idDico : integer;

  begin
      Result := 0;
      s11 := l3.Values[lowerCase(nomColonne)];
      if (s11 = '') or (s11='NULL') then Exit;
      // test si identifiant ou libellé
      Result := -1;

      if Result = -1 then
         begin
           Attr := O.AttributeByName(NomAttribut);
           idDico := Attr.FieldInfo.IDDictionary;
           Result := Dictionnaires.LibelleToID (IdDico,s11,'');
           if Attr <> nil then
              begin
                s12 := Attr.FieldInfo.ChildLinkDictionary;
                if s12 <> '' then
                   begin
                     Attr := o.AttributeByName(s12);
                     Attr.FieldInfo.IDDictionary := Dictionnaires.IDToIdSousDictio (idDico,result,'');
                   end;
              end;

           if not Dictionnaires.LibelleExiste (IdDico) then
              begin
                if Confirme('Libellé non présent : "'+s11+ '" L''ajouter au Dictionnaire : '+IntToStr(idDico)+' ? ') then
                   begin
                     // Mise à jour du dictionnaires
                     Result := Dictios.CreateNewItem (O.AttributeByName(NomAttribut).FieldInfo.IDDictionary,0,s11,'');
                   end;
              end;
         end;
  end;

begin
  ref := TStringList.Create;
  lc := TStringList.Create;
  lc.StrictDelimiter := True;
  l := TStringList.Create;
  l.StrictDelimiter := True;
  l3 := TStringList.Create;
  l3.CaseSensitive := false;
  det := TCtnDept_betterave_detail.CreateWithDataset (Self);
  o2 := TCtnDept_betterave.CreateWithDataset (Self);
  oldCursor := Screen.Cursor;
  ActiveProgressBarDlg('Importation des données...');
//  InitMessageTravail;
  try
    Screen.Cursor := crSQLWait;
    ref.Text := value;
    if Pos (';',ref.Text) <> 0 then
       AFieldSeparator := ';'
     else
       AFieldSeparator := #9;

    lc.Delimiter := AFieldSeparator;
    l.Delimiter := AFieldSeparator;

    i := 0;
    for s in ref do
    begin
      inc(i);
      ProgressBarDlg (i*100/ ref.count);
      if s = '' then Continue;

      if i= 1 then
         begin
           lc.DelimitedText := ReplaceStr(s,#9#9,#9'NULL'#9);
           Continue;
         end;

      if lc.Count<=1 then Exit;

      l.DelimitedText :=  ReplaceStr(s,#9#9,#9'NULL'#9);
      if l.Count=0 then Continue;

      for j := 0 to lc.Count -1 do
        l3.Values[lowerCase(lc[j])] := l[j];

      Id := IdItem(o2,'zone','idtypezone');
      if id<>0 then
         begin
           o2.IdTypeZone := id;

           Id := IdItem(o2,'niveau','idcodezone');
           if id=0 then Continue;
           o2.IdcodeZone := id;
           o2.Locate ('idtypezone;idcodezone');
         end
       else
         begin
           o2.Departement := l3.Values['departement'];
           o2.Locate ('departement');
         end;
      if o2.LoadResult then
         begin
           det.ClearContent;
           det.Departement := o2.Departement;
           det.IdCampagne := IdItem(det,'année','idCampagne');

           if isNumericStr(l3.Values['idoption']) then
              det.IdOption := StrToInt(l3.Values['idoption'])
            else
              det.IdOption := IdItem(det,'type d''information','idoption');
           det.IdReference := IdItem(det,'source d''information','idreference');
           det.IdUniteValeur := IdItem(det,'unité','idunitevaleur');
           det.idredressement := 118038026;
           det.IdRedressement := IdItem(det,'redressement','idredressement');

           det.Locate('departement;idcampagne;idoption;idreference;idunitevaleur;idredressement');
           if not det.LoadResult then
              begin
                det.Departement := o2.Departement;
                det.IdCampagne := IdItem(det,'année','idCampagne');
                if isNumericStr(l3.Values['idoption']) then
                   det.IdOption := StrToInt(l3.Values['idoption'])
                 else
                   det.IdOption := IdItem(det,'type d''information','idoption');
                det.IdReference := IdItem(det,'source d''information','idreference');
                det.IdUniteValeur := IdItem(det,'unité','idunitevaleur');
                det.idredressement := 118038026;
                det.IdRedressement := IdItem(det,'redressement','idredressement');

                det.IdObj := det.GetNewId;
              end;

           if isNumericStr(l3.Values['valeur']) then
              det.Valeur := StrToFloat(l3.Values['valeur'])
            else
              det.Valeur := -99;

           det.Description := l3.Values['description'];

           det.IdQualite := idItem(det,'Qualité de la donnée','idqualite');
           det.IdAuteur := IdItem(det,'auteur','idAuteur');
           det.IdTypeAcces := IdItem(det,'droit d''accès','idtypeacces');

           det.Valide := Boolean(AnsiSameText (l3.Values['Donnée validée'],'oui'));
           det.IdTypeCalcul := IdItem(det,'source','idtypecalcul');

           det.IdAuteur := MadLogin.IdUtilisateur;
           det.Store;
         end;
    end;


  finally
//    LibereMessageTravail;
    DesactiveProgressBarDlg;
    Screen.Cursor := oldCursor;
    det.Free;
    lc.Free;
    o2.Free;
    l3.Free;
    ref.Free;
  end;
end;

function TMadDepartements.Importer2(const aFileName: string; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
var
  Fs: TFormatSettings;
  l,l2 : TStringList;
  i,j,id : Integer;
  s,s1,s2 : string;
  det : TCtnDept_betterave_detail;
  o2 : TCtnDept_betterave;
  oldCursor : TCursor;
//DEPARTEMENT	ANNEE	LIBELLE_OPTION	LIBELLE_UNITE	LIBELLE_SOURCE	VALEUR	DESCRIPTION	AUTEUR	DROIT_UTILISATION	REDRESSEMENT
//Type	Zone	Niveau	Libellé réduit	Année	Type d'information	Valeur	Unité	Source d'information	Donnée validée	Description	Qualité de la donnée	Auteur	Droit d'accès	Redressement	Source

  function IdItem (o : TCustomCtnObject; NomColonne, NomAttribut : string) : longint;
  var
    s11,s12 : string;
    attr : TAttribute;
    idDico : integer;

  begin
      Result := 0;
      if ds.FindField (NomColonne) = nil then exit;
      s11 := ds.FieldByName(NomColonne).AsString;
      s11 := ReplaceStr (s11,'kg N/ha','kg/ha');
      s11 := ReplaceStr (s11,'kg P2O/ha','kg/ha');
      s11 := ReplaceStr (s11,'kg K2O/ha','kg/ha');
      s11 := ReplaceStr (s11,'Unités de N/ha','Unités/ha');
      s11 := ReplaceStr (s11,'Unités VN (kg de CaO / ha)','kg/ha');
      s11 := ReplaceStr (s11,'g ma/ha','g/ha');
      s11 := ReplaceStr (s11,'Unité/ha','Unités/ha');
      if (s11 = '') or (s11='NULL') then Exit;
      // test si identifiant ou libellé
      Result := -1;

      if Result = -1 then
         begin
           Attr := O.AttributeByName(NomAttribut);
           if Attr <> nil then
              begin
                idDico := Attr.FieldInfo.IDDictionary;
                if idDico <> 0 then
                   begin
                     Result := Dictionnaires.LibelleToID (IdDico,s11,'');

                     if not Dictionnaires.LibelleExiste (IdDico) then
                        begin
                          if Dictionnaires.DictioVirtuel (IdDico,'') then
                             begin
                               ShowMessage ('Libellé non présent : "'+s11+ '" Le dictionnaire '+IntToStr(idDico)+' est virtuel. Impossible d''ajouter le libellé');
                               Dictios.Dictionnaires.ReCharge(O.AttributeByName(NomAttribut).FieldInfo.IDDictionary,'');
                             end
                           else
                          if Confirme('Libellé non présent : "'+s11+ '" L''ajouter au Dictionnaire : '+IntToStr(idDico)+' ? ') then
                             begin
                               // Mise à jour du dictionnaires
                               Result := Dictios.CreateNewItem (O.AttributeByName(NomAttribut).FieldInfo.IDDictionary,0,s11,'');
                               Dictios.Dictionnaires.ReCharge(O.AttributeByName(NomAttribut).FieldInfo.IDDictionary,'');
                             end;
                        end;

                     s12 := Attr.FieldInfo.ChildLinkDictionary;
                     if s12 <> '' then
                        begin
                          Attr := o.AttributeByName(s12);
                          Attr.FieldInfo.IDDictionary := Dictionnaires.IDToIdSousDictio (idDico,result,'');
                        end;

                   end;
              end;
         end;
  end;

begin
  det := TCtnDept_betterave_detail.CreateWithDataset (Self);
  o2 := TCtnDept_betterave.CreateWithDataset (Self);
  oldCursor := Screen.Cursor;
  ActiveProgressBarDlg('Importation des données...');
  try
    Screen.Cursor := crSQLWait;
    l := TStringList.Create;
    l2 := TStringList.Create;
    try
      l.LoadFromFile(aFilename);
      for s in l do
      begin
        if pos('Thématique :',s)=0 then
           l2.Add(s);
      end;
//      l2.Text := ReplaceStr (l2.Text,'kg N/ha','kg/ha');

      l2.SaveToFile(aFileName);
    finally
      l.Free;
      l2.Free;
    end;

    ds.LoadFromFile(aFileName);

    i := 0;
    while not ds.Eof do
    begin
      Id := IdItem(o2,'zone','idtypezone');
      if id<>0 then
         begin
           o2.IdTypeZone := id;

           Id := IdItem(o2,'niveau','idcodezone');
           if id<>0 then
              begin
                o2.IdcodeZone := id;
                o2.Locate ('idtypezone;idcodezone');
              end;
         end;

      if id=0 then
         begin
           o2.Departement := ds.FieldByName('Libellé réduit').AsString;
           o2.Locate ('departement');
         end;

      if not o2.LoadResult then
         begin
           repeat
             s := IntToStr(CreateIdCtnObject(o2));
             s := PadChRightStr(S,'0',8);
             o2.Departement := s;
           until not Madlookup.GetDETExist(s);

           o2.IdTypeZone := IdItem(o2,'zone','idtypezone');
           o2.IdCodeZone := IdItem(o2,'niveau','idcodezone');
           o2.Nom := ds.FieldByName('niveau').AsString;
           o2.IdAuteur := MadLogin.IdUtilisateur;
           o2.IdTypeAcces := 1072693248;
           o2.Store;
         end;

      if o2.LoadResult then
         begin
           det.ClearContent;
           det.Departement := o2.Departement;
           det.IdCampagne := IdItem(det,'année','idCampagne');

           if ds.FindField('idoption') <> nil then
              det.IdOption := ds.FieldByName('idoption').AsInteger
            else
              det.IdOption := IdItem(det,'type d''information','idoption');
           det.IdReference := IdItem(det,'source d''information','idreference');
           det.IdUniteValeur := IdItem(det,'unité','idunitevaleur');
           det.idredressement := 118038026;
           det.IdRedressement := IdItem(det,'redressement','idredressement');

           det.Locate('departement;idcampagne;idoption;idreference;idunitevaleur;idredressement');
           if not det.LoadResult then
              begin
                det.Departement := o2.Departement;
                det.IdCampagne := IdItem(det,'année','idCampagne');
                if ds.FindField('idoption') <> nil then
                   det.IdOption := ds.FieldByName('idoption').asInteger
                 else
                   det.IdOption := IdItem(det,'type d''information','idoption');
                det.IdReference := IdItem(det,'source d''information','idreference');
                det.IdUniteValeur := IdItem(det,'unité','idunitevaleur');
                det.idredressement := 118038026;
                det.IdRedressement := IdItem(det,'redressement','idredressement');

                det.IdObj := det.GetNewId;
              end;

           if ds.FindField('valeur') <> nil then
              begin
                if (ds.FieldByName('valeur').AsString ='NA') or
                   (ds.FieldByName('valeur').AsString ='#VALEUR!') or
                   (ds.FieldByName('valeur').AsString ='') then
                   det.Valeur := -99
                 else
                   begin
                     s := ds.FieldByName('valeur').AsString;
                     fs := FormatSettings;
                     if fs.DecimalSeparator = '.' then
                        s := ReplaceStr (s,',','.') // change les décimales
                      else
                     if fs.DecimalSeparator = ',' then
                        s := ReplaceStr (s,'.',','); // change les décimales

                     if pos ('/',s) <> 0 then
                        begin
                          try
                            det.Valeur := StrToDate (s+'/'+ds.FieldByName('année').AsString)
                          except
                            det.Valeur := -99;
                          end;
                        end
                      else
                        begin
                          try
                            det.Valeur := StrToFloat(s);
                          except
                            det.Valeur := -99;
                          end;
                        end;
                   end;
              end
            else
              det.Valeur := -99;

           det.Description := ds.FieldByName('description').AsString+' '+ds.FieldByName('unité').AsString;
           det.IdTypeZone := det.idTypeZone; //IdItem(det,'zone','idtypezone');
           det.IdCodeZone := det.idCodeZone; // IdItem(det,'niveau','idcodezone');

           det.IdQualite := idItem(det,'Qualité de la donnée','idqualite');
//           det.IdAuteur := IdItem(det,'auteur','idAuteur');
           det.IdTypeAcces := IdItem(det,'droit d''accès','idtypeacces');

           det.Valide := ds.FieldByName('Donnée validée').AsBoolean; // Boolean(AnsiSameText (l3.Values['Donnée validée'],'oui'));
           det.IdTypeCalcul := IdItem(det,'méthode','idtypecalcul');

           det.IdAuteur := MadLogin.IdUtilisateur;
           det.IdTypeAcces := idTypeAccesGroupe;
           det.Store;
         end;

      inc(i);
      ProgressBarDlg (i*100/ ds.RecordCount);
      ds.NEXT;
    end;

  finally
    DesactiveProgressBarDlg;
    Screen.Cursor := oldCursor;
    det.Free;
    o2.Free;
  end;
end;

procedure TMadDepartements.Prepare;
begin
  if Assigned (CBSplash) then
     CBSplash ('Préparation des requêtes...');

  CreateQuery (self,BDepartements,stAliasHector_Base,nil);
  BDepartements.Unidirectional := false;
  BDepartements.Transaction.Active := true;

  CreateQuery (self,BExportDep,stAliasHector_Base,nil);
  BExportDep.Unidirectional := false;
  BExportDep.Transaction.Active := true;
end;

procedure TMadDepartements.PrepareQueryDepartements(QueryChanged,
  QueryActive: boolean; aLocalChercheText: string; Et_Ou: Integer;
  recherchelibre: string);
var
  sql:string;

begin
  if (not QueryChanged)  and (BDepartements.Active) then Exit;

   if aLocalChercheText <> '' then
      begin
        sql := 'select * from dept_betterave dept'+
               aLocalChercheText+
        ' order by upper(nom)'
      end
    else
      sql := 'select * from dept_betterave order by upper(nom)';
   try
     BDepartements.Close;
     BDepartements.SelectSQL.Clear;
     BDepartements.SelectSQL.text:=SQL;
     BDepartements.Open;
   except

   end;

end;

procedure TMadDepartements.setDept_refFilterRecord(DataSet: TDataSet; var Accept: Boolean);
var
	OldCursor : TCursor;
  s,s2 : string;
  i : Integer;

begin
(*
  if cbChoixOptions.CheckedCount <> 0 then
     with Dictios.dictionnaires,cbChoixOptions do
     begin
       s2 := '';
       for i := 0 to Items.Count-1 do
       begin
         if Checked [i] then
            begin
              if s2 <> '' then
                 s2 := s2+' or ';
              s2 := s2 + ' det.idoption=' + IntToStr(LibelleToId (idDic[diDicSiteOptionsReferences],items[i],''));
            end;
       end;
     end;
*)

end;

function TMadDepartements.Filtre (cbChoixOptions,cbChoixAnnees,cbChoixTypesZones,cbChoixZones,cbChoixSource :TJvCheckedComboBox; aAliasTableBet : string =''; aAliasTableDet : string='') : string;
var
	OldCursor : TCursor;
  s,s2 : string;
  i : Integer;

begin
  s := '';
  if cbChoixOptions = nil then exit;

  fcbChoixOptions:=cbChoixOptions;
  fcbChoixAnnees := cbChoixAnnees;
  fcbChoixTypesZones := cbChoixTypesZones;
  fcbChoixZones := cbChoixZones;
  fcbChoixSource := cbChoixSource;
  if aAliasTableBet <> '' then
     aAliasTableBet := aAliasTableBet+'.';
  if aAliasTableDet <> '' then
     aAliasTableDet := aAliasTableDet+'.';

  OldCursor := Screen.Cursor;
	Screen.Cursor := CrHourGlass;
	try
    s2 := '';
    if fcbChoixOptions.CheckedCount <> 0 then
       with Dictios.dictionnaires,cbChoixOptions do
       begin
         for i := 0 to Items.Count-1 do
         begin
           if Checked [i] then
              begin
                if s2 <> '' then
                   s2 := s2+' or ';
                s2 := s2+' '+aAliasTableDet+'idoption='+ IntToStr(LibelleToId (idDic[diDicSiteOptionsReferences],items[i],''));
              end;
         end;
         s := '(' + s2 + ')';
       end;

    s2 := '';
    if fcbChoixAnnees.CheckedCount <> 0 then
       with Dictios.dictionnaires,cbChoixAnnees do
       begin
         for i := 0 to Items.Count-1 do
         begin
           if Checked [i] then
              begin
                if s2 <> '' then
                   s2 := s2+' or ';
                s2 := s2+' '+aAliasTableDet+'idCampagne='+ IntToStr(LibelleToId (idDic[diDicListeAnnee],items[i],''));
              end;
         end;
         if (s <> '') then
            s := s+ ' and ('+s2+')'
          else
            s := '(' + s2 + ')';
       end;


    s2 := '';
    if fcbChoixTypesZones<>nil then
    if fcbChoixTypesZones.CheckedCount <> 0 then
       with Dictios.dictionnaires,cbChoixTypesZones do
       begin
         for i := 0 to Items.Count-1 do
         begin
           if Checked [i] then
              begin
                if (s2 <> '') then
                   s2 := s2+' or ';
                s2 := s2+aAliasTableBet+'idtypezone='+ IntToStr(LibelleToId (idDic[diDicSiteTypezone],items[i],''));
              end;
         end;
         if (s <> '') then
            s := s+ ' and ('+s2+')'
          else
            s := '(' + s2 + ')';
       end;

    s2 := '';
    if fcbChoixZones<>nil then
    if fcbChoixZones.CheckedCount <> 0 then
       with Dictios.dictionnaires,cbChoixZones do
       begin
         for i := 0 to Items.Count-1 do
         begin
           if Checked [i] then
              begin
                if s2 <> '' then
                   s2 := s2+' or ';
                s2 := s2+aAliasTableBet+'idtypezone='+ IntToStr(LibelleToId (items[i],''));
              end;
         end;
         if (s <> '') then
            s := s+ ' and ('+s2+')'
          else
            s := '(' + s2 + ')';
       end;


    s2 := '';
    if fcbChoixSource.CheckedCount <> 0 then
       with Dictios.dictionnaires,cbChoixSource do
       begin
         for i := 0 to Items.Count-1 do
         begin
           if Checked [i] then
              begin
                if s2 <> '' then
                   s2 := s2+' or ';
                s2 := s2+' '+aAliasTableDet+'idreference='+ IntToStr(LibelleToId (idDic[diDicSiteSourceReferences],items[i],''));
              end;
         end;
         if (s <> '') then
            s := s+ ' and ('+s2+')'
          else
            s := '(' + s2 + ')';
       end;
    Result := S;
  finally
    Screen.Cursor := OldCursor;
  end;
end;


end.
