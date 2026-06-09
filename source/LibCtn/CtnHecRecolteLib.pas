{ 15/04/2014 17:14:29 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 14/05/2013 20:24:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 22/08/2011 22:05:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.128)  }
{ 21/08/2011 17:48:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
unit CtnHecRecolteLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)

//%%%%%%%%%%%%%%%%%%%          TCustCtnHECRecolte           %%%%%%%%%%%%%%%%%%%%%%%

type
  TCustCtnHECRecolte = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FDateRecolte : TDate;
    FIdTypeChantier : longint;
    FIdChantierModeArrachage : longint;
    FRdtRacine : double;
    FRdtA16: double;
    FTareTerre : Double;
    FTareCollet: Double;
    FRichesseSucre: Double;

    procedure setIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : Ansistring read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property IdTypeChantier : longint read FIdTypeChantier write FIdTypeChantier;
    Property IdChantierModeArrachage : LongInt read FIdChantierModeArrachage write FIdChantierModeArrachage;
    Property RdtRacine : double read FRdtRacine write FRdtRacine;
    Property RdtA16 : double read FRdtA16 write FRdtA16;
    Property TareTerre : double read FTareTerre write FTareTerre;
    Property TareCollet : double read FTareCollet write FTareCollet;
    Property RichesseSucre: double read FRichesseSucre write FRichesseSucre;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : Ansistring read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property _04_IdTypeChantier : longint read FIdTypeChantier write FIdTypeChantier;
    Property _05_IdChantierModeArrachage : longint read FIdChantierModeArrachage write FIdChantierModeArrachage;
    Property _06_RdtRacine : double read FRdtRacine write FRdtRacine;
    Property _07_RdtA16 : double read FRdtA16 write FRdtA16;
    Property _08_TareTerre : double read FTareTerre write FTareTerre;
    Property _09_TareCollet : double read FTareCollet write FTareCollet;
    Property _10_RichesseSucre: double read FRichesseSucre write FRichesseSucre;
  public
    procedure Doreport (Report:TComponent); Override;
  end;

//%%%%%%%%%%%%%%%%%%%          TCtnHECRecolte           %%%%%%%%%%%%%%%%%%%%%%%

  (* Classe composant *)
type
  TCtnHECRecolte = class(TCustCtnHECRecolte)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName:String;Override;
    function GetAliasDatabase : string; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
  end;


//%%%%%%%%%%%%%%%%%%%         TMasterCtnHECRecolte         %%%%%%%%%%%%%%%%%%%%%%%

type
   TMasterCtnHECRecolte = class(TCustomCtnInformation)
   private
     FIdentObj : AnsiString;
     FIdObjLoc : longint;
     Procedure SetIdentObj(Value:AnsiString);
   protected
      procedure SetCreateCtnLink (value : boolean); override;
      class function GetCtnClassID : string; override;
      function GetInternalAsEdiXML : String; override;
      function GetInternalAsCSV : String; override;
   public
      constructor Create (AOwner : TComponent); override;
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

//%%%%%%%%%%%%%%%%%%%          TCustCtnHECRecolte_detail          %%%%%%%%%%%%%%%%%%%%%%%

type
  TCustCtnHECRecolte_detail = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : ansistring;
    FIdObjLoc : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FIdTypeMaterielRecolte : longint;
		FIdMaterielRecolte: longint;
		FIdOrigineMaterielRecolte: longint;
    Procedure SetIdentObj(Value:Ansistring);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : Ansistring read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypeMaterielRecolte : longint read FIdTypeMaterielRecolte write FIdTypeMaterielRecolte;
		Property IdMaterielRecolte : longint read FIdMaterielRecolte write FIdMaterielRecolte;
		Property IdOrigineMaterielRecolte : longint read FIdOrigineMaterielRecolte write FIdOrigineMaterielRecolte;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : Ansistring read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdTypeMaterielRecolte : longint read FIdTypeMaterielRecolte write FIdTypeMaterielRecolte;
		Property _05_IdMaterielRecolte : longint read FIdMaterielRecolte write FIdMaterielRecolte;
		Property _06_IdOrigineMaterielRecolte : longint read FIdOrigineMaterielRecolte write FIdOrigineMaterielRecolte;
	public
    procedure DoReport (Report:TComponent); override;
  end;

//%%%%%%%%%%%%%%%%%%%          TCtnHECRecolte_detail           %%%%%%%%%%%%%%%%%%%%%%%

  (* Classe composant *)
type
  TCtnHECRecolte_detail = class(TCustCtnHECRecolte_detail)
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
  CtnConsts,CtnDbTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools;


constructor TCustCtnHECRecolte.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyfieldCount:=2; //IdentObj,IdObjLoc
end;


procedure TCustCtnHECRecolte.setIdentObj(Value: AnsiString);
begin
  if not Modified then
     If Value <> FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

