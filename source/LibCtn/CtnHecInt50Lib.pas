{ 06/07/2012 23:21:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/07/2012 20:36:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/07/2012 20:16:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/07/2012 20:15:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/07/2012 19:55:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/06/2012 21:27:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/12/2011 00:18:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecInt50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  data.DB, HeCtn,WPToolsInterface,Informations;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECINT50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdRecord : longint;
   FIdInterculture : longint;
   FInterculture : AnsiString;
   FDateSemis : TDate;
   FFumureN : word;
   FIdModeDestruction : longint;
   FModeDestruction : AnsiString;
   FDateDestruction : TDate;
   FProductionMS : Double;
   Fquantitesemis : double;
   FIdunitesemis : integer;
   FIdmodesemis : integer;
   Fidvariete : integer;
   fIdtypeproductionMS : integer;
   procedure SetidentObj (value : AnsiString);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdInterculture : longint read FIdInterculture write FIdInterculture;
   Property Interculture : AnsiString read FInterculture write FInterculture;
   Property DateSemis : TDate read FDateSemis write FDateSemis;
   Property FumureN : word read FFumureN write FFumureN;
   Property IdModeDestruction : longint read FIdModeDestruction write FIdModeDestruction;
   Property ModeDestruction : AnsiString read FModeDestruction write FModeDestruction;
   Property DateDestruction : TDate read FDateDestruction write FDateDestruction;
   Property ProductionMS : Double read FProductionMS write FProductionMS;
   property QuantiteSemis : double read Fquantitesemis write FQuantiteSemis;
   property UniteSemis : integer read FIdunitesemis write FIdUniteSemis;
   property ModeSemis : integer read FIdmodesemis write FIdModeSemis;
   property IdVariete : integer read Fidvariete write fidVariete;
   property TypeProductionMS : integer read fIdtypeproductionMS write fIdTypeProductionMS;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_IdInterculture : longint read FIdInterculture write FIdInterculture;
    Property _04_Interculture : AnsiString read FInterculture write FInterculture;
    Property _05_DateSemis : TDate read FDateSemis write FDateSemis;
    Property _06_FumureN : word read FFumureN write FFumureN;
    Property _07_IdModeDestruction : longint read FIdModeDestruction write FIdModeDestruction;
    Property _08_ModeDestruction : AnsiString read FModeDestruction write FModeDestruction;
    Property _09_DateDestruction : TDate read FDateDestruction write FDateDestruction;
    Property _10_ProductionMS : Double read FProductionMS write FProductionMS;
    property _11_QuantiteSemis : double read Fquantitesemis write FQuantiteSemis;
    property _12_UniteSemis : integer read FIdunitesemis write FIdUniteSemis;
    property _13_ModeSemis : integer read FIdmodesemis write FIdModeSemis;
    property _14_IdVariete : integer read Fidvariete write fidVariete;
    property _15_TypeProductionMS : integer read fIdtypeproductionMS write fIdTypeProductionMS;
  PUBLIC
    procedure DoReport(Report:TComponent); OVERRIDE;
  end;


  (* Classe composant *)
type
  TCtnHECINT50 = class(TCustCtnHECINT50)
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
    property CtnMasterFields;
  end;

  TCustCtnHECDINT50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdObj:longint;
   FIdRecord : longint;
   Fidvariete : integer;
   Fquantitesemis : double;
   FIdunitesemis : integer;
   FIdTypeInterculture:Integer;
   procedure SetidentObj (value : AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdObj:longint read FIdObj Write FidObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   property QuantiteSemis : double read Fquantitesemis write FQuantiteSemis;
   property UniteSemis : integer read FIdunitesemis write FIdUniteSemis;
   property IdVariete : integer read Fidvariete write fidVariete;
   property IdTypeInterculture : integer read FIdTypeInterculture write FIdTypeInterculture;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj Write FidObj;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    property _11_QuantiteSemis : double read Fquantitesemis write FQuantiteSemis;
    property _12_UniteSemis : integer read FIdunitesemis write FIdUniteSemis;
    property _13_IdTypeInterculture : integer read FIdTypeInterculture write FIdTypeInterculture;
    property _14_IdVariete : integer read Fidvariete write fidVariete;
  PUBLIC
    procedure DoReport(Report:TComponent); OVERRIDE;
  end;


  (* Classe composant *)
type
  TCtnHECDINT50 = class(TCustCtnHECDINT50)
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
    property CtnMasterFields;
  end;



procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,
  Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnHECLOC50Lib;

constructor TCustCtnHECINT50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldcount := 2;
end;

procedure TCustCtnHECINT50.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDInt50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnHECINT50.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentobj := value;
end;

class procedure TCustCtnHECINT50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdInterculture') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Interculture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeinterculture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Interculture') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('DateSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('FumureN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Fumure N';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdModeDestruction') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Mode de Destruction';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypedestructionInter;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ModeDestruction') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('DateDestruction') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date Destruction';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('ProductionMS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Quantité production MS';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QuantiteSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Dose semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('iduniteSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Unité dose semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idModeSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Mode semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsTousSemis;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idVariete') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Variété utilisée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVarieteInterculture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TypeProductionMS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Production MS';
     EditMask := '';
     Visible := true;
     Dictionary := diDicFaibleMoyenEleve;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECINT50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  fIdUniteSemis := IdKgHa;
