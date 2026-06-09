{ 15/05/2015 22:10:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 13/01/2015 08:49:42 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 13/01/2015 00:25:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 13/01/2015 00:07:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 15/05/2013 09:18:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 14/05/2013 20:23:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 14/05/2013 15:53:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 06/05/2013 09:03:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 22/06/2012 00:52:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/04/2012 18:54:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 09/01/2012 23:11:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:08:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:57:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/04/2002 16:19:39 (GMT+2:00) > [escriou on DELLXPS450_HE] checked in Temperature type integer pour la gestion des température négative  }
{ 22/04/2002 16:18:43 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
{ 22/04/2002 16:12:28 (GMT+2:00) > [escriou on DELLXPS450_HE] checked in   }
{ 22/04/2002 16:11:31 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecTra50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows, Messages,
  Graphics, Controls, Forms, Dialogs,
  WPToolsInterface,
  DB,
{$else}
{$endif}
  Informations,
  SysUtils, Classes,
  HeCtn,
  CtnMasterHecPro50Lib,
  CtnMAsterHecEnn50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
{$ifndef Android}
  TCustCtnHECTRA50 = class(TCustomCtnInformation)
{$else}
  TCustCtnHECTRA50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdTypeTraitement : longint;
    FDate : TDate;
    FHeure : TTime;
    FIdStadeBetterave : longint;
    FTemperature : integer;
    FIdVent : longint;
    FIdNebulosite : longint;
    FIdHumidite : longint;
    FIdHygrometrie : longint;
    FIdMateriel : longint;
    FQuantite_eau : double;
    FIdBuse : longint;
    FPression : double;
    FVitesse : double;
    FPH : double;
    FSurface : double;
    FIdUniteSurface : longint;
    FIdModeDeclenchements : TStringDictio;
    FTemperatureFin : integer;
    FIdHygrometrieFin : longint;
    procedure SetIdentObj (Value:String);
  protected
    procedure SetCreateCtnNodes (value : boolean); override;
{$ifndef android}
    function GetInternalAsEdiXML : String; override;
{$endif}
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property IdTypeTraitement : longint read FIdTypeTraitement write FIdTypeTraitement;
    Property DateRealisation : TDate read FDate write FDate;
    Property Heure : TTime read FHeure write FHeure;
    Property IdStadeBetterave : longint read FIdStadeBetterave write FIdStadeBetterave;
    Property Temperature : integer read FTemperature write FTemperature;
    Property TemperatureFin : integer read FTemperatureFin write FTemperatureFin;
    Property IdVent : longint read FIdVent write FIdVent;
    Property IdNebulosite : longint read FIdNebulosite write FIdNebulosite;
    Property IdHumidite : longint read FIdHumidite write FIdHumidite;
    Property IdHygrometrie : longint read FIdHygrometrie write FIdHygrometrie;
    Property IdHygrometrieFin : longint read FIdHygrometrieFin write FIdHygrometrieFin;
    Property IdMateriel : longint read FIdMateriel write FIdMateriel;
    Property Quantite_eau : double read FQuantite_eau write FQuantite_eau;
    Property IdBuse : longint read FIdBuse write FIdBuse;
    Property Pression : double read FPression write FPression;
    Property Vitesse : double read FVitesse write FVitesse;
    Property PH : double read FPH write FPH;
    Property IdUniteSurface : longint read FIdUniteSurface write FIdUniteSurface;
    Property Surface : Double read FSurface write FSurface;
    Property IdModeDeclenchements  : TStringDictio read FIdModeDeclenchements write FIdModeDeclenchements;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : word read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _05_IdTypeTraitement : longint read FIdTypeTraitement write FIdTypeTraitement;
    Property _06_DateRealisation : TDate read FDate write FDate;
    Property _07_Heure : TTime read FHeure write FHeure;
    Property _08_IdStadeBetterave : longint read FIdStadeBetterave write FIdStadeBetterave;
    Property _09_Temperature : integer read FTemperature write FTemperature;
    Property _10_TemperatureFin : integer read FTemperatureFin write FTemperatureFin;
    Property _20_IdVent : longint read FIdVent write FIdVent;
    Property _31_IdNebulosite : longint read FIdNebulosite write FIdNebulosite;
    Property _42_IdHumidite : longint read FIdHumidite write FIdHumidite;
    Property _53_IdHygrometrie : longint read FIdHygrometrie write FIdHygrometrie;
    Property _62_IdHygrometrieFin : longint read FIdHygrometrieFin write FIdHygrometrieFin;
    Property _74_IdMateriel : longint read FIdMateriel write FIdMateriel;
    Property _85_Quantite_eau : double read FQuantite_eau write FQuantite_eau;
    Property _96_IdBuse : longint read FIdBuse write FIdBuse;
    Property _107_Pression : double read FPression write FPression;
    Property _118_Vitesse : double read FVitesse write FVitesse;
    Property _129_PH : double read FPH write FPH;
    Property _134_IdUniteSurface : longint read FIdUniteSurface write FIdUniteSurface;
    Property _148_Surface : Double read FSurface write FSurface;
    Property _159_IdModeDeclenchements : TStringDictio read FIdModeDeclenchements write FIdModeDeclenchements;
   public
    procedure DoReport (Report : TComponent); override;
    function Produits : TMasterCtnHecPro50;
    function Ennemis : TMasterCtnHecEnn50;
    function isTraitementFongicide : boolean;
    procedure Store; override;
    procedure Suppress; override;
  end;


  (* Classe composant *)
type
  TCtnHECTRA50 = class(TCustCtnHECTRA50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName: String; override;
    function GetAliasDatabase: String; override;
{$ifndef Android}
    function GetInternalAsEdiXML : String; override;
{$else}
{$endif}
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCtnHECTraitementSimple = class(TCtnHECTRA50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
    procedure SetCreateCtnNodes (value : boolean); override;
{$ifndef Android}
    function GetInternalAsEdiXML : String; override;
{$else}
{$endif}
  public
    constructor Create (AOwner : TComponent); override;
{$ifndef Android}
    function generateSIGIcon : String; override;
    function getXslDefault:String; override;
{$else}
{$endif}
  end;

procedure Register;

implementation

uses
  CtnConsts,
{$ifndef Android}
  CtnDBTools,
  CtnSysTools,
{$else}
  Android.CtnSysTools,
{$endif}
  IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnHecPro50Lib,CtnHECLOC50Lib,CtnHecCal50Lib;


constructor TCustCtnHECTRA50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  SQLOrderByStatement := 'IdOrdre ASC';
  KeyFieldCount:=3;
end;

procedure TCustCtnHECTRA50.SetIdentObj(Value: String);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHecTRA50.SetCreateCtnNodes (value : boolean);
var
  Obj : TCustomCtnObject;

begin
  if Value then
     begin
       Obj := TMasterCtnHecPRO50.CreateWithDataset (self);
       Obj.LinkFieldbyName := false;
       Obj.CreateCtnLink := true;
       InsertNode (obj);
       Obj := TMasterCtnHecENN50.CreateWithDataset (self);
       Obj.LinkFieldbyName := false;
       Obj.CreateCtnLink := true;
       InsertNode (obj);
     end;
end;

function TCustCtnHecTRA50.Produits : TMasterCtnHecPro50;
begin
  Result := GetNodeByClassName (TMasterCtnHecPro50.ClassName) as TMasterCtnHecPro50;
end;

function TCustCtnHecTRA50.Ennemis : TMasterCtnHecEnn50;
begin
  Result := GetNodeByClassName (TMasterCtnHecEnn50.ClassName) as TMasterCtnHecEnn50;
end;

class function TCustCtnHECTRA50.GetCtnClassID: string;
begin
  Result := '{B6186E2C-9197-4BB7-9A9C-3EF943209DF5}';
end;

{$ifndef android}
function TCustCtnHECTRA50.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;
begin
	result := '';
 	specific := false;
(*
  for I := 0 to self.AttributesCount-1 do
  begin
    attr := attributes[I];
  	specific := false;
    if attr.Name = 'idTypeTraitement' then
    begin
      result := result + TagStr('TypeTraitement', Attr.AsString);
    end;
  end;
*)

  result := TagStr('TypeTraitement', AttributeByName('idTypeTraitement').AsString);
  result :=  TagStr('intrant', result);
  result := TagStr('type_intervention', 'Traitement')+result;

  ///
  (*
  for I := 0 to self.AttributesCount-1 do
  begin
  	if self.Attributes[i].Name = 'DateRealisation' then
    begin
      result := result + tagStr('date', self.Attributes[i].AsString);
      specific := true;
    end;

    if not specific then
	  	Result := Result + TagStr (Attributes[i].FieldInfo.FieldName, Attributes[I].AsString);
  end;
  *)
end;
{$endif}

function TCustCtnHECTRA50.isTraitementFongicide: boolean;
var
  oPro : TCustCtnHecPro50;
  j : integer;

begin
  result := false;
  for j := 0 to self.CountElement - 1 do
    begin

      opro := ObjectItems[j] as TCustCtnHecPro50;
      if oPro.idTypeProduit =  idTraitementFongicide then
         begin
           Result := true;
           exit;
         end;
    end;

end;

class procedure TCustCtnHECTRA50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdTypeTraitement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeTraitement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date réalisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Heure') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Heure';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'hh:mm:ss';
   end;
   with FieldInfoByName ('IdStadeBetterave') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Stade betterave';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Temperature') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 13;
     DisplayLabel := 'Température';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TemperatureFin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 13;
     DisplayLabel := 'Température fin traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdVent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Vent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVent;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdNebulosite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nebulosité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicNebulosite;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdHumidite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Humidité du sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicHumidite;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdHygrometrie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Hygrométrie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicHygrometrie;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdHygrometrieFin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Hygrométrie fin traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicHygrometrie;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdMateriel') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Matériel ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsPhytosanitaire;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Quantite_eau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Quantite d''eau';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 3;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdBuse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de Buse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeBuse;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Pression') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Pression';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 2;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Vitesse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Vitesse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 2;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PH') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'pH';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 2;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUniteSurface') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité surface traitée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;     //???
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('surface') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Surface traitée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDModeDeclenchements') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 200;
     DisplayLabel := 'Modes de déclenchements';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTraitementModeDeclenchements;
     ChildLinkDictionary := '';
     size := 200;
   end;
