{ 28/09/2016 17:09:50 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/09/2016 23:14:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/04/2016 20:54:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/08/2011 22:05:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.128)  }
{ 21/08/2011 17:48:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
unit CtnHecSilosLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface,
  DbCtrls,StdCtrls, CtnDBCtrls, CtnHecPar50lib;

   (* Classe ancêtre utilisée comme classe détail*)

{*
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%         Table HECSILOS             %%%%%%%%%%%%%%%%%%%%%%%
*}

//%%%%%%%%%%%%%%%%%%%         TCustCtnHECSilos           %%%%%%%%%%%%%%%%%%%%%%%
type
  TCustCtnHECSilos = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
		FIdObjLoc : LongInt;
		FIdObj : LongInt;
		FIdRecord : LongInt;
    FNomSilos : AnsiString;
    FDateCreationSilos : TDate;
		FIdTypeEmplacement : LongInt;
		FIdTypeCouverture : LongInt;
    FLargeur : Double;
    FDateBachage : TDate;
    FDateDeBachage : TDate;
    FDateMiseDisposition : TDate;
    FDateEnlevementPrevue : TDate;
    FDateEnlevementRealise : TDate;
    FChangeDateEnlevement : Boolean;
    FTareTerre : Double;
    FTareTerreTI : Double;
    FTareCollet : Double;
    FTonnageNet : Double;
    FTonnageA16 : Double;
    FRichesse : Double;
    FDeterreurUtilise  : Boolean;
		FIdChoixCreationSilos : LongInt;
    procedure setIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : Ansistring read FIdentObj write setIdentObj;
    Property IdObjLoc : Longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : Longint read FIdObj write FIdObj;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property NomSilos : AnsiString read FNomSilos write FNomSilos;
    Property DateCreationSilos : TDate read FDateCreationSilos write FDateCreationSilos;
    Property IdTypeEmplacement : Longint read FIdTypeEmplacement write FIdTypeEmplacement;
    Property IdTypeCouverture : Longint read FIdTypeCouverture write FIdTypeCouverture;
    Property Largeur : Double read FLargeur write FLargeur;
    Property DateBachage : TDate read FDateBachage write FDateBachage;
    Property DateDeBachage : TDate read FDateDeBachage write FDateDeBachage;
    Property DateMiseDisposition : TDate read FDateMiseDisposition write FDateMiseDisposition;
    Property DateEnlevementPrevue : TDate read FDateEnlevementPrevue write FDateEnlevementPrevue;
    Property DateEnlevementRealise : TDate read FDateEnlevementRealise write FDateEnlevementRealise;
    Property ChangeDateEnlevement : Boolean read FChangeDateEnlevement write FChangeDateEnlevement;
    Property TareTerre : Double read FTareTerre write FTareTerre;
    Property TareTerreTI : Double read FTareTerreTI write FTareTerreTI;
    Property TareCollet : Double read FTareCollet write FTareCollet;
    Property TonnageNet : Double read FTonnageNet write FTonnageNet;
    Property TonnageA16 : Double read FTonnageA16 write FTonnageA16;
    Property Richesse : Double read FRichesse write FRichesse;
		Property DeterreurUtilise : Boolean read FDeterreurUtilise write FDeterreurUtilise;
		Property IdChoixCreationSilos : LongInt read FIdChoixCreationSilos write FIdChoixCreationSilos;
	published
		{ Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : Ansistring read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : Longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : Longint read FIdObj write FIdObj;
    Property _03_IdRecord : Longint read FIdRecord write FIdRecord;
    Property _04_NomSilos : AnsiString read FNomSilos write FNomSilos;
    Property _05_DateCreationSilos : TDate read FDateCreationSilos write FDateCreationSilos;
    Property _06_IdTypeEmplacement : Longint read FIdTypeEmplacement write FIdTypeEmplacement;
    Property _08_IdTypeCouverture : Longint read FIdTypeCouverture write FIdTypeCouverture;
    Property _09_Largeur : Double read FLargeur write FLargeur;
    Property _10_DateBachage : TDate read FDateBachage write FDateBachage;
    Property _11_DateMiseDisposition : TDate read FDateMiseDisposition write FDateMiseDisposition;
    Property _12_DateEnlevementPrevue : TDate read FDateEnlevementPrevue write FDateEnlevementPrevue;
    Property _13_DateEnlevementRealise : TDate read FDateEnlevementRealise write FDateEnlevementRealise;
    Property _14_ChangeDateEnlevement : Boolean read FChangeDateEnlevement write FChangeDateEnlevement;
    Property _15_TareTerre : Double read FTareTerre write FTareTerre;
    Property _16_TareTerreTI : Double read FTareTerreTI write FTareTerreTI;
    Property _17_TareCollet : Double read FTareCollet write FTareCollet;
    Property _18_TonnageNet : Double read FTonnageNet write FTonnageNet;
    Property _19_TonnageA16 : Double read FTonnageA16 write FTonnageA16;
    Property _20_Richesse : Double read FRichesse write FRichesse;
		Property _21_DeterreurUtilise : Boolean read FDeterreurUtilise write FDeterreurUtilise;
		Property _22_IdChoixCreationSilos : LongInt read FIdChoixCreationSilos write FIdChoixCreationSilos;
    Property _30_DateDeBachage : TDate read FDateDeBachage write FDateDeBachage;

  public
    procedure Doreport (Report:TComponent); Override;
  end;

//%%%%%%%%%%%%%%%%%%            TCtnHECSilos                %%%%%%%%%%%%%%%%%%%%
  (* Classe composant *)
type
  TCtnHECSilos = class(TCustCtnHECSilos)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName:String;Override;
    function GetAliasDatabase : string; override;
  public
    function GetChildCtnClass : TCtnClass; override;
    { Déclarations publiques }
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
  end;

//%%%%%%%%%%%%%%%%%%         TMasterCtnHecSILOS             %%%%%%%%%%%%%%%%%%%%

type
   TMasterCtnHecSILOS = class(TCustomCtnInformation)
   private
     FIdentObj : AnsiString;
     FIdObjLoc : Longint;
     Procedure SetIdentObj(Value:AnsiString);
   protected
      procedure SetCreateCtnLink (value : boolean); override;
      class function GetCtnClassID : string; override;
      function GetInternalAsEdiXML : String; override;
      function GetInternalAsCSV : String; override;
   public
      constructor Create (AOwner : TComponent); override;
      class procedure SetupFieldsProperties; override;
      Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
      Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;

      function getXslDefault: String; override;
      Procedure Doreport(Report:TComponent); Override;
   published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;

   end;


{*
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%        Table PARCELLE_SILOS_DETAIL       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*}

//%%%%%%%%%%%%%%%%%%         TMasterCtnParcelleSilos            %%%%%%%%%%%%%%%%%%%%

type
   TMasterCtnParcelleSilos = class(TCustomCtnInformation)
   private
     FIdentObj : AnsiString;
     FIdObjLoc : Longint;
     FIdObj : Longint;
     Procedure SetIdentObj(Value:AnsiString);
   protected
      procedure SetCreateCtnLink (value : boolean); override;
      class function GetCtnClassID : string; override;
   public
      constructor Create (AOwner : TComponent); override;
      Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
      Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
      Property IdObj : longint read FIdObj write FIdObj;
   published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj write FIdObj;
   end;


//%%%%%%%%%%%%%%%%%         TCustCtnPARCELLE_SILOS_detail    %%%%%%%%%%%%%%%%%%%%%%%%%

type
  TCustCtnParcelleSilos_detail = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : Longint;
    FIdSilos : LongInt;
    FIdObj : LongInt;
    FIdRecord : LongInt;
    FIdentObjEx : AnsiString;
    FIdParcelle : AnsiString;
    FNomParcelle : AnsiString;
    FSurfArraches : Double;
    FIdUniteSurfArraches : LongInt;
    FDureeArrachage : Double;
    FIdUniteDureeArrachage : LongInt;
    Procedure SetIdentObj(Value:Ansistring);
    Procedure SetIdentObjex(Value:Ansistring);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : Ansistring read FIdentObj write SetIdentObj;
    Property IdObjLoc : Longint read FIdObjLoc write FIdObjLoc;
    Property IdSilos : LongInt read FIdSilos write FIdSilos;
    Property IdObj : LongInt read FIdObj write FIdObj;
    Property IdRecord : LongInt read FIdRecord write FIdRecord;
    Property Exploitation : AnsiString read FIdentobjEx write SetIdentObjEx;
    Property IdParcelle : AnsiString read FIdParcelle write FIdParcelle;
    Property NomParcelle : AnsiString read FNomParcelle write FNomParcelle;
    Property SurfArraches : Double read FSurfArraches write FSurfArraches;
    Property IdUniteSurfArraches : LongInt read FIdUniteSurfArraches write FIdUniteSurfArraches;
    Property DureeArrachage : Double read FDureeArrachage write FDureeArrachage;
    Property IdUniteDureeArrachage : LongInt read FIdUniteDureeArrachage write FIdUniteDureeArrachage;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : Ansistring read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdSilos : LongInt read FIdSilos write FIdSilos;
    Property _03_IdObj : LongInt read FIdObj write FIdObj;
    Property _04_IdRecord : LongInt read FIdRecord write FIdRecord;
    Property _05_IdentObjEx : AnsiString read FIdentobjEx write SetIdentObjEx;
    Property _06_IdParcelle : AnsiString read FIdParcelle write FIdParcelle;
    Property _07_NomParcelle : AnsiString read FNomParcelle write FNomParcelle;
    Property _08_SurfArraches : Double read FSurfArraches write FSurfArraches;
    Property _09_IdUniteSurfArraches : LongInt read FIdUniteSurfArraches write FIdUniteSurfArraches;
    Property _10_DureeArrachage : Double read FDureeArrachage write FDureeArrachage;
    Property _11_IdUniteDureeArrachage : LongInt read FIdUniteDureeArrachage write FIdUniteDureeArrachage;

  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  PUBLIC
    procedure DoReport (Report:TComponent); override;
    function GetParcelle : TCustCtnHECPAR50;
  end;


  (* Classe composant *)
type
  TCtnParcelleSilos_detail = class(TCustCtnParcelleSilos_detail)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


{$ifdef AppliHector}
{$ifndef HectorLib}
type
  TDBLookupIdParcelle = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
  end;
{$endif}
{$endif}

//------------------------------------------------------------------------------

procedure Register;

implementation

uses
  CtnConsts,
  CtnDbTools,
  IDDictios,
  Dictios,
  Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools;

//%%%%%%%%%%%%%%%%%%%         TCustCtnHECSilos           %%%%%%%%%%%%%%%%%%%%%%%

constructor TCustCtnHECSilos.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  SQLOrderByStatement := 'IDOBJ ASC';
  KeyfieldCount:=3;
end;

procedure TCustCtnHECSilos.setIdentObj(Value: AnsiString);
begin
  if not Modified then
     If Value <> FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

class procedure TCustCtnHECSilos.SetupFieldsProperties;
begin
   with FieldInfoByName ('NomSilos') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Nom du Silos';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
		 EditFormat := '';
		 Size := 20;
	 end;
   with FieldInfoByName ('DateCreationSilos') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date d''arrachage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdTypeEmplacement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Type emplacement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicRecolteChantierZoneStockage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
	 with FieldInfoByName ('IdTypeCouverture') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Type Couverture';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicConservationTypeBachage;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
   with FieldInfoByName ('Largeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Largeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('DateBachage') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date bâchage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DatedeBachage') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date débâchage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DateMiseDisposition') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date de Mise à disposition';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DateEnlevementPrevue') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date enlevement prévue';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
      with FieldInfoByName ('DateEnlevementRealise') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date Enlevement réalisée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('ChangeDateEnlevement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Changement de la date d''enlèvement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('TareTerre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Tare terre';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('TareTerreTI') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Tare terre individuelle';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('TareCollet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Tare collet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('TonnageNet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Tonnes net de betteraves ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('TonnageA16') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Tonnes de betteraves à 16°';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('Richesse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Richesse ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('DetterreurUtilise') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Utilisation d''un dettereur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
	 end;
	 with FieldInfoByName ('IdChoixCreationSilos') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Modalité du choix de création du silos';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicSilosChoixCreation;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
end;

procedure TCustCtnHECSilos.SetupChildCtnObject (Owner : TCtnObjectList);
begin
 //Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECSilos.Doreport (Report:TComponent);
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
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Date de bâchage'+Tab+DateToDateString (FDate,DateBachage));
    SAUTLIGNE;
    EcritBordure  (80);

  end;
{$endif}
end;

class function TCustCtnHECSilos.GetCtnClassID: string;
begin
  Result := '{9E94352C-A265-470F-9D15-C99F985BB218}';
end;


//%%%%%%%%%%%%%%%%%%            TCtnHECSilos                %%%%%%%%%%%%%%%%%%%%

function TCtnHECSilos.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSilos.getTableName: String;
begin
  result:='HECSILOS';
end;

function TCtnHECSilos.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSilos;
end;

procedure TCtnHECSilos.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnParcelleSilos_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.SortDetailBy(stIdObj);
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


//%%%%%%%%%%%%%%%%%%         TMasterCtnHecSILOS             %%%%%%%%%%%%%%%%%%%%

constructor TMasterCtnHecSILOS.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2; //IdentObj,IdObjLoc
end;


procedure TMasterCtnHecSILOS.SetIdentObj(Value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;


class procedure TMasterCtnHecSILOS.SetupFieldsProperties;
begin
end;


class function TMasterCtnHecSILOS.GetCtnClassID: string;
begin
  Result := '{0BBAFC91-0556-4359-AEB8-82350E8E9B1E}';//  /TODO ctrl - alt - G?
end;


procedure TMasterCtnHecSILOS.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSILOS.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


function TMasterCtnHecSILOS.GetInternalAsCSV: String;
var
  i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;


function TMasterCtnHecSILOS.GetInternalAsEdiXML: String;
begin
	result := '';
end;


procedure TMasterCtnHecSILOS.Doreport(Report: TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHECSilos then
     CtnMasterSource.DoReport (Report);
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (9,TkLeft);
      InsertTab (13,TkLeft);
      InsertTab (14.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    SAUTLIGNE;
    Ecrit ('Récolte des Silos');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;


function TMasterCtnHecSILOS.getXslDefault: String;
begin
    result := '<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
             '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
             '<xsl:template match="/">' +
             '<div class="CtnInformation">' +
             '<h3>Ennemis</h3>'+
             '<table border="1" style="border-collapse:collapse;">' +
             '<xsl:for-each select="interchange/element_observe">' +
             '<tr>' +
             '<xsl:if test="position() mod 2 = 0">' +
             '<xsl:attribute name="class">even</xsl:attribute>' +
             '</xsl:if>' +
             '<xsl:if test="position() mod 2 = 1">' +
             '<xsl:attribute name="class">odd</xsl:attribute>' +
             '</xsl:if>' +
             '<td>' +
             '<xsl:value-of select="libelle"/>' +
             '</td>' +
             '<td>' +
             '<xsl:value-of select="valeur"/>' +
             '</td>' +
             '</tr>' +
             '</xsl:for-each>' +
             '</table>' +
             '</div>' +
             '</xsl:template>' +
             '</xsl:stylesheet>';
end;


//%%%%%%%%%%%%%%%%%%          TMasterCtnParcelleSilos           %%%%%%%%%%%%%%%%%%%%
constructor TMasterCtnParcelleSilos.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3; //IdentObj,IdObjLoc,Idobj
end;

procedure TMasterCtnParcelleSilos.SetIdentObj(Value: AnsiString);
begin
   if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class function TMasterCtnParcelleSilos.GetCtnClassID: string;
begin
    Result := '{0BBAFC91-0556-4359-AEB8-82350E8E9B1E}';//  /TODO ctrl - alt - G?
end;

procedure TMasterCtnParcelleSilos.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnParcelleSilos_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

//%%%%%%%%%%%%%%%%%         TCustCtnPARCELLE_SILOS_detail   %%%%%%%%%%%%%%%%%%%%%%%%%

constructor TCustCtnParcelleSilos_detail.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  SQLOrderByStatement := 'IDOBJ ASC';
  KeyFieldCount:=4;
end;

procedure TCustCtnParcelleSilos_detail.SetIdentObj(Value: Ansistring);
begin
  if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnParcelleSilos_detail.SetIdentObjex(Value: Ansistring);
begin
  if not Modified then
     if FIdentObjex <> value then Modified := true;
  FIdentObjex := value;
end;

class procedure TCustCtnParcelleSilos_detail.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentobjEx') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('NomParcelle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Nom de la parcelle';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size :=40;
   end;
   with FieldInfoByName ('Surfarraches') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Surface arrachés';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUniteSurfarraches') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité surface arrachés';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DureeArrachage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Durée d''arrachage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUniteDureeArrachage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité durée d''arrachage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnParcelleSilos_detail.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  //Idobj := Owner.CreateNewIdObject(nil);
end;


function TCustCtnParcelleSilos_detail.GetParcelle : TCustCtnHecPar50;
var
  i : integer;
  s : AnsiString;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    s := CtnObjectNodes [i].CtnMasterFields;
    s := StripChar (S,';');
    if AnsiCompareText(s,'idparcelle') = 0 then
       begin
         Result := CtnObjectNodes [i] as TCustCtnHECPAR50;
         Break;
       end;
  end;
end;

procedure TCustCtnParcelleSilos_detail.DoReport (Report:TComponent);
begin
  with Report AS TAfficheur,Dictionnaires do
  begin
    Ecrit ('Détail Récolte');
  end;
end;

class function TCustCtnParcelleSilos_detail.GetCtnClassID: string;
begin
  Result := '{3153F76A-C499-41BC-9008-099A8A95CF40}';
end;

function TCustCtnParcelleSilos_detail.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
    Result := stAliasHector_Base;
end;

function TCustCtnParcelleSilos_detail.GetTableName: String;
begin
  Result:='HECSILOS_PAR_DETAIL';
end;



//%%%%%%%%%%%%%%%%%         TCtnPARCELLE_SILOS_detail        %%%%%%%%%%%%%%%%%%%%%%%%%

function TCtnParcelleSilos_detail.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnParcelleSilos_detail;
end;


procedure TCtnParcelleSilos_detail.SetCreateCtnLink (value : boolean);
var
  A : TCustomCtnObject;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       A := TCtnHECPAR50.CreateWithDataset (self);
       A.CtnMasterFields := 'IDENTOBJPAR';
       A.CreateCtnLink := true;
       InsertNode (A);
     end;
  inherited SetCreateCtnLink (value);
end;

//%%%%%%%%%%%%%%%%%         Lookup        %%%%%%%%%%%%%%%%%%%%%%%%%
{$ifdef AppliHector}
{$ifndef HectorLib}
procedure TDBLookupIdParcelle.DropDown;
begin
  Keyfield := 'Nom';
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    Listfield := 'IdentobjPar:10;Annee:6;Nom:20;Commune:20;Surface:10';
    DropdownRows := 70;
    EnableAddItem := false;
    EnableSearch := false;
    if ShowModal = mrOk then
       begin
       self.datasource.dataset.fieldByName('idparcelle').AsString := LkupDataset.fieldbyname('identobjpar').AsString;
       end;
  finally
    freeForm;
  end;
end;


function TDBLookupIdParcelle.SQLSearch(const ATableName, AliasTable: String): String;
begin
   Result :=  'select par.* from hecpar50 par where par.identobjex='+self.datasource.dataset.fieldByName('identobjex').AsString+' order by par.annee desc,par.nom';
end;
{$endif}
{$endif}


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECSilos,TCtnParcelleSilos_detail,TMasterCtnHecSILOS,TMasterCtnParcelleSilos]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECSilos,TCtnHECSilos,TMasterCtnHecSILOS,TMasterCtnParcelleSilos,TCustCtnParcelleSilos_detail,TCtnParcelleSilos_detail]);
    RegisterInformationForm (IdInfoSilos,nil,tfPetit,'',TMasterCtnHecSILOS);
    RegisterInformationForm (IdInfoSilos,nil,tfPetit,'',TMasterCtnParcelleSilos);
    {$ifdef AppliHector}
    {$ifndef HectorLib}
    RegisterCtnPropertyEditor('TCtnParcelleSilos_detail','NomParcelle',TDBLookupIdParcelle);
    RegisterCtnPropertyEditor('TCustCtnParcelleSilos_detail','NomParcelle',TDBLookupIdParcelle);
    {$endif}
    {$endif}
  except
  end;


finalization
  UnRegisterInformationForm (IdInfoSilos);
end.