end;

procedure TCustCtnHECINT50.DoReport(Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then  exit;
 (* if FParent <> nil then
     PDetailLocalisationMesure (FParent).Doreport (BufferAff); *)

{$ifdef UseWpTools}
  with Report AS TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Type interculture'+Tab+self.AttributeByName ('idinterculture').AsDictioItem);// IdToLibelle (IDDic[diDicTypeInterculture],idinterculture,Self.AliasDatabase));
    Ecrit ('Date semis'+Tab+DateToDateString ('dd/mm/aa',DateSemis));
    Ecrit ('Fumure azotée'+Tab+Valeurform (0,FumureN));
    Ecrit ('Mode destruction'+Tab+self.AttributeByName ('IdModeDestruction').AsDictioItem);// IdToLibelle (IDDic[DiDicTypeDestructionInter],IdModeDestruction,Self.AliasDatabase));
    Ecrit ('Date destruction'+Tab+DateToDateString ('mm/aa',DateDestruction));
    Ecrit ('Matière séche produsite'+Tab+ValeurForm (2,productionMS));
    EcritBordure (80);
    ClearTabulation;
    SAUTLIGNE;
    SAUTLIGNE;
  end;
{$endif}
end;

class function TCustCtnHECINT50.GetCtnClassID: string;
begin
  Result := '{9EB283A0-5A95-4321-9148-304497FD9E44}';
end;

function TCtnHECINT50.GetTableName : string;
begin
  Result := 'HECINT50';
end;

function TCtnHECINT50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECINT50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECINT50;
end;


{ TCtnHECDINT50 }

function TCtnHECDINT50.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDINT50.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHECDINT50;
end;

function TCtnHECDINT50.GetTableName: String;
begin
  Result := 'HECDINT50';
end;

{ TCustCtnHECDINT50 }
constructor TCustCtnHECDINT50.Create(AOwner: TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldcount := 3;
end;

procedure TCustCtnHECDINT50.DoReport(Report: TComponent);
begin
  inherited;

end;

class function TCustCtnHECDINT50.GetCtnClassID: string;
begin
  Result := '{3B3E5A40-B65E-44C1-BC61-D05EE83D187B}';
end;

procedure TCustCtnHECDINT50.SetidentObj(value: AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentobj := value;
end;

procedure TCustCtnHECDINT50.SetupChildCtnObject(Owner: TCtnObjectList);
begin
  fIdUniteSemis := IdKgHa;
end;

class procedure TCustCtnHECDINT50.SetupFieldsProperties;
begin
   with FieldInfoByName ('QuantiteSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Dose semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('iduniteSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Unité dose semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDVARIETE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Variété Interculture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVarieteInterculture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdtypeInterculture') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Espèce';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeinterculture;
     ChildLinkDictionary := 'IDVARIETE';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECINT50,TCtnHECDINT50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECINT50,TCtnHECINT50,TCustCtnHECDINT50,TCtnHECDINT50]);
  except
  end;
  RegisterInformationForm(IDInfoInterculture,nil,tfGrand,'',TCtnHECINT50);
finalization
  UnRegisterInformationForm (IDInfoInterculture);
end.
