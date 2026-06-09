{ 17/01/2011 23:07:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/05/2005 14:07:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit CtnHecRen50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,Informations,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECREN50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdRecord : longint;
   FIdTypeSol : longint;
   FProfSol : word;
   FDateLabour : TDate;
   FIdSemoir : longint;
   FSemoir : AnsiString;
   FIdMicrogranulateur : longint;
   FMicroGranulateur : AnsiString;
   FIdTypeIrrigation : longint;
   FIrrigation : word;
   Procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdTypeSol : longint read FIdTypeSol write FIdTypeSol;
   Property ProfSol : word read FProfSol write FProfSol;
   Property DateLabour : TDate read FDateLabour write FDateLabour;
   Property IdSemoir : longint read FIdSemoir write FIdSemoir;
   Property Semoir : AnsiString read FSemoir write FSemoir;
   Property IdMicrogranulateur : longint read FIdMicrogranulateur write FIdMicrogranulateur;
   Property MicroGranulateur : AnsiString read FMicroGranulateur write FMicroGranulateur;
   Property IdTypeIrrigation : longint read FIdTypeIrrigation write FIdTypeIrrigation;
   Property Irrigation : word read FIrrigation write FIrrigation;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdRecord : longint read FIdRecord write FIdRecord;
   Property _03_IdTypeSol : longint read FIdTypeSol write FIdTypeSol;
   Property _04_ProfSol : word read FProfSol write FProfSol;
   Property _05_DateLabour : TDate read FDateLabour write FDateLabour;
   Property _06_IdSemoir : longint read FIdSemoir write FIdSemoir;
   Property _07_Semoir : AnsiString read FSemoir write FSemoir;
   Property _08_IdMicrogranulateur : longint read FIdMicrogranulateur write FIdMicrogranulateur;
   Property _09_MicroGranulateur : AnsiString read FMicroGranulateur write FMicroGranulateur;
   Property _10_IdTypeIrrigation : longint read FIdTypeIrrigation write FIdTypeIrrigation;
   Property _11_Irrigation : word read FIrrigation write FIrrigation;
   PUBLIC
    procedure Doreport (Report:Tcomponent); Override ;
  end;


  (* Classe composant *)
type
  TCtnHECREN50 = class(TCustCtnHECREN50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName: String; override;
    function GetAliasDatabase: String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools;


constructor TCustCtnHECREN50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyfieldCount:=2;
end;

class procedure TCustCtnHECREN50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdTypeSol') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeSol;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ProfSol') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Profondeur Sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateLabour') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date labour';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdSemoir') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Semoir';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsSemisBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Semoir') do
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
   with FieldInfoByName ('IdMicrogranulateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Microgranulateur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsMicrogranulateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('MicroGranulateur') do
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
   with FieldInfoByName ('IdTypeIrrigation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type irrigation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicIrrigTypeEquipement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Irrigation') do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Texte') do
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
   end;
   with FieldInfoByName ('Attribut') do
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
   end;
end;

procedure TCustCtnHECREN50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

 procedure TCustCTNHECREN50.Doreport(Report:Tcomponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then exit;
 (* if FParent <> nil then
     PDetailLocalisationMesure (FParent).DoReport (BufferAff);  *)

{$ifdef UseWpTools}
  with Report AS Tafficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);
    EcritBordure  (80);
    Ecrit ('Type de sol'+Tab+AttributeByName ('IdTypeSol').AsDictioItem);
    Ecrit ('Profondeur de sol'+Tab+ValeurForm (0,ProfSol));
    Ecrit ('Type irrigation'+Tab+AttributeByName ('IdTypeIrrigation').AsDictioItem);
    Ecrit ('Date de labour'+Tab+DateToDateString ('mm/aa',DateLabour));
    Ecrit ('Semoir'+Tab+self.attributeByName ('IdSemoir').AsDictioItem);
    Ecrit ('Microgranulateur'+Tab+MicroGranulateur);
    Ecrit ('Microgranulateur'+Tab+AttributeByName('IdMicroGranulateur').AsDictioItem);

   (* if Texte <> 0 then
       begin
         EcritSAUTLIGNE;
         Ecrit ('Conditions de culture ');
         EcritBordure (65);
         EcritTexteHandle(@Texte,@Attribut);
         EcritSAUTLIGNE;
       end;   *)

    EcritBordure (80);
    SAUTLIGNE;
    SAUTLIGNE;

    Tabulation := TTabcollection.create;
    EcritTabulation (Tabulation);
  end;
{$endif}
end;

class function TCustCtnHECREN50.GetCtnClassID: string;
begin
  Result := '{A68CFEA1-FC5B-4240-BD29-F52D4787AEBF}';
end;

function TCtnHECREN50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECREN50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECREN50;
end;

procedure TCustCtnHECREN50.SetIdentObj(Value: AnsiString);
begin
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

function TCtnHECREN50.GetTablename: String;
begin
  result:='HECREN50';
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECREN50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECREN50,TCtnHECREN50]);
  except
  end;
  
  RegisterInformationForm (IDInfoRensCulturaux,nil,tfPetit,'',TCtnHecREN50);
finalization
  UnRegisterInformationForm (IDInfoRensCulturaux);
end.
