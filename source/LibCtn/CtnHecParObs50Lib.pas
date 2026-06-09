{ 19/09/2016 22:42:06 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/07/2012 08:47:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/07/2010 20:53:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/05/2005 13:46:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit CtnHecParObs50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  WPToolsInterface,Constantes,Informations,
  Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPAROBS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdUser: longint;
    FIdentObjEx: string;
    FIdentObjPar: string;
    FIdRecord: longint;
    FIdCampagne: string;
    FCloture: string;
    FIdObjLocInfo : integer;   //Vigicultures: commentaire associé a la parcelle
    FIconUrl: string;
    FIconDate: TDateTime;
    FIconAJour: boolean;
    fObsFlottante : boolean;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdUser : longint read FIdUser write FIdUser;
    Property IdentObjEx : string read FIdentObjEx write FIdentObjEx;
    Property IdentObjPar : string read FIdentObjPar write FIdentObjPar;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdCampagne : string read FIdCampagne write FIdCampagne;
    Property Cloture : string read FCloture write FCloture;
    Property IdObjLocInfo : longint read FIdObjLocInfo write FIdObjLocInfo;
    Property IconUrl: string read FIconUrl write FIconUrl;
    Property IconDate: TDateTime read FIconDate write FIconDate;
    Property IconAJour: boolean read FIconAJour write FIconAJour;
    Property ObsFlottante: boolean read FObsFlottante write FObsFlottante;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdUser : longint read FIdUser write FIdUser;
    Property _01_IdentObjEx : string read FIdentObjEx write FIdentObjEx;
    Property _02_IdentObjPar : string read FIdentObjPar write FIdentObjPar;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdCampagne : string read FIdCampagne write FIdCampagne;
    Property _05_Cloture : string read FCloture write FCloture;
    Property _06_IconUrl: string read FIconUrl write FIconUrl;
    Property _07_IconDate: TDateTime read FIconDate write FIconDate;
    Property _08_IconAJour: boolean read FIconAJour write FIconAJour;
    Property _10_IdObjLocInfo : longint read FIdObjLocInfo write FIdObjLocInfo;
    Property _20_ObsFlottante: boolean read FObsFlottante write FObsFlottante;
  public
    //Procedure DoReport(report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECPAROBS50 = class(TCustCtnHECPAROBS50)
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

constructor TCustCtnHECPAROBS50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldcount := 3;
end;


class procedure TCustCtnHECPAROBS50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdUser') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdentObjEx') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdentObjPar') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
     Size := 1;
   end;
    with FieldInfoByName ('IdCampagne') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('Cloture') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IconUrl') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IconDate') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IconAJour') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdObjLocInfo') do
   begin
     Visible := FALSE;
   end;
end;

procedure TCustCtnHECPAROBS50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

(*Procedure TCustCtnHECPAROBS50.DoReport(report:TComponent);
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


function TCtnHECPAROBS50.GetTableName : string;
begin
  Result := 'HECPAROBS';
end;

function TCtnHECPAROBS50.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECPAROBS50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPAROBS50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECPAROBS50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECPAROBS50,TCtnHECPAROBS50]);
  except
  end;

end.
