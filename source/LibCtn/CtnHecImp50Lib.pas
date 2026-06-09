{ 17/01/2011 23:07:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 28/07/2003 13:20:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 18/03/2002 18:13:04 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:12:39 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{$INCLUDE Directives.pas}
unit CtnHecImp50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
  FIBTables,
{$endif}
{$ifdef UseFIBPlus}
  CtnFIbDB,
{$endif}
  FIBQuery,
{$endif}
{$ifndef hectorlib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECIMP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    Procedure SetIdentObj(Value:AnsiString);
  Protected
    Function GetTableName:String;Override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
  Public
    Procedure Doreport(Report:TComponent); Override;
  end;

  TCustCtnHECIMP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FAnnee : AnsiString;
    FCodeProtocole : AnsiString;
    FIdProtocole : longint;
    FCodeImplantation : AnsiString;
    FCodeRegion : AnsiString;
    FLieuEssai : AnsiString;
    FDateSemis : TDate;
    FDateRecolte : TDate;
    FIdObjEssai : AnsiString;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property Annee : AnsiString read FAnnee write FAnnee;
    Property CodeProtocole : AnsiString read FCodeProtocole write FCodeProtocole;
    Property IdProtocole : longint read FIdProtocole write FIdProtocole;
    Property CodeImplantation : AnsiString read FCodeImplantation write FCodeImplantation;
    Property CodeRegion : AnsiString read FCodeRegion write FCodeRegion;
    Property LieuEssai : AnsiString read FLieuEssai write FLieuEssai;
    Property DateSemis : TDate read FDateSemis write FDateSemis;
    Property DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property LoadResult;
   property OnAfterLoadList;
   property OnAfterStoreList;
   property OnBeforeLoadList;
   property OnBeforeStoreList;
   Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property _01_Annee : AnsiString read FAnnee write FAnnee;
    Property _02_CodeProtocole : AnsiString read FCodeProtocole write FCodeProtocole;
//    Property _03_IdProtocole : longint read FIdProtocole write FIdProtocole;
    Property _04_CodeImplantation : AnsiString read FCodeImplantation write FCodeImplantation;
    Property _05_CodeRegion : AnsiString read FCodeRegion write FCodeRegion;
    Property _06_LieuEssai : AnsiString read FLieuEssai write FLieuEssai;
    Property _07_DateSemis : TDate read FDateSemis write FDateSemis;
    Property _08_DateRecolte : TDate read FDateRecolte write FDateRecolte;
//   Property _01_IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
  end;


  (* Classe composant *)
type
  TCtnHECIMP50 = class(TCustCtnHECIMP50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetaliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); override;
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
  CtnDBTools,IDDictios,Dictios,
{$ifdef usewptools}
  WprteDefs,
{$endif}
  WpToolsInterface,CtnHecLoc50Lib,CtnConsts;

constructor TMasterCtnHECIMP50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECIMP50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

function TMasterCtnHECIMP50.GetTableName: String;
begin
  Result:='';
end;

class procedure TMasterCtnHECIMP50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
end;

procedure TMasterCtnHecIMP50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecImp50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


procedure TMasterCtnHECIMP50.Doreport(report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHecLoc50 then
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
    Ecrit ('Implantations');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

constructor TCustCtnHECIMP50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TCustCtnHECIMP50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjEssai') do
   begin
     DisplayLabel := 'Code essai';
     Visible := true;
     Dictionary := diDicVide;
     Size :=8;
   end;
end;

procedure TCustCtnHECIMP50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECIMP50.GetTableName : String;
begin
  Result := 'HECNIV50';
end;

function TCtnHecImp50.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
begin
  Result := 'SELECT Hectob50.IDENTOBJ, Hecbib50.ANNEE, Hecbib50.CODEPROTOCOLE, Hecbib50.CODEIMPLANTATION, Hecbib50.CODEREGION, Hecbib50.LIEUESSAI, Hecbib50.DATESEMIS, Hecbib50.DATERECOLTE'
     +' FROM HECNIV50 Hecniv50'
     +' INNER JOIN HECTOB50 Hectob50'
     +' ON  (Hectob50.IDENTOBJ = Hecniv50.CODENFACTEUR)'
     + ' INNER JOIN HECBIB50 Hecbib50'
     +' ON  (Hecniv50.IDENTOBJ = Hecbib50.IDENTOBJ)'
     +' INNER JOIN HECTOC50 Hectoc50'
     +' ON  (Hecbib50.IDPROTOCOLE = Hectoc50.IDRECORD)'
     +' where IdentObj=:IdentObj'
     +' order by ANNEE DESC';
end;

procedure TCtnHecImp50.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
  with Dataset as TFIBDataset do
  begin
    Params.AddName('IdentObj',0);
  end;
{$endif}
{$endif}
end;
(*
SELECT Hectob50.IDENTOBJ, Hecbib50.ANNEE, Hecbib50.CODEPROTOCOLE, Hecbib50.CODEIMPLANTATION, Hecbib50.CODEREGION, Hecbib50.LIEUESSAI, Hecbib50.DATESEMIS, Hecbib50.DATERECOLTE
FROM HECNIV50 Hecniv50
   INNER JOIN HECTOB50 Hectob50
   ON  (Hectob50.IDENTOBJ = Hecniv50.CODENFACTEUR)
   INNER JOIN HECBIB50 Hecbib50
   ON  (Hecniv50.IDENTOBJ = Hecbib50.IDENTOBJ)
   INNER JOIN HECTOC50 Hectoc50
   ON  (Hecbib50.IDPROTOCOLE = Hectoc50.IDRECORD)
*)

function TCtnHECIMP50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECIMP50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIMP50;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECIMP50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECIMP50,TCustCtnHECIMP50,TCtnHECIMP50]);
  except
  end;
end.
