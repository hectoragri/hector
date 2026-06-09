{ 21/12/2015 23:08:09 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 17/01/2011 23:08:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 01/12/2004 18:14:37 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/10/2003 18:58:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11/04/2003 16:22:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include Directives.pas}
unit CtnHecTob_VARPubLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECTOB_VARPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    procedure SetIDPUBLICATION (Value : longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
  public
    procedure DoReport (Report:TComponent); override;
 end;

  TCustCtnHECTOB_VARPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDVARIETE : AnsiString;
    FIDRECORD : longint;
    FIDELEMENT : longint;
    FORDRETIRAGE : longint;
    fPublic : boolean;
    procedure SetIDPUBLICATION (Value : longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property IDVARIETE : AnsiString read FIDVARIETE write FIDVARIETE;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDELEMENT : longint read FIDELEMENT write FIDELEMENT;
    Property ORDRETIRAGE : longint read FORDRETIRAGE write FORDRETIRAGE;
    property VarPublic : boolean read fPublic write fPublic;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property _01_IDVARIETE : AnsiString read FIDVARIETE write FIDVARIETE;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _07_IDELEMENT : longint read FIDELEMENT write FIDELEMENT;
    Property _08_ORDRETIRAGE : longint read FORDRETIRAGE write FORDRETIRAGE;
    property _10_Public : boolean read fPublic write fPublic;
  public
    procedure DoReport (Report:TComponent); override;
    function IsConseillee (Campagne : integer) : boolean;
    function IsCommercialisee (Campagne : integer) : boolean;
  end;


  (* Classe composant *)
type
  TCtnHECTOB_VARPUB = class(TCustCtnHECTOB_VARPUB)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetTablePrefix : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
   property CtnMasterFields;
  end;

type
  TCustCtnHECTOB_GRAPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDVARIETE : AnsiString;
    FIDGROUPEDONNEE : longint;
    FIDRECORD : longint;
    FIDTYPEGRAPHIQUE : longint;
//    FIMAGE : TCtnBlobField;
    FImage : TCtnImageField;
    FTAILLEIMAGE : longint;
    FFORMATIMAGE : AnsiString;
    FNOM : AnsiString;
    FLibelle : AnsiString;
    FTITRE : AnsiString;
    FIDRECORDDONX : integer;
    FIDRECORDDONY : integer;
    FInverseX : boolean;
    FInverseY : boolean;
    FIDRECORDGroupeDON : integer;
    FMAXAxeX : double;
    FMAXAxeY : double;
    FMinAxeX : double;
    FMinAxeY : double;
    FCouleurFond : integer;
    FCouleurMarge : integer;
    FPublicInternet : boolean;
    procedure SetIDPUBLICATION (Value : longint);
    procedure SetIDRECORDDONX (Value : longint);
    procedure SetIDRECORDDONY (Value : longint);
    procedure SetIDRECORDGroupeDON (Value : longint);
    procedure SetINVERSEX (Value : boolean);
    procedure SetINVERSEY (Value : boolean);
    procedure SetNom (Value : AnsiString);
    procedure SetLibelle (Value : AnsiString);
    procedure SetTitre (Value : AnsiString);
    procedure SetPublicInternet (Value : boolean);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property IDVARIETE : AnsiString read FIDVARIETE write FIDVARIETE;
    Property IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDTYPEGRAPHIQUE : longint read FIDTYPEGRAPHIQUE write FIDTYPEGRAPHIQUE;
    Property IMAGE : TCtnImageField read FIMAGE write FIMAGE;
    property TAILLEIMAGE : longint read FTAILLEIMAGE write FTAILLEIMAGE;
    property FORMATIMAGE : AnsiString read FFORMATIMAGE write FFORMATIMAGE;
    property NOM : AnsiString read FNOM write SetNOM;
    property Libelle : AnsiString read FLibelle write SetLibelle;
    property TITRE : AnsiString read FTITRE write SetTITRE;
    property IDRecordGroupeDon : longint read FIDRECORDGroupeDON write SetIDRECORDGroupeDON;
    property IDRecordDonX : longint read FIDRECORDDONX write SetIDRECORDDONX;
    property IDRecordDonY : longint read FIDRECORDDONY write SetIDRECORDDONY;
    property InverseX : boolean read FInverseX write SetInverseX;
    property InverseY : boolean read FInverseY write SetInverseY;
    property MaxAxeX : double read FMaxAxeX write FMaxAxeX;
    property MaxAxeY : double read FMaxAxeY write FMaxAxeY;
    property MinAxeX : double read FMinAxeX write FMinAxeX;
    property MinAxeY : double read FMinAxeY write FMinAxeY;
    property CouleurFond : integer read FCouleurFond write FCouleurFond;
    property CouleurMarge : integer read FCouleurMarge write FCouleurMarge;
    property PublicInternet : boolean read FPublicInternet write SetPublicInternet;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property _01_IDVARIETE : AnsiString read FIDVARIETE write FIDVARIETE;
    Property _02_IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDTYPEGRAPHIQUE : longint read FIDTYPEGRAPHIQUE write FIDTYPEGRAPHIQUE;
    Property _05_IMAGE : TCtnImageField read FIMAGE write FIMAGE;
    property _06_TAILLEIMAGE : longint read FTAILLEIMAGE write FTAILLEIMAGE;
    property _07_FORMATIMAGE : AnsiString read FFORMATIMAGE write FFORMATIMAGE;
    property _08_NOM : AnsiString read FNOM write SetNOM;
    property _09_Libelle : AnsiString read FLibelle write SetLibelle;
    property _10_IDRecordDonX : longint read FIDRECORDDONX write SetIDRECORDDONX;
    property _11_IDRecordDonY : longint read FIDRECORDDONY write SetIDRECORDDONY;
    property _12_InverseX : boolean read FInverseX write SetInverseX;
    property _13_InverseY : boolean read FInverseY write SetInverseY;
    property _14_IDRecordGroupeDon : longint read FIDRECORDGroupeDON write SetIDRECORDGroupeDON;
    property _15_MaxAxeX : double read FMaxAxeX write FMaxAxeX;
    property _16_MaxAxeY : double read FMaxAxeY write FMaxAxeY;
    property _17_MinAxeX : double read FMinAxeX write FMinAxeX;
    property _18_MinAxeY : double read FMinAxeY write FMinAxeY;
    property _19_TITRE : AnsiString read FTITRE write SetTITRE;
    property _20_CouleurFond : integer read FCouleurFond write FCouleurFond;
    property _21_CouleurMarge : integer read FCouleurMarge write FCouleurMarge;
    property _22_Public : boolean read FPublicInternet write SetPublicInternet;
    procedure Store; override;
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECTOB_GRAPUB = class(TCustCtnHECTOB_GRAPUB)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
   property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
  FIBTables,
{$endif}
{$ifdef UseFIBPlus}
  CtnFIbDB,
{$endif}
{$endif}
  CtnSysTools;

constructor TMasterCtnHECTOB_VARPUB.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
  SQLOrderByStatement := 'OrdreTirage';
end;

procedure TMasterCtnHECTOB_VARPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  If Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

procedure TMasterCtnHECTOB_VARPUB.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECTOB_VARPUB.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECTOB_VARPUB.Doreport(report:TComponent);
//var
//  Tabulation : TTabCollection;

begin
(*  with Report as TAfficheur,Dictionnaires do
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
    Ecrit ('INFO');
    inherited Doreport (Report);
    ClearTabulation;
  end;*)
end;

constructor TCustCtnHECTOB_VARPUB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'OrdreTirage';
end;

procedure TCustCtnHECTOB_VARPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  if Value <> FIDPUBLICATION then Modified := true;
  FIDPUBLICATION := Value;
end;

class procedure TCustCtnHECTOB_VARPUB.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDPUBLICATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDVARIETE') do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDELEMENT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Variété';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVarietes;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('ORDRETIRAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     DisplayLabel := 'Ordre affichage';
     Visible := true;
   end;
   with FieldInfoByName ('public') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Variété publiée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDTYPEIMAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type image';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeImage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IMAGE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Titre réduit du graphique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('LIBELLE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Titre du graphique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
end;

procedure TCustCtnHECTOB_VARPUB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECTOB_VARPUB.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCustCtnHECTOB_VARPUB.IsConseillee (Campagne : integer) : boolean;
{$ifndef UseSoapOnly}
var
  Q : TCtnFIBDataset;
  i : integer;
{$endif}

begin
  Result := false;
{$ifndef UseSoapOnly}
  Q := TCtnFIBDataset.Create (nil);
  try
    CreateQuery (nil,Q,stAliasHector_Base,nil);
    Q.Unidirectional := true;
    Q.Transaction.Active := true;
    Q.SelectSQL.Add ('select IdListeItb from hecven50 where identobj='''+IdVariete+''' and idcampagne='+IntToStr(Campagne));
    Q.Open;
    if (Q.RecordCount = 1) then
       begin
         i := Q.FieldByName ('idlisteitb').AsInteger;
         Result := (i >= 32303384) and (i<= 32303389);
       end;
// 32303392
  finally
    Q.Free;
  end;
{$endif}
end;

function TCustCtnHECTOB_VARPUB.IsCommercialisee (Campagne : integer) : boolean;
{$ifndef UseSoapOnly}
var
  Q : TCtnFIBDataset;
{$endif}

begin
  Result := false;
{$ifndef UseSoapOnly}
  Q := TCtnFIBDataset.Create (nil);
  try
//    CreateQuery (nil,Q,stAliasHector_Base);
    CreateQuery (nil,Q,AliasDatabase,nil);
    Q.Unidirectional := true;
    Q.Transaction.Active := true;
    Q.SelectSQL.Add ('select IdListeItb from hecven50 where identobj='''+IdVariete+''' and idcampagne='+IntToStr(Campagne));
    Q.Open;
    Result := (Q.RecordCount =1);
  finally
    Q.Free;
  end;
{$endif}
end;

procedure TCustCtnHECTOB_VARPUB.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECTOB_GRAPUB.CreateWithDataset (self);
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECTOB_VARPUB.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTOB_VARPUB.GetTableName : String;
begin
  Result := 'HECTOBVARPUB';
end;

function TCtnHECTOB_VARPUB.GetTablePrefix : String;
begin
  Result := 'VARPUB.';
end;

function TCtnHECTOB_VARPUB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOB_VARPUB;
end;

constructor TCustCtnHECTOB_GRAPUB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
  SQLOrderByStatement := 'IdGroupeDonnee';
end;

procedure TCustCtnHECTOB_GRAPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  if Value <> FIDPUBLICATION then Modified := true;
  FIDPUBLICATION := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetIDRECORDGROUPEDON (Value : longint);
begin
  if not Modified then
  if Value <> FIDRECORDGROUPEDON then Modified := true;
  FIDRECORDGROUPEDON := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetIDRECORDDONX (Value : longint);
begin
  if not Modified then
  if Value <> FIDRECORDDONX then Modified := true;
  FIDRECORDDONX := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetIDRECORDDONY (Value : longint);
begin
  if not Modified then
  if Value <> FIDRECORDDONY then Modified := true;
  FIDRECORDDONY := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetINVERSEX (Value : boolean);
begin
  if not Modified then
  if Value <> FINVERSEX then Modified := true;
  FINVERSEX := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetINVERSEY (Value : boolean);
begin
  if not Modified then
  if Value <> FINVERSEY then Modified := true;
  FINVERSEY := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetNom (Value : AnsiString);
begin
  if not Modified then
  if Value <> FNom then Modified := true;
  FNom := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetTitre (Value : AnsiString);
begin
  if not Modified then
  if Value <> FTitre then Modified := true;
  FTitre := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetPublicInternet (Value : boolean);
begin
  if not Modified then
  if Value <> FPublicInternet then Modified := true;
  FPublicInternet := Value;
end;

procedure TCustCtnHECTOB_GRAPUB.SetLibelle (Value : AnsiString);
begin
  if not Modified then
  if Value <> FLibelle then Modified := true;
  FLibelle := Value;
end;

class procedure TCustCtnHECTOB_GRAPUB.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDPUBLICATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDVARIETE') do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName ('IDGROUPEDONNEE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDTYPEGRAPHIQUE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type image';
     EditMask := '';
     Visible := false;
//     Dictionary := diDicTypeImage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TAILLEIMAGE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('COULEURFOND') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('COULEURMARGE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IMAGE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('FORMATIMAGE') do
   begin
     Visible := false;
     Size := 3;
   end;
   with FieldInfoByName ('IDRECORDDONX') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDRECORDGROUPEDON') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDRECORDDONY') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('INVERSEX') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('INVERSEY') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECTOB_GRAPUB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECTOB_GRAPUB.Store;
begin
  TailleImage := Image.Size;
  inherited Store;
end;

procedure TCustCtnHECTOB_GRAPUB.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECTOB_GRAPUB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOB_GRAPUB;
end;

function TCustCtnHECTOB_GRAPUB.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCustCtnHECTOB_GRAPUB.GetTableName : String;
begin
  Result := 'HECTOBGRAPUB';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTOB_VARPUB,TMasterCtnHECTOB_VARPUB,TCtnHECTOB_GRAPUB]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOB_VARPUB,TCtnHECTOB_VARPUB]);
    RegisterClasses([TCustCtnHECTOB_GRAPUB,TCtnHECTOB_GRAPUB]);
    RegisterClasses([TMasterCtnHECTOB_VARPUB]);
  except
  end;
end.
