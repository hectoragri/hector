{ 10/07/2014 11:09:02 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 10/07/2014 09:18:03 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 05/06/2012 22:29:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:56:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:16:21 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecEnn50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows,
  Messages,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  Informations,
{$ifdef usewptools}
  WPToolsInterface,
{$endif}
{$else}
{$endif}
  SysUtils,
  Classes,
  DB,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
{$ifndef Android}
  TCustCtnHECENN50 = class(TCustomCtnInformation)
{$else}
  TCustCtnHECENN50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdTraitement : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdTypeEnnemi : longint;
    FIdEnnemi : longint;
    FIdStade : longint;
    FInfestation : Double;
    FIdUnite : longint;
    FDATEREALISATION : TDATE;
    procedure SetIdentObj (Value:String);
  protected
{$ifndef Android}
    function GetInternalAsEdiXML : String; override;
    function GetInternalAsCSV : String; override;
{$else}
{$endif}
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property IdTypeEnnemi : longint read FIdTypeEnnemi write FIdTypeEnnemi;
    Property IdEnnemi : longint read FIdEnnemi write FIdEnnemi;
    Property IdStade : longint read FIdStade write FIdStade;
    Property Infestation : Double read FInfestation write FInfestation;
    Property IdUnite : longint read FIdUnite write FIdUnite;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : String read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property _03_IdObj : word read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _06_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _07_IdTypeEnnemi : longint read FIdTypeEnnemi write FIdTypeEnnemi;
    Property _08_IdEnnemi : longint read FIdEnnemi write FIdEnnemi;
    Property _09_IdStade : longint read FIdStade write FIdStade;
    Property _10_Infestation : Double read FInfestation write FInfestation;
    Property _11_IdUnite : longint read FIdUnite write FIdUnite;
  protected
    { Déclarations protégées }
    function GetTableName: String; override;
    function GetAliasDatabase: String; override;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECENN50 = class(TCustCtnHECENN50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
  CtnConsts,
{$ifndef Android}
  CtnDBTools,
  CtnSysTools,
  CtnHECLOC50Lib,
{$else}
{$endif}
  IDDictios,
  Dictios,
  Constantes;


constructor TCustCtnHECENN50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdOrdre;
  SQLOrderByStatement := 'IDORDRE ASC';
  KeyFieldCount:=4;
end;

class procedure TCustCtnHECENN50.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date Réalisation ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdTypeEnnemi') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Ennemi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeEnnemi;
     ChildLinkDictionary := 'IdEnnemi';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEnnemi') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom Ennemi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicAdventices; // sous dictionnaire du type type ennemi
     ChildLinkDictionary := 'IdStade';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStade') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
		 DisplayLabel := 'Stade de l''ennemi';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicStadesEnnemi;  // sous dictionnaire d'ennemi
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
     EditFormat := '';
     ChildLinkUnit := 'idunite';  // affecte la valeur de l'unité à l'attribut idunite
	 end;
	 with FieldInfoByName ('Infestation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Infestation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
	 end;
	 with FieldInfoByName ('IdUnite') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Unité';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicUniteMesure;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
end;

{$ifndef Android}
function TCustCtnHECENN50.GetInternalAsEdiXML : String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;

  //var pr reordonnancement
  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm, fUnite: AnsiString;
begin
	result := '';
  fUnite := '';
  attr := AttributeByName('IdEnnemi');
  fIdElmObserve := TagStr('id_element_observe', Attr.AsString);
  fLib := TagStr('libelle', Attr.AsDictioItem);
  fLibCourt := TagStr('libelle_court', Attr.AsDictioItemReduit);
  attr := self.AttributeByName('idUnite');
  if attr.AsInteger <> 0 then
	  fUnite := ' '+attr.AsDictioItem;

  result := TagStr('dateRealisation',AttributeByName('dateRealisation').AsString)+
            fLib + fLibCourt +
            TagStr('valeur', AttributeByName('Infestation').AsString + fUnite )+
            fIdElmObserve;
  result :=  TagStr('element_observe', result);
end;

function TCustCtnHECENN50.GetInternalAsCSV : String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;
  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm :AnsiString;
begin
	result := '';
  for I := 0 to self.AttributesCount-1 do
  begin
    attr := attributes[I];
  	specific := false;
    if attr.Name = 'Infestation' then
    begin
      fvaleur := Attr.AsString;
    end;
    if attr.Name = 'IdEnnemi' then
    begin
      fLibCourt := Attr.AsDictioItem;
    end;
  end;
  result := fLibCourt +':'+ fvaleur + ';';
end;
{$else}
{$endif}

procedure TCustCtnHECENN50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;

begin
//  Idobj := Owner.CreateNewIdObject(nil);
  if owner <> nil then
     o := Owner.LastObject;
  if o<> nil then
     begin
       DateRealisation := TCustCtnHecEnn50(o).DateRealisation;
       IdTypeEnnemi := TCustCtnHecEnn50(o).IdTypeEnnemi;
     end;
end;

 procedure TCustCtnHECENN50.DoReport(report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
  Ligne      : AnsiString;
{$endif}

begin
{$ifdef UseWpTools}
  with (Report as TAfficheur),Dictionnaires do
  begin

    Ecrit(
          AttributeByName('dateRealisation').AsString+tab+
          AttributeByName('idtypeennemi').asdictioitem+tab+
          AttributeByName('idennemi').asdictioitem+tab+
          AttributeByName('idstade').asdictioitem+tab+
          ValeurForm (2,Infestation)+TAB+
          AttributeByName('idunite').asdictioitem
    );

   (*
    Ecrit (IDToLibelle (IDDic[DidicTypeEnnemi],IDTypeEnnemi,Self.AliasDatabase)+TAB+
           IDToLibelle (IdToIdSousDictio(IDDic[DidicTypeEnnemi],IDTypeEnnemi,Self.AliasDatabase),IDEnnemi,Self.AliasDatabase)+TAB+

           IDToLibelle (IdToIdSousDictio(IDDic[DidicEnnemi],IDEnnemi,Self.AliasDatabase),IDstade,Self.AliasDatabase)+TAB+
//           IDToLibelle (IDDic[didicStadesAdventices],IDStade,Self.AliasDatabase)+TAB+
           ValeurForm (2,Infestation)+TAB+
           IDToLibelle (IDDic[DidicUniteMesure],IDUnite,Self.AliasDatabase)); *)

  end;
{$endif}
end;

function TCustCtnHECENN50.GetTableName: String;
begin
  Result:='HECENN50';
end;

function TCustCtnHECENN50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class function TCustCtnHECENN50.GetCtnClassID: string;
begin
  Result :='{EBD3A168-ED4B-472C-B502-518C9A9FD91B}';
end;

function TCtnHECENN50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECENN50;
end;

procedure TCustCtnHECENN50.SetIdentObj(Value: String);
begin
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECENN50]);
end;



Initialization
  try
    RegisterClasses([TCustCtnHECENN50,TCtnHECENN50]);
{$ifndef Android}
    RegisterInformationClass ([TCtnHECENN50]);
{$else}
{$endif}
  except
  end;
end.