end;

procedure TCustCtnHECTRA50.Store;
var
  storeCal : Boolean;

begin
  storeCal := Modified;
  inherited Store;
  if storeCal then
     AddDateCalendrier (IdentObj,IdtraitementPhyto,idBetteraveSucriere,IDInfoConditionTraitementSimple,
                          idSourceLOC,self.IdRecord,
                          DateRealisation,DateRealisation,
                          AttributeByName('idtypetraitement').AsDictioItem);

end;

procedure TCustCtnHECTRA50.Suppress;
begin
  SuppressDateCalendrier (IdentObj,IdtraitementPhyto,idBetteraveSucriere,IDInfoConditionTraitement,idSourceLOC,self.IdRecord);
  inherited Suppress;
end;

procedure TCustCtnHECTRA50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;

begin
//  Idobj := Owner.CreateNewIdObject(nil);
  if owner <> nil then
     o := Owner.LastObject;
  if o<> nil then
     begin
       IdTypeTraitement := TCustCtnHecTra50(o).IdTypeTraitement;
       DateRealisation := TCustCtnHecTra50(o).DateRealisation;
     end;

end;

procedure TCustCtnHECTRA50.DoReport(Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  (* Code d'origine :  Ceci est géré maintenant par MASTERctnHecTRA
   with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (5,TkLeft);
    end;
    EcritTabulation (Tabulation);

    SautLigne;
    EcritBordure (65);
    Ecrit ('Traitement T'+ValeurForm (0,IdObj));
    Ecrit ('Matériel'+Tab+IdToLibelle (IDDic[DiDicOutilsPhytosanitaire],IdMateriel));
    EcritBordure (65);
    Ecrit ('Date'+Tab+'Heure'+Tab+'Stade des betteraves');

    Ecrit (DateToDateString ('dd/mm',Date)+Tab+
           TimeToTimeString ('hh:mm',Heure)+Tab+
           IdToLibelle (IDDic[DiDicStadeBetterave],IdStadeBetterave)+TAb);

    Ecrit ('Température'+Tab+ValeurForm (0,Temperature)+'C');
    Ecrit ('Vent'+Tab+IdToLibelle (IDDic[DidicVent],IdVent));
    Ecrit ('Nébulosité'+Tab+IdToLibelle (IDDic[DiDicNebulosite],IdNebulosite));
    Ecrit ('Etat d''humidité du sol'+Tab+IdToLibelle (IDDic[DidicHumidite],IdHumidite));
    Ecrit ('Hygromètrie'+Tab+IdToLibelle (IDDic[DidicHygrometrie],IdHygrometrie));

    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (5,TkLeft);
      InsertTab (6,TkLeft);
    end;
    EcritTabulation (Tabulation);

    SAUTLIGNE;

    SAUTLIGNE;
    SAUTLIGNE;
  end;
  *)
  inherited DoReport (Report); //passe objets suivts...
end;

function TCtnHECTRA50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTRA50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTRA50;
end;

{$ifndef android}
function TCtnHECTRA50.GetInternalAsEdiXML: String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
(*
  for I := 0 to self.AttributesCount-1 do
  begin
  	if self.Attributes[i].Name = 'DateRealisation' then
    begin
      result := result + tagStr('date', self.Attributes[i].AsString);
      specific := true;
    end;
    if not specific then
	  	Result := Result + TagStr (Attributes[i].FieldInfo.FieldName, Attributes[I].AsString);
  end;
*)

   result := AttributeByName('DateRealisation').AsTag('date');
   specific := true;

end;
{$endif}

function TCtnHECTRA50.GetTablename: String;
begin
  result:='HECTRA50';
end;

constructor TCtnHECTraitementSimple.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount:=2;
end;


{$ifndef android}
function TCtnHECTraitementSimple.generateSIGIcon: String;
var
  o : TCustCtnHecPro50;
  i : integer;

begin
	result := '';
  for I := 0 to self.CountElement - 1 do
  begin
    o := self.ObjectItems[i] as TCustCtnHecPro50;
    case  o.IdTypeProduit of
      idTraitementHerbicide :;
      idTraitementInsecticide :;
      idTraitementFongicide :
      	begin
         	result:= intToStr(o.IdTypeProduit);
          exit;
        end;
    end;
  end;
end;

function TCtnHECTraitementSimple.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;

begin
	result := '';
  //result := TagStr('dateRealisation', self.AttributeByName('dateRealisation').asstring);
  result := result + TagStr('type_intervention', 'Traitement')+result;
  result := result + self.AttributeByName('dateRealisation').AsTagDate();
end;

function TCtnHECTraitementSimple.getXslDefault: String;
begin
result := '<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
            '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
             '<xsl:template match="/">' +
             '<div class="CtnInformation">' +
             '<h3>Traitements</h3>'+
             '<table border="1" style="border-collapse:collapse;">' +
             '<xsl:for-each select="interchange/Traitement">' +
             '<tr>' +
             '<xsl:if test="position() mod 2 = 0">' +
             '<xsl:attribute name="class">even</xsl:attribute>' +
             '</xsl:if>' +
             '<xsl:if test="position() mod 2 = 1">' +
             '<xsl:attribute name="class">odd</xsl:attribute>' +
             '</xsl:if>' +
             '<td><xsl:value-of select="DateRealisation"/></td>' +
             '<td><xsl:value-of select="intrant/nom_intrant"/></td>' +
             '<td><xsl:value-of select="intrant/dose"/><xsl:text> </xsl:text><xsl:value-of select="intrant/unite"/></td>' +
             '</tr>' +
             '</xsl:for-each>' +
             '</table>'+
             '</div>'+
             '</xsl:template>'+
             '</xsl:stylesheet>';
end;
{$endif}

procedure TCtnHecTraitementSimple.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if CtnList.CtnDetail = nil then
         CtnList.CtnDetail := TCtnHecPro50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := true;
       CtnList.CtnDetail.CtnMasterFields := 'IdentObj;IdObjLoc;IdObj:IdTraitement;';
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  PublicSetCreateCtnlink (value);
//  inherited SetCreateCtnLink (value);
end;

procedure TCtnHecTraitementSimple.SetCreateCtnNodes (value : boolean);
begin
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTRA50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTRA50,TCtnHECTRA50,TCtnHecTraitementSimple]);
  except
  end;

// objet détail RegisterInformationForm(IDInfoConditionTraitement,nil,tfGrand,'',TCtnHECTRA50);
{$ifndef Android}
  RegisterInformationForm(IDInfoConditionTraitementSimple,nil,tfGrand,'',TCtnHECTraitementSimple);
{$else}
{$endif}
finalization
{$ifndef Android}
  UnRegisterInformationForm (IDInfoConditionTraitementSimple);
{$else}
{$endif}
end.
