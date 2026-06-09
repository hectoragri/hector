{ 12/04/2016 22:52:54 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/03/2016 23:02:41 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 27/05/2014 23:08:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/01/2014 23:16:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/08/2013 18:35:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/08/2013 23:06:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/06/2013 17:28:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.41)  }
{ 25/06/2013 00:05:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/06/2013 22:59:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/06/2013 23:26:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 19:24:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/05/2013 23:16:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:38:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/03/2013 23:29:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/07/2012 23:30:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 23:51:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/05/2012 23:45:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 20:38:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/01/2012 23:39:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/01/2012 16:20:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:22:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:03:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/02/2011 23:12:03 (GMT+1:00) > [escriou2 on B39GK4J_HE] checked in \\(Checked out to 192.168.1.118)  }
{ 11/02/2011 23:54:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 07/02/2011 23:51:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 02/01/2011 00:50:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
unit UMADExp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, FIBDataSet,pFIBDataset,shellapi,
  CtnHecAdr50Lib, CtnHecPar50lib,
  CtnHecIar50Lib, HeCtn, CtnHecExp50Lib, CtnHecBib50Lib, CtnHecSigShapesLib,
  GISReadWrite;

type
  TMADExp = class(TDataModule)
    BEXP: TpFIBDataSet;
    SBEXP: TDataSource;
    ExpBaseEXP: TCtnHECEXP50;
    SetEXPBaseEXP: TCtnDataSet;
    SEXPBaseEXP: TDataSource;
    LParBaseEXP: TCtnObjectList;
    IARBaseExp: TCtnHECIAR50;
    PARBaseEXP: TCtnHECPAR50;
    setPARBaseEXP: TCtnDataSet;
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
    SParBase: TDataSource;
    ADRBaseEXP: TCtnHECADR50;
    SetADRBASEEXP: TCtnDataSet;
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
    SADRBaseEXP: TDataSource;
    ADRIBaseEXP: TCtnHECADR50;
    SetADRIBaseEXP: TCtnDataSet;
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
    SADRIBaseEXP: TDataSource;
    PARLoc: TCtnHECPAR50;
    EXPLoc: TCtnHECEXP50;
    setPARBaseEXPProfondeurSol: TIntegerField;
    setPARBaseEXPProfondeurArable: TIntegerField;
    setPARBaseEXPLatitude: TFloatField;
    setPARBaseEXPLongitude: TFloatField;
    MBIB: TMasterCtnHECBib50;
    LBIB: TCtnObjectList;
    DBIB: TCtnHECBIB50;
    setDBIB: TCtnDataSet;
    SDBIB: TDataSource;
    setPARBaseEXPCodeInsee: TStringField;
    setPARBaseEXPAltitude: TFloatField;
    setPARBaseEXPZoom: TIntegerField;
    setPARBaseEXPReserveUtile: TIntegerField;
    setPARBaseEXPIdStationPluvio: TIntegerField;
    setPARBaseEXPIdStationEtp: TIntegerField;
    BPAR: TpFIBDataSet;
    SBPAR: TDataSource;
    PARBasePAR: TCtnHECPAR50;
    setPARBasePAR: TCtnDataSet;
    StringField1: TStringField;
    StringField2: TStringField;
    WordField1: TWordField;
    IntegerField1: TIntegerField;
    DateField1: TDateField;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField2: TIntegerField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    FloatField1: TFloatField;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    StringField8: TStringField;
    FloatField4: TFloatField;
    IntegerField7: TIntegerField;
    IntegerField8: TIntegerField;
    IntegerField9: TIntegerField;
    IntegerField10: TIntegerField;
    setPARBaseEXPIdAuteur: TIntegerField;
    setPARBaseEXPIdObjLocInfo: TIntegerField;
    setPARBasePARIdAuteur: TIntegerField;
    setPARBasePARIdObjLocInfo: TIntegerField;
    SetADRBASEEXPEMail: TStringField;
    SetADRBASEEXPClassement: TStringField;
    SetADRBASEEXPCategories: TMemoField;
    SetADRBASEEXPCodeInsee: TIntegerField;
    SetADRIBaseEXPEMail: TStringField;
    SetADRIBaseEXPClassement: TStringField;
    SetADRIBaseEXPCategories: TMemoField;
    SetADRIBaseEXPCodeInsee: TIntegerField;
    DEXP_usage: TCtnHECEXP_usage;
    MExp_usage: TMasterCtnHECEXP_usage;
    LExp_Usage: TCtnObjectList;
    setExp_usage: TCtnDataSet;
    DSExp_usage: TDataSource;
    SetADRBASEEXPPortable: TStringField;
    SetADRIBaseEXPPortable: TStringField;
    setPARBasePARIdOrdre: TIntegerField;
    setPARBasePARIdTypeAcces: TIntegerField;
    setPARBasePARIdTypedeSol: TIntegerField;
    setPARBaseEXPIdOrdre: TIntegerField;
    setPARBaseEXPIdTypeAcces: TIntegerField;
    setPARBaseEXPIdTypedeSol: TIntegerField;
    GISReadWrite: TSVOGISReadWrite;
    GISSaveDialog: TSaveDialog;
    procedure BEXPAfterScroll(DataSet: TDataSet);
    procedure BEXPBeforeOpen(DataSet: TDataSet);
    procedure ExpBaseEXPAfterLoad(Sender: TObject);
    procedure PARBasePARAfterLoad(Sender: TObject);
    procedure BPARAfterScroll(DataSet: TDataSet);
    procedure BPARBeforeOpen(DataSet: TDataSet);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    SynchronizeEXP : boolean;
    ConnectedBase : string;
		procedure Prepare;
		procedure PrepareQueryEXP (QueryChanged, QueryActive:boolean; aLocalChercheText : string; Et_Ou:Integer;recherchelibre:string);
		procedure PrepareQueryPAR (QueryChanged, QueryActive:boolean; aLocalChercheText : string;SQLWhereClause : TStringList; Et_Ou:Integer;recherchelibre:string);
//    procedure PrepareQueryPAR (QueryChanged, QueryActive : boolean; aLocalChercheText : string; SQLWhereClause : TStringList;RechercheLibre : string);
    procedure StoreParcelle;
    function GetModifiedParcelle : boolean;
		procedure ConnectBaseExp;
    procedure ConnectBasePar;
    procedure DisConnectBasePar;
    function ParcelleEnCours : TCustCtnHecPar50;
    procedure SupprimeParcelleBasePArcelle(aPAr : TCustCtnHECPAR50);
    procedure ExportListeParcellesSHP (aDataset : TDataset);
    function LibelleExploitation : string; //dmQuestor
  end;

var
  MADExp: TMADExp;

implementation

{$R *.DFM}

uses
  UMessages,IdDictios,Dictios,
  CtnDBTools,UMad,
	ctnConsts,UMADLogin,
  CtnCommunesLib,
  GISShape,Datafields,DynamicArrayUnit,DrawMarkUnit,
  controltools,inifiles,Constantes;

//Pour tester les requêtes de déboguage
(*
procedure EditeInfo(texte:String);
Var  StartInfo   : TStartupInfo;
     ProcessInfo : TProcessInformation;
     Fin         : Boolean;
     stl:TStringList;
begin
   exit;
   writeToLogFile(texte);
   exit;
  { Mise à zéro de la structure StartInfo }
  FillChar(StartInfo,SizeOf(StartInfo),#0);
  { Seule la taille est renseignée, toutes les autres options }
  { laissées à zéro prendront les valeurs par défaut }
  StartInfo.cb     := SizeOf(StartInfo);
   stl:=TStringList.create;
   stl.text:=Texte;
   stl.saveToFile('c:\temp\essai.txt');
  { Lancement de la ligne de commande }
  if CreateProcess(Nil,'"Notepad.exe" "c:\temp\essai.txt"'
      , Nil, Nil, False, 0, Nil, Nil, StartInfo, ProcessInfo) then
  Begin
    { L'application est bien lancée, on va en attendre la fin }
    { ProcessInfo.hProcess contient le handle du process principal de l'application }
    Fin:=False;
    Repeat
      { On attend la fin de l'application }
      Case WaitForSingleObject(ProcessInfo.hProcess, 200)Of
        WAIT_OBJECT_0 :Fin:=True; { L'application est terminée, on sort }
        WAIT_TIMEOUT  :;          { elle n'est pas terminée, on continue d'attendre }
      End;
      { Mise à jour de la fenêtre pour que l'application ne paraisse pas bloquée. }
      Application.ProcessMessages;
    Until Fin;
    { C'est fini }
    //ShowMessage('Terminé');
  End
  Else RaiseLastOSError;
End;
*)


procedure TMADEXP.Prepare;
var
  FQueryActive:Boolean;
  FrequeteActive:boolean;
  FQueryChanged:boolean;
  FrechercheLibre:string;
  FTypeQuery:integer;

procedure litini;
var
  IniSettings:TIniFile;
begin
  IniSettings := TIniFile.Create(IniFileName);
  //Ajt JRO 28.10.2011
  with IniSettings do
  TRY
    FQueryActive := ReadBool('QUERYEXP','QueryActive',FQueryActive);  //Requête de synchronisation active ou pas
    FrequeteActive:= ReadBool('QUERYEXP','RequeteActive',FrequeteActive); //JRO 28.10.2011 Recherche texte at pein texte active
    FQueryChanged := ReadBool('QUERYEXP','Changed',FQueryChanged);//La requête a changé
    FrechercheLibre := ReadString('QUERYEXP','edtRechercheLibre',FrechercheLibre);//JRO 28.10.2011 Contenu texte libre
    FTypeQuery:= ReadInteger('QUERYEXP','rgTypeQuery',FTypeQuery);
  except
  end;
  IniSettings.Free;
  inherited;
end;


begin
  if Assigned (CBSplash) then
     CBSplash ('Préparation de la base exploitation...');

  CreateQuery (self,BEXP,stAliasHector_Base,nil);
  BEXP.Unidirectional := false;
  BEXP.Transaction.Active := true;

  CreateQuery (self,BPAR,stAliasHector_Base,nil);
	BPAR.Unidirectional := false;
	BPAR.Transaction.Active := true;
end;


procedure TMADExp.PrepareQueryPAR (QueryChanged, QueryActive: boolean ; aLocalChercheText : string;SQLWhereClause : TStringList; Et_Ou:Integer;Recherchelibre:string);
var
	S,Rlib,Aux : string;
	i : integer;
  OldActive : boolean;
	OldCursor : TCursor;

begin
	if (not QueryChanged)  and (BPAR.Active) then Exit;

	with BPAR,MADLogin do
	 begin
		 S := '';
		 Rlib := '';
		 if QueryActive and (Recherchelibre='') then QueryActive := False;
		 OldActive := Active;
		 Active := false;
		 SelectSQL.Clear;
		 SelectSQL.Add('SELECT DISTINCT *');

		 if not QueryActive then
			 Selectsql.add(' FROM hecpar50 par ')
		 else
			begin
				case ET_OU of
					0:  rlib:= ' FROM TS$Select_and(''HECPAR50'', '''+rechercheLibre+''', 0) TS '+
							'left join hecpar50 par on par.fts_id=ts.obj_id ';

					1:  rlib:= ' FROM TS$Select_or(''HECPAR50'', '''+rechercheLibre+''', 0) TS '+
							'left join hecpar50 par on par.fts_id=ts.obj_id ';
			end;
		 Selectsql.add(rlib);
	 end;

	 SelectSQL.Add(aLocalChercheText);

	 S := MAD.PrepareSQLFilterByAuthor('par');
	 if S<>'' then SelectSQL.Add ('WHERE ' + S);

	 if SQLWhereClause.Text<>'' then
	 	 SelectSQL.Add(' and ' + SQLWhereClause.Text);

	 SelectSQL.Add (' ORDER BY  par.annee desc, Upper(par.commune), Upper(par.nom)');

	 try
		 oldCursor := Screen.Cursor;
		 screen.Cursor:=crHourGlass;
			 try
				 BPAR.Prepare;
				 Active := OldActive;
				 Filtered := false;
			 finally
				 screen.Cursor:=oldCursor;
			 end;
	 except
		 showMessage('Erreur : Redémarrer l''application.'+#$D#$A+'Si le problème persiste contacter le service informatique.');
	 end;
  end;
end;


procedure TMADExp.StoreParcelle;
begin
  if ConnectedBase ='EXP' then
     EXPbaseEXP.Store
   else
  if ConnectedBase ='PAR' then
     PARbasePAR.Store
end;


procedure TMADExp.PrepareQueryEXP (QueryChanged, QueryActive: boolean ; aLocalChercheText : string; Et_Ou:Integer;Recherchelibre:string);
var
	S,Rlib,Aux : string;
	i : integer;
  OldActive : boolean;
	OldCursor : TCursor;

begin
	if (not QueryChanged)  and (BEXP.Active) then Exit;

	with BEXP,MADLogin do
	 begin
		 S := '';
		 Rlib := '';
		 if QueryActive and (Recherchelibre='') then QueryActive := False;
		 OldActive := Active;
		 Active := false;
		 SelectSQL.Clear;
		 SelectSQL.Add('SELECT DISTINCT *');

		 if not QueryActive then
			 Selectsql.add(' FROM hecexp50 exp ')
		 else
			begin
				case ET_OU of
					0:  rlib:= ' FROM TS$Select_and(''HECEXP50'', '''+rechercheLibre+''', 0) TS '+
							'left join hecexp50 exp on exp.fts_id=ts.obj_id ';

					1:  rlib:= ' FROM TS$Select_or(''HECEXP50'', '''+rechercheLibre+''', 0) TS '+
							'left join hecexp50 exp on exp.fts_id=ts.obj_id ';
			end;
		 Selectsql.add(rlib);
	 end;

	 SelectSQL.Add(aLocalChercheText);

	 S := MAD.PrepareSQLFilterByAuthor('exp');
	 if S<>'' then SelectSQL.Add ('WHERE ' + S);

	 SelectSQL.Add (' ORDER BY  Upper(exp.Experimentateur) ');

	 try
		 oldCursor := Screen.Cursor;
		 screen.Cursor:=crHourGlass;
			 try
				 BEXP.Prepare;
				 Active := OldActive;
				 Filtered := false;
			 finally
				 screen.Cursor:=oldCursor;
			 end;
	 except
		 showMessage('Erreur : Redémarrer l''application.'+#$D#$A+'Si le problème persiste contacter le service informatique.');
	 end;
  end;
end;




procedure TMADExp.BEXPAfterScroll(DataSet: TDataSet);
begin
  if ConnectedBase ='EXP' then
     EXPBaseEXP.ActiveScrollingLOAD(Dataset);
end;

procedure TMADExp.BEXPBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base d''expérimentateurs...');
end;

procedure TMADExp.BPARAfterScroll(DataSet: TDataSet);
begin
  PARBasePAR.ActiveScrollingLOAD(Dataset);
end;

procedure TMADExp.BPARBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base des parcelles...');
end;

procedure TMADExp.ConnectBaseExp;
begin
  if ConnectedBase = 'EXP' then exit;
  ConnectedBase := 'EXP';
  SParBase.Dataset := setPARBaseEXP;

  ExpBaseEXP.CtnMasterSource := nil;
  ExpBaseExp.CtnMasterFields := 'identobj';

  IARBaseExp.CtnMasterSource := ExpBaseEXP;
//  IARBaseExp.CtnMasterFields := 'identobj';
//  IARBaseExp.LinkFieldbyName := True;
  EXPBaseEXP.ScrollingLoad (BEXP,true);
end;

procedure TMADExp.ConnectBasePar;
begin
  if ConnectedBase = 'PAR' then exit;
  ConnectedBase := 'PAR';
  SParBase.Dataset := setPARBasePar;

  ExpBaseEXP.CtnMasterSource := PARBasePAR;
  ExpBaseExp.CtnMasterFields := 'IdentObjEx:IdentObj;';
  ExpBaseEXP.LinkFieldbyName := true;
  IARBaseExp.CtnMasterSource := nil;
  IARBaseExp.CtnMasterFields := '';
  PARBasePAR.ScrollingLOAD(BPAR,true);
end;

procedure TMADExp.DisConnectBasePar;
begin
  if ConnectedBase <> 'PAR' then exit;
  ConnectedBase := 'EXP';

  if ExpBaseEXP.CtnMasterSource = PARBasePAR then
     begin
       SParBase.Dataset := setPARBaseExp;
       ExpBaseEXP.CtnMasterSource := nil;
       ExpBaseExp.CtnMasterFields := '';
       ExpBaseEXP.LinkFieldbyName := false;
       IARBaseExp.CtnMasterSource := ExpBaseEXP;
       IARBaseExp.CtnMasterFields := '';
     end;
end;

procedure TMADExp.SupprimePArcelleBasePArcelle(aPAr: TCustCtnHECPAR50);
begin
  ExpBaseEXP.CtnMasterSource := nil;
  try
    PARBasePAR.Suppress;
  finally
    ExpBaseEXP.CtnMasterSource := PARBasePAR;
  end;
end;


function TMADExp.ParcelleEnCours : TCustCtnHecPar50;
begin
  if ConnectedBase = 'PAR' then
     Result := PARBasePAR
   else
  if ConnectedBase = 'EXP' then
     Result := PARBaseExp
   else
  if ConnectedBase = 'PAREXP' then
     Result := PARLOC
   else
     Result := nil;
end;

procedure TMADExp.ExpBaseEXPAfterLoad(Sender: TObject);
begin
  EXPLOC.CopyContentFrom(ExpBAseExp);
  EXPLoc.Load;
  SendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeEXP,Longint(ExpBaseEXP.Experimentateur));
end;

procedure TMADExp.ExportListeParcellesSHP(aDataset: TDataset);
var
  AShapeList : TSVOShapeList;
  commune : TCtnCommunes;
  sh : TSVOPointShape;
  fl : TSVODataField;
  p : TDoublePoint;
  oldActive : boolean;
  oldRecno : integer;

begin
  inherited;
  oldActive := aDataset.Active;

  Commune := TCtnCommunes.CreateWithDataset(self);
  AShapeList := TSVOShapeList.Create;
  try
    with AShapeList do
    begin
       Source := 'Nouvelle couche';
       ShapeType := stPoint; // stLabel
       CalculateMetrics := false;
       with GraphicStyles do
       begin
         Mark := ptCircle;
         MarkSize := 12;
         MarkFill := true;
         Pen.Color := clGreen;
         Brush.Color := Pen.Color;
         ShowLabels := true;
       end;
    end;

    with AShapeList.DataFields do
    begin
      fl := AddField;
      fl.FieldName := 'codepar';
      fl.Caption := 'codepar';
      fl.FieldType := ctString;
      fl.Size := 8;

      fl := AddField;
      fl.FieldName := 'commune';
      fl.Caption := 'commune';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'nom';
      fl.Caption := 'nom';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'descript';
      fl.Caption := 'descript';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'annee';
      fl.Caption := 'annee';
      fl.FieldType := ctString;
      fl.Size := 4;

      fl := AddField;
      fl.FieldName := 'typesol';
      fl.Caption := 'typesol';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'ru';
      fl.Caption := 'ru';
      fl.FieldType := ctInteger;

      fl := AddField;
      fl.FieldName := 'topologie';
      fl.Caption := 'topologie';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'sta_pluvio';
      fl.Caption := 'sta_pluvio';
      fl.FieldType := ctString;
      fl.Size := 60;
      fl := AddField;
      fl.FieldName := 'sta_etp';
      fl.Caption := 'sta_etp';
      fl.FieldType := ctString;
      fl.Size := 60;
    end;


    oldRecno := aDataset.Recno;
    aDataset.DisableControls;
    with aDataset do
    while not Eof do
    begin
      if FieldByName('codeinsee') <> nil then
         if FieldByName('codeinsee').AsInteger <> 0 then
            begin
              Commune.CodeInsee := FieldByName('codeinsee').AsInteger;
              Commune.Load;
            end;

      if (commune.Codeinsee = 0) and (FieldByName('commune') <> nil) then
         begin
           Commune.Nom := FieldByName('commune').AsString;
           Commune.Locate ('nom');
         end;

      sh := AShapeList.NewShape as TSVOPointShape;
      if FieldByName('latitude').AsFloat <> 0  then
         p.y := FieldByName('latitude').AsFloat
       else
         p.y := commune.Latitude;
      if FieldByName('longitude').AsFloat <> 0  then
         p.x := FieldByName('longitude').AsFloat
       else
         p.x := Commune.Longitude;

      sh.DataPoint := p;

      if FieldByName('commune') <> nil then
         sh.FieldByName('commune').AsString := FieldByName('lieuessai').AsString;
      if FieldByName('identobjpar') <> nil then
         sh.FieldByName('codepar').AsString := FieldByName('identobjpar').AsString;
      if FieldByName('nom') <> nil then
         sh.FieldByName('nom').AsString := FieldByName('nom').AsString;
      if FieldByName('description') <> nil then
         sh.FieldByName('descript').AsString := FieldByName('description').AsString;
      if FieldByName('idtypesol') <> nil then
         sh.FieldByName('typesol').Asstring := Dictionnaires.IdToLibelle (parBasePar,'idTypeSol', FieldByName('idtypesol').AsInteger,'');
      if FieldByName('IdStationPluvio') <> nil then
         sh.FieldByName('sta_pluvio').Asstring := Dictionnaires.IdToLibelle (parBasePar,'IdStationPluvio', FieldByName('IdStationPluvio').AsInteger,'');
      if FieldByName('IdStationETP') <> nil then
         sh.FieldByName('sta_etp').Asstring := Dictionnaires.IdToLibelle (parBasePar,'IdStationETP', FieldByName('IdStationETP').AsInteger,'');
      if FieldByName('idtopologie') <> nil then
         sh.FieldByName('topologie').Asstring := Dictionnaires.IdToLibelle (parBasePar,'idTopologie', FieldByName('idtopologie').AsInteger,'');
      if FieldByName('ReserveUtile') <> nil then
         sh.FieldByName('ru').AsInteger := FieldByName('reserveutile').AsInteger;

      sh.Labels.caption := sh.FieldByName('nom').AsString+'-'+sh.FieldByName('commune').AsString;
      sh.Labels.Show := true;
      sh.labels.Font.Size := 12;

      Commune.codeinsee := 0;
      Next;
    end;


  IF GISSaveDialog.Execute THEN
     BEGIN
       GISReadWrite.FileType := sftArcView;
       GISReadWrite.ShapeList := AShapeList;
       GISReadWrite.ImportFileName := AShapeList.Source;
       GISReadWrite.ExportFileName := GISSaveDialog.FileName;
       Screen.Cursor := crHourGlass;
       TRY
         GISReadWrite.WriteFile;
       FINALLY
         Screen.Cursor := crDefault;
       END;
     END;

  finally
    Commune.Free;
    aDataset.Recno := oldRecno;
    aDataset.EnableControls;
    if not oldActive then
       aDataset.Close;
    AShapeList.Free;
  end;
end;

procedure TMADExp.PARBasePARAfterLoad(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodePAR,Longint(PARBasePAR.Nom));
end;

function TMADExp.GetModifiedParcelle: boolean;
begin
  if ConnectedBase ='EXP' then
     Result := ExpBaseExp.oneModified
   else
  if ConnectedBase ='PAR' then
     Result := PARBasePar.oneModified;
end;

function TMADExp.LibelleExploitation: string;
var
  st : string;

begin
  Result := '';
  St:='';
  if Trim(ADRBaseEXP.Denomination)='' Then
     st:=''
   else
     St := Trim(ADRBaseEXP.Denomination)+' ';
   St := St + ADRBAseEXP.Nom+' '+ADRBAseEXP.Prenom+' '+ADRBaseEXP.Commune;
  Result := Trim(St);
end;

end.