class procedure TCustCtnHECRecolte.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateRecolte') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date Récolte';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
	 with FieldInfoByName ('IdTypeChantier') do   //n'est plus utiliser tarnferer vers RECOLTE_DETAIL
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de Chantier';
     EditMask := '';
		 Visible := false;
		 Dictionary := diDicvide;    // dictionnaire à changer pour rendre cohérent avec hecout50
     ChildLinkDictionary := '';
		 DisplayFormat := '';
     EditFormat := '';
   end;
	 with FieldInfoByName ('IdChantierModeArrachage') do   //n'est plus utiliser tarnferer vers RECOLTE_DETAIL
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 30;
		 DisplayLabel := 'Mode d''arrachage';
		 EditMask := '';
		 Visible := false;
		 Dictionary := diDicOrigineMateriel  ;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
   with FieldInfoByName ('RdtRacine') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rendement Racine';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('RdtA16') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rendement racine à 16°';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('TareTerre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Tare Terre';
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
     DisplayLabel := 'Tare Collet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;
   with FieldInfoByName ('RichesseSucre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Teneur en sucre';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 9;
   end;

end;


procedure TCustCtnHECRecolte.Doreport (Report:TComponent);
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

    Ecrit ('Date de récolte'+Tab+DateToDateString (FDate,DateRecolte));
    SAUTLIGNE;
    EcritBordure  (80);

  end;
{$endif}
end;

class function TCustCtnHECRecolte.GetCtnClassID: string;
begin
  Result := '{9E94352C-A265-470F-9D15-C99F985BB218}';
end;

function TCtnHECRecolte.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECRecolte.getTableName: String;
begin
  result:='HECRECOLTE';
end;

function TCtnHECRecolte.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRecolte;
end;

procedure TCtnHecRecolte.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecRecolte_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.SortDetailBy(stIdObj);
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


constructor TMasterCtnHecRecolte.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2; //IdentObj,IdObjLoc
end;


class function TMasterCtnHecRecolte.GetCtnClassID: string;
begin
  Result := '{0BBAFC91-0556-4359-AEB8-82350E8E9B1E}';//  /TODO ctrl - alt - G?
end;


function TMasterCtnHecRecolte.GetInternalAsCSV: String;
var
  i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;


function TMasterCtnHecRecolte.GetInternalAsEdiXML: String;
begin
	result := '';
end;


procedure TMasterCtnHecRecolte.Doreport(Report: TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHECRecolte then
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
    Ecrit ('Récolte');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;


function TMasterCtnHecRecolte.getXslDefault: String;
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


procedure TMasterCtnHecRecolte.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecRecolte.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := True;
     end;
  inherited SetCreateCtnLink (value);
end;


procedure TMasterCtnHecRecolte.SetIdentObj(Value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;

//%%%%%%%%%%%%%%%%%%         TCustCtnHECRecolte_detail           %%%%%%%%%%%%%%%%%%%%

constructor TCustCtnHECRecolte_detail.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  SQLOrderByStatement := 'IDOBJ ASC';
  KeyFieldCount:=3; //IdentObj,IdObjLoc,IdRecolte
end;


procedure TCustCtnHECRecolte_detail.SetIdentObj(Value: Ansistring);
begin
  if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECRecolte_detail.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdTypeMaterielRecolte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de Matériel de Récolte';
		 EditMask := '';
     Visible := true;
		 Dictionary := diDicTypeEngin;
     ChildLinkDictionary := 'IdMaterielRecolte';
     DisplayFormat := '';
     EditFormat := '';
	 end;
   with FieldInfoByName ('IdMaterielRecolte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Matériel de Récolte';
     EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
	 end;
		 with FieldInfoByName ('IdOrigineMaterielRecolte') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 30;
		 DisplayLabel := 'Mode d''arrachage';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicOrigineMateriel  ;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
end;


procedure TCustCtnHECRecolte_detail.DoReport (Report:TComponent);
begin
  with Report AS TAfficheur,Dictionnaires do
  begin
    Ecrit ('Détail Récolte');
  end;
end;

class function TCustCtnHECRecolte_detail.GetCtnClassID: string;
begin
  Result := '{3153F76A-C499-41BC-9008-099A8A95CF40}';
end;

function TCtnHECRecolte_detail.GetaliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECRecolte_detail.GetTableName: String;
begin
  Result:='HECRECOLTE_DETAIL';
end;

function TCtnHECRecolte_detail.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRecolte_Detail;
end;




procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECRecolte,TMasterCtnHecRecolte,TCtnHECRecolte_detail]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECRecolte,TCtnHECRecolte,TMasterCtnHecRecolte,TCtnHECRecolte_detail,TCustCtnHECRecolte_detail]);
  except
  end;

  RegisterInformationForm (IDInfoRecolte,nil,tfPetit,'',TMasterCtnHecRecolte);
finalization
  UnRegisterInformationForm (IDInfoRecolte);
end.
