{ 29/10/2016 14:55:24 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 23/09/2016 18:15:32 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/05/2014 15:36:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 09/01/2004 17:32:47 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 09/01/2004 17:02:33 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit CtnHecGeo50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
  DbCtrls,
  StdCtrls,
  CtnDBCtrls,CtnLkupCommune,
{$endif}
  Constantes,Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECGEO50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDRECORD : longint;
    FNOM : AnsiString;
    FParcelle : AnsiString;
    FIdentObjParc : AnsiString;
    FAltitude : longint;
    FLongitude : double;
    FLatitude : double;
    fZoom : integer;
    FCommune : AnsiString;
    FCodeInsee : AnsiString;
    procedure SetIdentobj (value : AnsiString);
    procedure SetLatitude (value : double);
    procedure SetLongitude (value : double);
    procedure SetAltitude (value : longint);
    procedure SetZoom (value : longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property NOM : AnsiString read FNOM write FNOM;
    Property IdentObjParc : AnsiString read FIdentObjParc write FIdentObjParc;
    Property Parcelle : AnsiString read FParcelle write FParcelle;
    Property Altitude : longint read FAltitude write setAltitude;
    Property Longitude : double read FLongitude write setLongitude;
    Property Latitude : double read FLatitude write setLatitude;
    Property Zoom : longint read FZoom write setZoom;
    Property Commune : AnsiString read FCommune write FCommune;
    Property CodeInsee : AnsiString read FCodeInsee write FCodeInsee;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _01_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _02_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_NOM : AnsiString read FNOM write FNOM;
    Property _05_IdentObjParc : AnsiString read FIdentObjParc write FIdentObjParc;
    Property _06_Parcelle : AnsiString read FParcelle write FParcelle;
    Property _07_Altitude : longint read FAltitude write FAltitude;
    Property _08_Longitude : double read FLongitude write FLongitude;
    Property _09_Latitude : double read FLatitude write FLatitude;
    Property _10_Zoom : longint read FZoom write setZoom;
    Property _12_Commune : AnsiString read FCommune write FCommune;
    Property _14_CodeInsee : AnsiString read FCodeInsee write FCodeInsee;
  public
      function GetGoogleMapUrl  (aWidth,aHeight : integer) : AnsiString;
  end;


  (* Classe composant *)
type
  TCtnHECGEO50 = class(TCustCtnHECGEO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
   function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
  end;

type
  TCustCtnHECDEO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FIDProjection : longint;
    FAltitude : double;
    FLongitude : double;
    FLatitude : double;
    FLambertX : double;
    FLambertY : double;
    procedure SetIdentobj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDProjection : longint read FIDProjection write FIDProjection;
    Property Lambertx : double read FLambertx write FLambertx;
    Property Lamberty : double read FLamberty write FLamberty;
    Property Altitude : double read FAltitude write FAltitude;
    Property Longitude : double read FLongitude write FLongitude;
    Property Latitude : double read FLatitude write Flatitude;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property _02_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _08_IDProjection : longint read FIDProjection write FIDProjection;
    Property _10_Lambertx : double read FLambertx write FLambertx;
    Property _11_Lamberty : double read FLamberty write FLamberty;
    Property _12_Altitude : double read FAltitude write FAltitude;
    Property _13_Longitude : double read FLongitude write FLongitude;
    Property _14_Latitude : double read FLatitude write Flatitude;
  end;


  (* Classe composant *)
type
  TCtnHECDEO50 = class(TCustCtnHECDEO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
   function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
  end;

{$ifdef AppliHector}
type
  TDBCtnLookupParcelle = class(TDBCtnLookupComboBox)
  public
    function InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean; override;
  end;

{$ifdef AppliHector}
type
  TDBLookupCommuneGEO = class(TDBCustomLookupCommune)
  protected
    procedure DropDown; override;
  end;
{$endif}
{$endif}

procedure Register;

implementation

uses
  CtnSysTools,Ctnconsts,IDDictios,CtnDBTools;

constructor TCustCtnHECGEO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TCustCtnHECGEO50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('Parcelle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Parcelle';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=40;
   end;
   with FieldInfoByName ('IdentObjParc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Parcelle';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Altitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Altitude du lieu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('longitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Longitude du lieu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 12;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('latitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Latitude du lieu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 12;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Commune') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 30;
     DisplayLabel := 'Commune';
     Visible := true;
     Size :=30;
   end;
   with FieldInfoByName ('CodeInsee') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 30;
     DisplayLabel := 'Code insee';
     Visible := false;
     Size :=5;
   end;
end;

class function TCustCtnHECGEO50.GetCtnClassID: string;
begin
  Result := '{5116C22A-84D5-4924-8741-F1EFD8731392}';
end;

function TCustCtnHECGEO50.GetGoogleMapUrl (aWidth,aHeight : integer) : AnsiString;
var
  f : TFormatSettings;

begin
  f.DecimalSeparator := '.';
  Result := 'http://www.itbfr.org/apps/hector/googlemap.asp?adresse='+
      HtmlEncode(ReplaceStrStr(fCommune,'''',' '));
  if fCodeInsee<> '' then
     Result := Result+','+ fCodeInsee;
  Result:= result+
       '&lat='+floattostr(Latitude)+
       '&long='+floattostr(Longitude)+
       '&width='+inttostr(aWidth-50)+
       '&height='+intToStr(aHeight-40)+
       '&zoom='+IntToStr(zoom);

end;

procedure TCustCtnHECGEO50.SetZoom(value: Integer);
begin
  if Value <> FZoom then Modified := true;
  FZoom := value;
end;

procedure TCustCtnHECGEO50.SetAltitude(value: longint);
begin
  if Value <> FAltitude then Modified := true;
  FAltitude := value;
end;

procedure TCustCtnHECGEO50.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentobj := value;
end;

procedure TCustCtnHECGEO50.SetLatitude(value: double);
begin
  if Value <> FLatitude then Modified := true;
  FLatitude := value;
end;

procedure TCustCtnHECGEO50.SetLongitude(value: double);
begin
  if Value <> FLongitude then Modified := true;
  FLongitude := value;
end;

function TCtnHECGEO50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECGEO50.GetTableName: String;
begin
   result:='HECGEO50';
end;

function TCtnHECGEO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECGEO50;
end;

{$ifdef AppliHector}
function TDBCtnLookupParcelle.InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean;
var
  Ctn : TCustomCtnObject;

begin
  Ctn := ACtnObject.CtnObjectByName('IAR');
//  Ctn := ACtnObject.CtnObjectByName('BIB');
  Result:= inherited InitCtnDataset (Ctn);
  if Result then
     begin
       Dataset.Active := true;
       ListSource := ListDatasource;
       KeyField := 'Nom';
       Listfield := 'Nom;Annee';
       Color := clYellow;
       DropDownWidth := 350;
       DropdownRows := 20;
       DropDownAlign := daRight;
     end;
end;
{$endif}

constructor TCustCtnHECDEO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
end;

procedure TCustCtnHECDEO50.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentobj := value;
end;

class procedure TCustCtnHECDEO50.SetupFieldsProperties;
begin
   with FieldInfoByName ('idprojection') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de projection';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('lambertx') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Coordonnée lambert X';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('lamberty') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Coordonnée lambert Y';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Altitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Altitude du lieu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     precision := 12;
   end;
   with FieldInfoByName ('longitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Longitude du point';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     precision := 12;
   end;
   with FieldInfoByName ('latitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Latitude du point';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

function TCtnHECDEO50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDEO50.GetTableName: String;
begin
   result:='HECMEO50';
end;

function TCtnHECDEO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDEO50;
end;

{$ifdef AppliHector}
procedure TDBLookupCommuneGEO.DropDown;
begin
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'CodeInsee:8;codepostal:8;nom';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;
    AndSearch :=true;
    ReadOnly := false;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue;
        self.SelectAll;
*)
        self.datasource.dataset.fieldByName('codeinsee').AsString := LkupDataset.fieldbyname('codeinsee').AsString;
        self.datasource.dataset.fieldByName('commune').AsString := LkupDataset.fieldbyname('nom').AsString;
       end;
  finally
    freeForm;
  end;
end;


 {$endif}


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECGEO50,TCtnHECDEO50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECGEO50,TCtnHECGEO50,TCustCtnHECDEO50,TCtnHECDEO50]);
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECGEO50','Parcelle',TDBCtnLookupParcelle);
    RegisterCtnPropertyEditor('TCtnHECGeo50','Commune',TDBLookupCommuneGEO);
    RegisterCtnPropertyEditor('TCtnHECGeo50','Codeinsee',TDBLookupCommuneGEO);
{$endif}
  except
  end;
  RegisterInformationForm (IDInfoGeoReferencement,nil,tfPetit,'',TCtnHecGEO50);
finalization
  UnRegisterInformationForm (IDInfoGeoReferencement);
end.
