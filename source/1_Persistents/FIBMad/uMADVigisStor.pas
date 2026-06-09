{ 29/02/2016 18:56:44 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 29/02/2016 18:30:37 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 01/09/2015 22:12:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.18)  }
{ 11/07/2014 18:04:27 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 09/06/2014 22:45:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/11/2013 23:56:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/09/2013 21:02:38 (GMT+2:00) > [escriou2] checked in   }
{ 22/09/2013 21:04:07 (GMT+2:00) > [escriou2] checked in   }
{ 22/09/2013 10:07:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 20/09/2013 23:00:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/09/2013 22:59:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/09/2013 23:35:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/09/2013 16:38:46 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.140)  }
{ 17/09/2013 23:13:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit uMADVigisStor;

interface

uses
  System.SysUtils, System.Classes, HeCtn, Data.DB, FIBDataSet, pFIBDataSet,umadlogin,
  IniManager,CtnHecExp50Lib, CtnHecIar50Lib, CtnHecPar50lib, CtnHecAdr50Lib, usplash,dictios,iddictios,
  CtnHecLoc_Class, ctnQuestor_masterLib, FIBQuery, pFIBQuery,DBCtrls,dialogs,umadlookup,
  Datasnap.DBClient, Datasnap.Provider, CtnHecOpe50Lib, Informations, inifiles,
  CtnHecEnn50Lib,CtnHecLoc50Lib, CtnHecDegat_masterLib, CtnMasterHecENN50Lib,
  ctnVigi_ParObsLib, CtnCommunesLib, ZylCustomGPSReceiver, ZylGPSReceiver,
  GISReadWrite;


type
  TMadVigiStor = class(TDataModule)
    CtnENN: TCtnHECENN50;
    CtnListENN: TCtnObjectList;
    MDEGAT: TCtnHECDegat_master;
    PAR_LOC_Degat: TInfoObjCtnHecloc50;
    Exp: TCtnHECEXP50;
    PAR: TCtnHECPAR50;
    MENN: TMasterCtnHECENN50;
    par_loc_enn: TInfoObjCtnHecloc50;
    ParObs_degat: TCtnVigistor_ParObs;
    ParObs_enn: TCtnVigistor_ParObs;
    CtnCommune: TCtnCommunes;
    gps: TZylGPSReceiver;
    BasePar: TpFIBDataSet;
    ParBase: TCtnHECPAR50;
    sBasePar: TDataSource;
    RepInfos: TpFIBDataSet;
    sRepInfo: TDataSource;
    sSynthese: TDataSource;
    dsSynthese: TpFIBDataSet;
    GISReadWrite: TSVOGISReadWrite;
    GISSaveDialog: TSaveDialog;
    dsExportSHP: TpFIBDataSet;
    sExportSHP: TDataSource;
    dsExportENNSHP: TpFIBDataSet;
    procedure DataModuleDestroy(Sender: TObject);
    procedure gpsConnect(Sender: TObject; const Port: TCommPort);
    procedure gpsDetect(Sender: TObject; const Port: TCommPort; const BaudRate: TBaudRate; var Cancel: Boolean);
    procedure gpsDisconnect(Sender: TObject; const Port: TCommPort);
    procedure gpsSatelliteReceive(Sender: TObject; const Satellite: TSatellite);
    procedure gpsIdle(Sender: TObject);
    procedure gpsLatitudeChange(Sender: TObject; const Degree, Minute: Integer;
      const Second: Extended; const Direction: TCardinalPoint);
    procedure gpsLongitudeChange(Sender: TObject; const Degree, Minute: Integer;
      const Second: Extended; const Direction: TCardinalPoint);
    procedure gpsReceive(Sender: TObject; Buffer: AnsiString);
    procedure gpsTimeout(Sender: TObject);
    procedure gpsArrival(Sender: TObject; const WayPoint: TWayPoint;
      const IsCircleEntered, IsPerpendicularPassed: Boolean);

  private
    { Déclarations privées }
     FlisteEnnemisObserves:TStringList;
     pPort: TCommPort;
     pBaudRate: TBaudRate;
     FCancelDetect:Boolean;
     FDerniereEmission:TDateTime;
  private
    function CodeInsee: Integer;

  public
    { Déclarations publiques }
     procedure initialisation; //Liste ennemis+Raccourcis Fenêtre principale+ Fenêtre d'aide
     procedure ChargeExploitantVirtuel; //Liste des ennemis relatifs à une Observation
     procedure ClearEnnemis;
     //----- actions de base -------------
     function  setNouvelleObservationDegat(valeur:integer; CodeInsee,commune : String; lat,lon,alti : double):boolean;
     Function  setNouvelleAdventice(laquelle:AnsiString):AnsiString;//Idem. Renvoie vide si ok
     procedure SynchroniseBoutonsInterface(CaptionBouton:Ansistring);
     //------- actions GPS --------------
     function  TestEtatGPS:AnsiString;//Indique l'état GPS (si oui pas besoin saisir position)
     function  IsCoordonneesGpsOK:Boolean;
//     procedure forcePositionManuelle(Commune:String);//rens.manuel ou à posteriori via lookup
     function  Latitude: Double;
     function  Longitude: Double;
     function  Altitude: Extended;
     function  GpsConnection: Boolean; //Connecte le GPS
     function  IsGpsConnected: integer;
     procedure redemarrage(Port, Baud: Integer);
     //-- Nécessite InterNet ------------------
     procedure CompleteCommuneViaInterNet ();
     property ListeEnnemisObserves : TStringList read FlisteEnnemisObserves;
     //----
     Property  CancelDetect:Boolean read FCanceldetect write FCanceldetect;
     Property  DerniereEmissionGPS:TDateTime read FDerniereEmission write FDerniereEmission;
     function InfoObservation : string;
     procedure ExportListeParcellesSHP;
  end;


Const
  C_DecimalesGPS:byte=3;//vu dans hecPar50
  //IdAdventice:integer = IdDic[diDicAdventices];
  IdExploitationVigiStor='47000001';
  IdUSagEVigiStor=28236620;
  IdRegionFictive='K';  //Region de Exp.
  IdEnnemiParDefaut= 0; //Betterave montées à graines par défaut ou alors chenopode? ou idDicadventice ...
  (*  Rappel  didicUniteMesure
    IdNoteDecr=2701158;
    IdNoteCroi=2701159;
    Attention On note de 0 à 10 0=propre et 10 très sale dans la base et l'utilisateur apelle F1 à F10
    Pas trop de pb sauf si on veut afficher   *)

//const
//  Fichier_ini='.\vigistor.ini';


var

  MadVigiStor: TMadVigiStor;

//@Mes Variables à créer et définir plus clairement
       {Pour mémoire. L'enregistrement est déjà créé au préalable (Hypothèse 1 seul exp fictif)
       IDRECORD = 51412,
       CODEREGION = 'K',
       USINE = '',
       IDADRESSE = 0,
        IDPAIEMENT = 0,
        EXPERIMENTATEUR = 'VIGISTOR',
        IDUSAGE = 0,
        UUIDRECORD = 'a503ab68f6a8594fa0cf37247994c87c',
        TIMESTAMPRECORD = '20-AUG-2013 09:28:23',
        FTS_ID = 1319499,
        IDAUTEUR = 0,
        IDTYPEACCES = 0    }

function NomEnnemi (aNom : string) :string; overload;
function NomEnnemi (aNom : string; var IdTypeEnnemi,IdEnnemi : integer; var valeur : integer) :string; overload;
function CreateNomEnnemi (aLettre,ANom : string;idTypeEnnemi,IdEnnemi,Valeur : integer) : string;


implementation

//{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

uses
  graphics,
  CtnAutoRegLib,Controls,
  CtnConsts,CtnDbTools,Controltools,
  Windows,uMessages,
  forms,  ObjetsStatutLib,
  //dictios,iddictios,
  CtnSysTools,
  Constantes,
  GISShape,Datafields,DynamicArrayUnit,DrawMarkUnit,
  ufrmInterface;

{ TMadVigiStor }

//====En cours 23.08.2013 ==========================================

//enregistre ou montre messages
Procedure doLog(st:String; Panel : integer = 2);
begin
    FrmInterfaceVigistor.dolog(st,panel);
end;

function CreateNomEnnemi (aLettre,ANom : string;idTypeEnnemi,IdEnnemi,Valeur : integer) : string;
var
  sep : string;

begin
  case idTypeEnnemi of
  idtypeEnnemiRavageurs :
      begin
        sep := '>';
      end;
  idTypeEnnemiMaladie :
      begin
        sep := '+';
      end;
  idTypeEnnemiAdventice:
      begin
        sep := '-';
      end;
  idTypeEnnemiAccident:
      begin
        sep := '/';
      end;
  end;
  Result := aLettre+sep+ANom;
  if  Valeur <> 0 then
      Result := Result +'~'+IntToStr(Valeur);

end;

function NomEnnemi (aNom : string) :string;
var
  id1,id2,v :Integer;

begin
  Result := NomEnnemi(aNom,id1,id2,v);
end;



function NomEnnemi (aNom : string; var IdTypeEnnemi,IdEnnemi : integer; var valeur : integer) :string;
var
  st : string;
  i : Integer;

begin
  if (pos('-',aNom)=2)  then
      begin
        i := Pos('~',aNom);
        if i = 0 then
           i := 255
         else
           begin
             st := Copy(aNom,i+1,255);
             valeur := StrToInt(st);
             anom:=copy(anom,1,i-1);//Ajt 27.09.2013
           end;
        Result:=Trim(Copy(aNom,3,i-1));
        IdTypeEnnemi := idDic[diDicAdventices];
        IdEnnemi := Dictionnaires.LibelleToID(IdTypeEnnemi,Result,'');
      end
    else
  if (pos('>',aNom)=2)  then
      begin
        i := Pos('~',aNom);
        if i = 0 then
           i := 255
         else
           begin
             st := Copy(aNom,i+1,255);
             valeur := StrToInt(st);
              anom:=copy(anom,1,i-1);//Ajt 27.09.2013
           end;
        Result:=Trim(Copy(aNom,3,i-1));
        IdTypeEnnemi := idDic[diDicInsectesRavageurs];
        IdEnnemi := Dictionnaires.LibelleToID(IdTypeEnnemi,Result,'');
      end
    else
  if (pos('+',aNom)=2)  then
      begin
        i := Pos('~',aNom);
        if i = 0 then
           i := 255
         else
           begin
             st := Copy(aNom,i+1,255);//10
             valeur := StrToInt(st);
              anom:=copy(anom,1,i-1);//Ajt 27.09.2013
           end;

        Result:=Trim(Copy(aNom,3,i-1));//OIDIUM~10


        IdTypeEnnemi := idDic[diDicMaladiesPathogenes];
        IdEnnemi := Dictionnaires.LibelleToID(IdTypeEnnemi,Result,'');
      end
    else
  if (pos('/',aNom)=2)  then
      begin
        i := Pos('~',aNom);
        if i = 0 then
           i := 255
         else
           begin
             st := Copy(aNom,i+1,255);
             valeur := StrToInt(st);
              anom:=copy(anom,1,i-1);//Ajt 27.09.2013 retire le suffixe
           end;
        Result:=Trim(Copy(aNom,3,i-1)); //retire le préfixe
        IdTypeEnnemi := idDic[diDicAccidentsVegetation];
        IdEnnemi := Dictionnaires.LibelleToID(IdTypeEnnemi,Result,'');
      end
end;

//De retour en station et Après connexion IterNet, on relocalise les parcelles
procedure TMadVigistor.CompleteCommuneViaInterNet ();
begin
  //1-Initialisation
  BasePar.Params[0].AsInteger := MadLogin.IdUtilisateur;
  BasePar.Active := true;
  //2-Vérifie que Internet est branché

  //3-Complète la commune à partir des coordonnées GPS via GetInfoCommune
  try
    while not BasePar.Eof do
    begin

    //On sélectionne les entrées par GPS non rattachées à une commune
     if (basePar.FieldByName('codeinsee').AsInteger = 0)  and
        (BasePar.FieldByName('latitude').AsFloat <>0) and
        (BasePar.FieldByName('longitude').AsFloat <> 0) then
        begin
           GetInfoCommune (BasePar.FieldByName('latitude').AsFloat,BasePar.FieldByName('longitude').AsFloat, CtnCommune);
           ParBase.IdentObjEx := BasePar.FieldByName('identobjex').AsString;
           ParBase.IdentObjPar := BasePar.FieldByName('identobjPar').AsString;
           ParBase.Load;
           ParBase.Commune := CtnCommune.Nom;
           ParBase.Codeinsee := IntToStr(CtnCommune.codeinsee);
           ParBase.Nom := 'Vigistor '+ParBase.Commune+' '+ParBase.CodeInsee;


           if (Round(ParBase.Latitude)*round(ParBase.Longitude)=0) then
           begin
             ParBase.Latitude:=CtnCommune.Latitude;
             ParBase.Longitude:=CtnCommune.Latitude;
           end;

           ParBase.Store;
        end;
     BasePar.Next;
    end;
  finally
    BasePar.Active := false;
  end;
end;



procedure TMadVigiStor.DataModuleDestroy(Sender: TObject);
var
  aport:String;
  baud:Integer;
  ini:TIniFile;

begin
  FListeEnnemisObserves.Clear;
  FListeEnnemisObserves.free;
  //- Enregistre les derniers paramètres de connection-----------
  aport:=gps.CommportToString(gps.Port);
  baud:=gps.BaudRateToInt(gps.BaudRate);
  ini:=TIniFile.Create(IniFileName);
  try
    ini.WriteString('GPS','Port',aport);
    ini.WriteInteger('GPS','BaudRate',baud);
  finally
    ini.Free;
  end;
  GPS.Close;
end;



procedure TMadVigiStor.ChargeExploitantVirtuel;
begin
      //====== 2° Charge l'objet EXP correspondant aux parcvelles
      exp.IdentObj := IdExploitationVigiStor; //charge pas : attention à la base où on est!
      Exp.Load;
      if not exp.LoadResult then
      begin
        dolog('ERREUR FATALE. Le programme va s''arrêter.'+#$D#$A+'Impossible de charger l''exploitant 47000001');
        HALT;
      end;
end;

//Coordonnées déjà entrées ou pas
function TMadVigiStor.IsCoordonneesGpsOK : boolean;
begin
  Result:= (Round(PAR.Latitude)*Round(par.Longitude)<>0);
end;

(* Tente ou vérifie une connexion. Répond vrai si connecté *)
Function TMadVigiStor.IsGpsConnected:integer;
begin
  if GPS.IsConnected=spNone then
     begin
       Result := -1;
       Exit;
     end;
  try
    Result := GPS.GetSatelliteCount;
  except
     Result := -1;
  end;
end;

Function TMadVigiStor.GpsConnection:Boolean;
var
  pPort,p1: TCommPort;
  pBaudRate,br: TBaudRate;
  ini:TIniFile;

  function cherchepartout():boolean;
  begin
      result:=false;
      CancelDetect:=False;//on va chercher absolument partout : compter 5 minutes
//      if GPS.DetectGPS(pPort, pBaudRate) then
      if gps.DetectGPS(spCOM1,br004800, br004800,pPort, pBaudRate) then
         begin //N.B : ZylGPSReceiverDetect ne marche pas si cancelDetect passe à true
           doLog('Detected: ' + GPS.CommPortToString(pPort) + ' BaudRate = ' + IntToStr(GPS.BaudRateToInt(pBaudRate)));
           FrmInterfaceVigiStor.pnBoutonProprete.Color:=clYellow;  //On a détecté, mais pas forcément de satellite
           FrmInterfaceVigiStor.btGPS.Enabled:=false;
           result:=true
         end;
   end;



begin
  //1-Recherche de la connexion à un GPS avec valeurs par défault
  //On va essayer d'abord le fichier ini (dernier lancement)
  Ini:=TIniFile.Create(iniFileName);
  try
    p1 := GPS.StringToCommPort(ini.ReadString('GPS','port','COM1')); //Prend le dernier portCom
    br := GPS.IntToBaudRate(ini.ReadInteger('GPS','baud',4800));
  finally
    ini.Free;
  end;
  CancelDetect:=True;

  GPS.Port := p1;
  GPS.BaudRate := br;

  Try
       GPS.Open;
  EXCEPT
    on e:Exception do
       dolog(e.Message);
  End;

   //2-Au pire Si on n'a pas trouvé, il faut détecter davantage en profondeur.
    if IsGpsConnected <0then
       begin
         result := cherchepartout;
         if Result then
            begin
              GPS.Port := pport;
              GPS.BaudRate := pbaudRate;
              GPS.Open;

            end
          else
            begin
              DoLog('Impossible de détecter un GPS.');
              FrmInterfaceVigiStor.pnBoutonProprete.Color:=clRed;
              FrmInterfaceVigiStor.btGPS.Enabled:=false;
              FrmInterfaceVigistor.dvInfo.Panels[1].text:='';
              result:=false;
            end;
       end;

end;

//I- Charge les adventices par défaut et
procedure TMadVigiStor.initialisation;
var
  i:integer;
  st:String;
  b:boolean;

begin
    //1° Charge les données locales
    if not assigned(FListeEnnemisObserves) then
      FListeEnnemisObserves:=TstringList.Create;
    FListeEnnemisObserves.Clear;

    ChargeExploitantVirtuel;

    //Table Communes
    CreateQuery (self,BasePar,stAliasHector_Base,nil);
    CreateQuery (self,RepInfos,stAliasHector_Base,nil);
    CreateQuery(self,dsSynthese,stAliasHector_Base,nil);
    CreateQuery(self,dsExportSHP,stAliasHector_Base,nil);
    CreateQuery(self,dsExportENNSHP,stAliasHector_Base,nil);

    BasePar.Transaction.Active := true;
    BasePAr.Unidirectional := false;
    BasePar.Params[0].AsInteger := MadLogin.IdUtilisateur;
    BasePar.Active := true;

    RepInfos.Transaction.Active := true;
    RepInfos.Unidirectional := false;
    RepInfos.ParamByName('idauteur').AsInteger := MadLogin.IdUtilisateur;

    dsSynthese.Transaction.Active := true;
    dsSynthese.Unidirectional := false;
    dsSynthese.ParamByName('idauteur').AsInteger := MadLogin.IdUtilisateur;

    dsExportSHP.Transaction.Active := true;
    dsExportSHP.Unidirectional := false;
    dsExportSHP.ParamByName('idauteur').AsInteger := MadLogin.IdUtilisateur;

   //==== Initialization du mode
   FDerniereEmission := now;
   FCancelDetect:= GpsConnection;
   TestEtatGPS;
end;

function TMadVigiStor.InfoObservation: string;
var
  i : Integer;
  s : string;
  id1,id2,v : Integer;

begin
  Result := '';
  if MDEGAT.ValeurNote=0 then Exit;
  Result := 'Note : '+IntToStr(MDEGAT.ValeurNote);
  for i := 0 to FlisteEnnemisObserves.count-1 do
  begin
    s := FlisteEnnemisObserves[i];
    Result := Result+' '+s[1];
  end;
  Result := result+' enregistrée';
end;



(* II-Saisie d'une NOUVELLE valeur, signal d'une nouvelle observation. Géré par l'interface *)
function TMadVigiStor.setNouvelleObservationDegat(valeur:Integer; CodeInsee,commune : String; lat,lon,alti : double): boolean;
var
  st : string;
  o:TCustomCtnObject;
  i : integer;
  id1,id2,v : Integer;

begin
    Result := false;

     if ((round(lat*lon)=0) and (commune='')) then
        begin
          dolog('Aucune de position renseignée ! : GPS inactif ou commune non choisie dans la liste');
          exit;//On ne fait rien
        end
      else
        Dolog('Demande Nouvelle ligne dégât '+IntToStr(Valeur)+' lat:'+FloatToStr(lat)+' lon:'+FloatToStr(lon));



   //Initialisation : STORE de l'objet précédent si existe (PAR,PAR_loc-degât et par_loc_ennemis)
   if (par.IdentObjPar <>'') then
      begin
         //-2 Enregistre la série précédente dans la base : Erreur sur ParObsENN : ensemble de données fermé
         Dolog('validation'); //Message Mettre ds un log
         par.store;
         Par_loc_degat.Store;
         ParObs_degat.Store;
         for i := 0 to FlisteEnnemisObserves.count-1 do
         begin
           o := (CtnListENN.CreateAndAddCtnObject as TCustCtnHecENN50);
             //Ici ajouter la référence à l'ennemi donné
           TCtnHecENN50(o).IdentObj:=Par_LOC_DEGAT.IdentObj;
           TCtnHecENN50(o).IdObjLoc:=Par_LOC_DEGAT.IdObjLoc;
           st := FlisteEnnemisObserves[i];
           st := NomEnnemi(st,id1,id2,v);
           TCtnHecENN50(o).IdTypeEnnemi:=id1;
           TCtnHecENN50(o).IdEnnemi:=id2;
           TCtnHecENN50(o).Infestation:=v;
           TCtnHecENN50(o).DateRealisation:=now;
         end;

         ParObs_enn.Store;  //stocke ennemi=0
         Par_loc_enn.Store;
//         FListeEnnemisObserves.Clear; //les ennemis répertoriés
      end;

   //Retire le contenu : ClearAllContent de par, par_loc-degat,par_loc_ennemis
   par.ClearAllContent;
   Par_loc_degat.ClearAllContent;
   Par_loc_enn.ClearAllContent;
   ParObs_enn.ClearAllContent;
   ParObs_degat.ClearAllContent;
   dolog('Refresh de Par_loc_degat ... ');

   //Renseigne l'objet 'parcelle' => Nom Code GPS Code parcelle exp etc
    st:=IntToStr(CreateIdCtnObject(Par));
    st:= PadChRightStr(St,'0',8);
    Par.IdentobjPar:=st;
    Par.annee:=YearToString(Now);
    Par.cledate:=now;
    Par.IdentObjEx := exp.IdentObj;
    Par.IdUsage := IdUSagEVigiStor;
    Par.Commune   := commune;
    Par.CodeInsee := codeinsee;

     if par.Commune <> '' then
        Par.Nom := 'Vigistor '+Par.Commune+' '+Par.CodeInsee
      else
        Par.Nom := 'Vigistor '+FloatToStr(lat)+':'+FloattoStr(lon);
    Par.IdAuteur := MadLogin.IdUtilisateur;
    Par.Description := 'Vigistor '+YearToString(now);
    Par.Latitude  := lat;
    Par.Longitude := lon;
    Par.Altitude  := alti;


  //--------------------------------------------------------------------------

   //Renseigne par_loc_degat et par_Obs_degat
   par_loc_degat.IdentObj := par.IdentObjPar;
   Par_loc_degat.IdAuteur := Par.IdAuteur;
   Par_loc_degat.IdInformation := idInfoDegat;
   Par_loc_degat.IdProprietaire := idPropParcelle;
   Par_loc_degat.Proprietaire := Par.Nom;
   Par_loc_degat.IdObjloc := CreateIdCtnObject(par_loc_degat);
   Par_loc_degat.Description := 'Vigistor Dégat';
   PAR_LOC_Degat.DateCreation := Now;
   PAR_LOC_Degat.DateModification := Now;
   PAR_LOC_Degat.DateRealisation := Now;

   ParObs_degat.IdentObjEx := exp.IdentObj;
   ParObs_Degat.IdentObjPar := Par.IdentObjPar;
   //26.09.2013 TODO : Fare en sorte que l'on puisse avoir plusieurs sortes d'ennemis, pas forcément des adventice!
   ParObs_Degat.IdInformation := Par_loc_Degat.IdInformation;
   ParObs_Degat.IdObjLoc := Par_loc_Degat.IdObjLoc;
   ParObs_degat.IdCampagne := 0;
   ParObs_degat.IdUser := Par.IdAuteur;


    //10.09.2013 Renseigne la valeur du dégât (table MasterChnHecDegat)
   MDegat.IdEchelleDegat:=IdNoteDecr;
   MDegat.IdObjLoc:=Par_Loc_DEgat.IdObjLoc;
   MDegat.IdentObj:=Par_Loc_DEgat.IdentObj;
   MDEGAT.DateRealisation := Now;

   //26.09.2013 TODO : Fare en sorte que l'on puisse avoir plusieurs sortes d'ennemis, pas forcément des adventice!
   Mdegat.IdNatureDegat:= IdDic[diDicAdventices];//IdAdventice;//Didadventice//Ennemis divers

   MDegat.ValeurNote := valeur;  //1 et 1 seule note

   //Renseigne par_loc_ennemi vide par défault
   par_loc_enn.IdentObj := par.IdentObjPar;
   Par_loc_enn.IdAuteur := Par.IdAuteur;
   Par_loc_enn.IdInformation := idInfoEnnemis;
   Par_loc_enn.IdProprietaire := idPropParcelle;
   Par_loc_enn.Proprietaire := Par.Nom;
   Par_loc_enn.IdObjloc := CreateIdCtnObject(par_loc_enn);
   Par_loc_enn.Description := 'Vigistor ennemis';
   PAR_LOC_enn.DateCreation := Now;
   PAR_LOC_enn.DateModification := Now;
   PAR_LOC_enn.DateRealisation := Now;
   par_loc_enn.FillCtnMasterFieldsValueToAll;

   ParObs_enn.IdentObjEx := exp.IdentObj;
   ParObs_enn.IdentObjPar := Par.IdentObjPar;
   ParObs_enn.IdInformation := Par_loc_Enn.IdInformation;
   ParObs_enn.IdObjLoc := Par_loc_Enn.IdObjLoc;
   ParObs_enn.IdCampagne := 0;
   ParObs_enn.IdUser := Par.IdAuteur;
   //attend saisie ou autre appel dans la boucle
   Result := true;
end;

procedure TMadVigiStor.ClearEnnemis;
begin
  FListeEnnemisObserves.Clear; //les ennemis répertoriés
end;

procedure TMadVigiStor.SynchroniseBoutonsInterface(CaptionBouton:AnsiString);
var
  i : integer;

begin
//  CaptionBouton := NomEnnemi(CaptionBouton);
  i := FlisteEnnemisObserves.IndexOf(CaptionBouton);
  if i>-1 then
     FlisteEnnemisObserves.Delete(i);
end;




(*III- Met une observation d'adventice : on envoie idDic ou le nom de l'adventice(?)
  Appelé par un bouton donc, FORCEMENT, laquelle n'est pas vide. *)
function TMadVigiStor.setNouvelleAdventice(laquelle: AnsiString): AnsiString;
var
   c:Longint;

begin
   result:=''; //renvoie rien si ça a marché

   if (trim(laquelle)='') then
   begin
       result:='Choix Hors-Liste';
       dolog(result);
       exit;//mettre ça plutôt en amont
   end;

//   laquelle := NomEnnemi(laquelle);
   c :=FlisteEnnemisObserves.IndexOf(laquelle);
   if c>=0 then
   begin
      result:='Refusé : '+Laquelle+' déjà choisie';
      doLog(result);
      FlisteEnnemisObserves.Delete(c);
      exit;//existe déjà
   end;

   FListeEnnemisObserves.Add(Laquelle);
   doLog('Succès : '+Laquelle + ' a été ajoutée à la liste en mémoire');
end;




//Repérage des ports
procedure TMadVigiStor.gpsConnect(Sender: TObject; const Port: TCommPort);
begin
  if port <> spNone then
  begin
     frmInterfaceVigistor.pnBoutonProprete.Color := clgreen;
     frmInterfaceVigistor.btGPS.Enabled := true;
     DoLog('Connecté à :' + GPS.CommPortToString(Port));
  end
   else begin
     frmInterfaceVigistor.pnBoutonProprete.Color := clRed;
     frmInterfaceVigistor.btGPS.Enabled := False;
     DoLog('Echec connection');
   end;

end;


//Evènement se produisant quand le composant cherche l'antene port après port, fréquence après fréquence
procedure TMadVigiStor.gpsDetect(Sender: TObject; const Port: TCommPort; const BaudRate: TBaudRate; var Cancel: Boolean);
var
  st:string;
begin
   st:= 'Detection GPS - Port: ' + GPS.CommPortToString(Port) +
      ' BaudRate: ' + IntToStr(GPS.BaudRateToInt(BaudRate));
   Cancel := FCancelDetect;  //passé à true si on a trouvé
      //--------
   if port <> spNone then   //On a détecté
     begin
         frmInterfaceVigistor.dvInfo.Panels[1].Text:=gps.CommPortToString(port);
         if assigned (splashform) then
         begin
             splashForm.Jauge.Position:=SplashForm.jauge.Position+10;
             ProgressSplash(st);
         end;
     end;
end;

procedure TMadVigiStor.gpsDisconnect(Sender: TObject; const Port: TCommPort);
begin

  dolog('Déconnection GPS!');
  frmInterfaceVigiStor.dvInfo.Panels[1].text:='';
  frmInterfaceVigistor.pnBoutonProprete.Color := clRed;
  FrmInterfaceVigiStor.btGPS.Enabled:=false;
  MadVigiStor.gps.Close;
end;


function TMadVigiStor.Latitude:Double;
 var
   st:double;
 begin
    st:=gps.GetLatitudeAsDecimalDegrees;
    result:=strToFloat(ValeurForm(C_DecimalesGPS,st)); //ctnSysTools
 end;

 function TMadVigiStor.Longitude:Double;
 var
   st:double;
 begin
    //result:=ValeurForm(C_DecimalesGPS,strToFloat(gps.GetLongitudeAsDecimalDegrees));
    st:=gps.GetLongitudeAsDecimalDegrees;
    result:=strToFloat(ValeurForm(C_DecimalesGPS,st)); //ctnSysTools
 end;

 function TMadVigiStor.Altitude:Extended;
 begin
   result:=gps.GetAltitude;
 end;

 //------ Implique connexion InterNet -----------
 function TMadVigiStor.CodeInsee:Integer;
 begin
  Result := 0;
 end;


(*=============================================================================
//===============================Contrôle du gps en Admin =====================
==============================================================================*)

Procedure TMadVigiStor.Redemarrage(Port,Baud:Integer);
begin
  GPS.Close;
  GPS.Port:=TCommPort(port);
  GPS.BaudRate := GPS.IntToBaudRate(Baud);
  GpsConnection;
end;


(* degrés de réponse GPS : 0=OK, 1=branché mais ne voit rien, 3=Débranché *)
function TMadVigiStor.TestEtatGPS: AnsiString; //Voit si GPS branché et capable de donner positionnement
var
 a,b,c:integer;
 r : Boolean;

begin
  //Problème : quand on enlève la prise usb, rien ne se passe "OnDisconnect est pas appelé"
  if ((now-FDerniereEmission)*10000>30) then
     begin  //Signifie que le gps ne capte plus de données en continu depuis 10 secondes

       c:=-1;//Dit que le GPS est déconnecté ou ne capte rien.
     end
  else
     c := IsGPSConnected; //12.09.2013 Souci : ATTENTION : si on débranche la clé usb : reste à spCom4

  result:='';//Ok
  if c=-1 then
  begin
    result:='GPS non connecté';
    //Si On est en cours de saisie, la position est renseignée.
    //On attend un essai de nouvelle entrée F1..F10
     DoLog(result);
    exit; //
  end;
  if c=0 then
  begin
    result:='GPS en attente de satellite ';
     DoLog(result);
    exit; //
  end;

  r:= (GPS.IsFix>0); //Fix>0 indique que on a bien repéré la position
  if not r then
  begin
     result:='Coordonnées GPS non fixées ... ';
     DoLog(Result);
      //On examine si la position est nulle ou aberrante
     a:=trunc(GPS.GetLatitudeAsDecimalDegrees);
     b:=trunc(GPS.getLongitudeAsDecimaldegrees);
     if ((a<=1) or (b<=1)) then
        begin
          FrmInterfaceVigiStor.pnBoutonProprete.Color:=ClRed;
          FrmInterfaceVigiStor.btGPS.Enabled:=false;
          result:='GPS en recherche ... ';
        end
      else
        result:='';//On se contente d'un point approximatif
  end
    else
    begin
      FrmInterfaceVigiStor.pnBoutonProprete.Color:=ClGreen; //OK
      FrmInterfaceVigiStor.btGPS.Enabled:=true;
    end;
end;



procedure TMadVigiStor.gpsArrival(Sender: TObject; const WayPoint: TWayPoint;
  const IsCircleEntered, IsPerpendicularPassed: Boolean);
begin

end;

//Si fait ça c'est qu'on attend et que on ne capte rien
procedure TMadVigiStor.gpsIdle(Sender: TObject);
begin
   DoLog('Idle!');
   GPS.Close;
end;

procedure TMadVigiStor.gpsLatitudeChange(Sender: TObject; const Degree,
  Minute: Integer; const Second: Extended; const Direction: TCardinalPoint);
begin
     // DoLog('Latitude Changée: ' + FloatToStr(GPS.DMSToDecimalDegrees(Degree, Minute, Second, Direction)));
end;



procedure TMadVigiStor.gpsLongitudeChange(Sender: TObject; const Degree,
  Minute: Integer; const Second: Extended; const Direction: TCardinalPoint);
begin
 // DoLog('Longitude Changée : ' + FloatToStr(GPS.DMSToDecimalDegrees(Degree, Minute, Second, Direction)));
end;

procedure TMadVigiStor.gpsReceive(Sender: TObject; Buffer: AnsiString);
var
 delai:Integer;
begin
   if (frmInterfaceVigiStor.visible) then
   frmInterfaceVigiStor.AffichePosition(Buffer);
   //Cet évènement ne se produit plus si le câble se débranche
   FDerniereEmission:=Now;
end;


procedure TMadVigiStor.gpsSatelliteReceive(Sender: TObject; const Satellite: TSatellite);
var
  str: AnsiString;
begin
  self.FDerniereEmission:=now;
  DoLog('Latit : '+ ValeurForm(C_DecimalesGPS,gps.GetLatitudeAsDecimalDegrees)+':Longit : '+ValeurForm(C_DecimalesGPS,gps.GetLongitudeAsDecimalDegrees));
  FrmInterfaceVigiStor.pnBoutonProprete.Color:=clGreen;
  FrmInterfaceVigiStor.btGPS.Enabled:=true;
  str := 'Satellite Received' + ' Code=' + IntToStr(Satellite.PseudoRandomCode);
  str := str + ' Elevation=' + IntToStr(Satellite.Elevation);
  str := str + ' Azimuth=' + IntToStr(Satellite.Azimuth);
  str := str + ' Signal=' + IntToStr(Satellite.SignalToNoiseRatio);
  //---- Récept de satellite ne veut pas dire que c'est lisible
  if (GPS.IsFix>0) then
     begin
       FrmInterfaceVigistor.pnBoutonProprete.Color:=ClGreen;
       FrmInterfaceVigiStor.btGPS.Enabled:=true;
     end
  else
     begin
       FrmInterfaceVigistor.pnBoutonProprete.Color:=ClYellow;
       FrmInterfaceVigiStor.btGPS.Enabled:=false;
    end;
end;


procedure TMadVigiStor.gpsTimeout(Sender: TObject);
begin
  FrmInterfaceVigistor.pnBoutonProprete.Color:=clRed;
  FrmInterfaceVigiStor.btGPS.Enabled:=false;
end;

procedure TMadVigistor.ExportListeParcellesSHP;
var
  AShapeList : TSVOShapeList;
  commune : TCtnCommunes;
  sh : TSVOPointShape;
  fl : TSVODataField;
  p : TDoublePoint;
  oldActive : boolean;
  oldRecno : integer;
  aDataset : TDataset;

begin
  inherited;
  aDataset := dsExportSHP;

  oldActive := aDataset.Active;
  aDataset.Active := true;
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
       end;
    end;

(*
 /*HECPAR50.COMMUNE,
  HECPAR50.LATITUDE,
  HECPAR50.LONGITUDE,
  HECDEGAT_MASTER.VALEURNOTE As NOTE_DEGAT, */
  COMMUNES.nom,
  HECDIC501.LIBELLE,
  COUNT(HECDIC501.LIBELLE) As ENNEMI
  /*HECPAR50.CLEDATE As DATE_OBSERVATION */
*)

    with AShapeList.DataFields do
    begin
      fl := AddField;
      fl.FieldName := 'parcelle';
      fl.Caption := 'parcelle';
      fl.FieldType := ctString;
      fl.Size := 10;

      fl := AddField;
      fl.FieldName := 'commune';
      fl.Caption := 'commune';
      fl.FieldType := ctString;
      fl.Size := 30;

      fl := AddField;
      fl.FieldName := 'note_degat';
      fl.Caption := 'note_degat';
      fl.FieldType := ctInteger;

      fl := AddField;
      fl.FieldName := 'ennemi';
      fl.Caption := 'ennemi';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'annee';
      fl.Caption := 'annee';
      fl.FieldType := ctString;
      fl.Size := 10;

      fl := AddField;
      fl.FieldName := 'nb_degat';
      fl.Caption := 'nb_degat';
      fl.FieldType := ctInteger;
      fl := AddField;
      fl.FieldName := 'date_obs';
      fl.Caption := 'date_obs';
      fl.FieldType := ctDatetime;
    end;


    oldRecno := aDataset.Recno;
    aDataset.DisableControls;
    with aDataset do
    while not Eof do
    begin
(*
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
*)

      sh := AShapeList.NewShape as TSVOPointShape;
//      p.y := commune.Latitude;
//      p.x := Commune.Longitude;
      p.y := aDataset.FieldByName('latitude').AsFloat;
      p.x := aDataset.FieldByName('longitude').AsFloat;
      sh.DataPoint := p;

      if FieldByName('identobjpar') <> nil then
         sh.FieldByName('parcelle').AsString := FieldByName('identobjpar').AsString;
      if FieldByName('annee') <> nil then
         sh.FieldByName('annee').AsString := FieldByName('annee').AsString;
      if FieldByName('commune') <> nil then
         sh.FieldByName('commune').AsString := FieldByName('commune').AsString;
      if FieldByName('note_degat') <> nil then
         sh.FieldByName('note_degat').AsInteger := FieldByName('note_degat').AsInteger;
      if FieldByName('ennemi') <> nil then
         sh.FieldByName('ennemi').AsString := FieldByName('ennemi').AsString;
(*
      if FieldByName('nb_degat') <> nil then
         sh.FieldByName('nb_degat').AsInteger := FieldByName('nb_degat').AsInteger;
*)
      if FieldByName('date_observation') <> nil then
         sh.FieldByName('date_obs').AsDateTime := FieldByName('date_Observation').AsDateTime;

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

end.
