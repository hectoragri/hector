{ 19/09/2016 22:39:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 13/05/2005 13:46:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit CtnHecObs50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  WPToolsInterface,Constantes,Informations,
  Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECOBS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdUser: longint;
    FIdRecord: longint;
    FIdAdresse: longint;
    FDroitSaisie: boolean;
    FDroitValide: boolean;
    FIdGroupeValide: longint;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdUser : longint read FIdUser write FIdUser;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdAdresse : longint read FIdAdresse write FIdAdresse;
    Property Droit_Saisie : boolean read FDroitSaisie write FDroitSaisie;
    Property Droit_Valide : boolean read FDroitValide write FDroitValide;
    Property IdGroupe_Valide : longint read FIdGroupeValide write FIdGroupeValide;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdUser : longint read FIdUser write FIdUser;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    //Property _02_IdAdresse : longint read FIdAdresse write FIdAdresse;
    Property _03_Droit_Saisie : boolean read FDroitSaisie write FDroitSaisie;
    Property _04_Droit_Valide : boolean read FDroitValide write FDroitValide;
    Property _05_IdGroupe_Valide : longint read FIdGroupeValide write FIdGroupeValide;
  public
    //Procedure DoReport(report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECOBS50 = class(TCustCtnHECOBS50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  Ctnconsts,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnDBTools,Dictios,IDDictios;

constructor TCustCtnHECOBS50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldcount := 1;
end;


class procedure TCustCtnHECOBS50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdUser') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdAdresse') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('DroitSaisie') do
   begin
     Visible := false;
     Size := 1;
   end;
    with FieldInfoByName ('DroitValide') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdGroupeValide') do
   begin
     Visible := FALSE;
   end;
end;

procedure TCustCtnHECOBS50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

(*Procedure TCustCtnHECOBS50.DoReport(report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.Doreport(Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit ('Information Semis');
    Ecrit ('Date réalisation'+tab+DateToDateString ('dd/mm',DateRealisation));
    Ecrit ('Humidité'+tab+AttributeByName ('IdHumidite').AsDictioItem);
    Ecrit ('Etat de surface du sol'+tab+AttributeByName ('IdEtatSurface').AsDictioItem);
    Ecrit ('Etat profil'+tab+AttributeByName ('IdEtatProfil').AsDictioItem);
    Ecrit ('Semoir'+tab+AttributeByName ('IdSemoir').AsDictioItem);
    Ecrit ('Nombre de rang'+tab);
    Ecrit ('Profondeur du semis'+tab);
    Ecrit ('Ecartement entre rang'+tab);
    Ecrit ('Espacement du semis'+tab);
    Ecrit ('Origine du Semoir'+tab+AttributeByName ('IdOrigineSemoir').AsDictioItem);
    if AzoteLocalise then
       Ecrit ('Localisateur azote'+tab+AttributeByName ('IdLocalisateurAzote').AsDictioItem);
    if MicroGranulateur then
       Ecrit ('Microgranulateur'+tab+AttributeByName ('IdMicrogranulateur').AsDictioItem);

  end;
(*
    Property _09_NombreRangs : Double read FNombreRangs write FNombreRangs;
    Property _10_ProfondeurSemis : Double read FProfondeurSemis write FProfondeurSemis;
    Property _11_Ecartement : Double read FEcartement write FEcartement;
    Property _12_Espacement : Double read FEspacement write FEspacement;
*)
(*
{$endif}
  inherited DoReport (Report); //passe objets suivts...
end;
*)


function TCtnHECOBS50.GetTableName : string;
begin
  Result := 'HECOBS50';
end;

function TCtnHECOBS50.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECOBS50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECOBS50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECOBS50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECOBS50,TCtnHECOBS50]);
  except
  end;

end.
