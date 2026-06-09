{ 13/01/2015 08:49:36 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 13/01/2015 00:25:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 13/01/2015 00:07:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 28/05/2012 10:09:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
unit CtnHecAna50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

const
  TCustCtnHECANA50_gui= '{D319443C-D88A-4269-9D2A-5C5EE4196EBF}';

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECANA50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FDateRealisation : TDate;
    FIdLaboratoire : longint;
    FDebutHorizon : word;
    FFinHorizon : word;
    FUtile : word;
    FCoefUtile : Double;
    procedure setIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdLaboratoire : longint read FIdLaboratoire write FIdLaboratoire;
    Property DebutHorizon : word read FDebutHorizon write FDebutHorizon;
    Property FinHorizon : word read FFinHorizon write FFinHorizon;
    Property Utile : word read FUtile write FUtile;
    Property CoefUtile : Double read FCoefUtile write FCoefUtile;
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
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _04_IdLaboratoire : longint read FIdLaboratoire write FIdLaboratoire;
    Property _05_DebutHorizon : word read FDebutHorizon write FDebutHorizon;
    Property _06_FinHorizon : word read FFinHorizon write FFinHorizon;
    Property _07_Utile : word read FUtile write FUtile;
    Property _08_CoefUtile : Double read FCoefUtile write FCoefUtile;
  PUBLIC
    procedure Doreport (Report:TComponent); Override;
    procedure Store; override;
    procedure Suppress; override;
  end;


  (* Classe composant *)
type
  TCtnHECANA50 = class(TCustCtnHECANA50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : String; Override;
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


procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnHecDna50Lib,CtnHecCal50Lib;


constructor TCustCtnHECANA50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyfieldCount:=2;
end;

procedure TCustCtnHECANA50.setIdentObj(Value: AnsiString);
begin
  if not Modified then
     If Value <> FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

class procedure TCustCtnHECANA50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
   end;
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
   with FieldInfoByName ('IdLaboratoire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Laboratoire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLaboratoire;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DebutHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Début Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('FinHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Fin Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Utile') do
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
   with FieldInfoByName ('CoefUtile') do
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
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECANA50.Store;
var
  storeCal : Boolean;

begin
  storeCal := Modified;
  inherited Store;
  if storeCal then
     AddDateCalendrier (IdentObj,idAnalyseSol,idBetteraveSucriere,IDInfoAnalyseSol,
                          idSourceLOC,self.IdRecord,
                          DateRealisation,DateRealisation,
                          'Analyse '+AttributeByName('idLaboratoire').AsDictioItem);
end;

procedure TCustCtnHECANA50.Suppress;
begin
  SuppressDateCalendrier (IdentObj,idAnalyseSol,idBetteraveSucriere,IDInfoAnalyseSol,idSourceLOC,self.IdRecord);
  inherited suppress;
end;

procedure TCustCtnHECANA50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECANA50.Doreport (Report:TComponent);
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

    Ecrit ('Date de prélévement'+Tab+DateToDateString (FDate,DateRealisation));
    Ecrit ('Laboratoire'+Tab+IDToLibelle (IDDic[DiDicLaboratoire],IdLaboratoire,Self.AliasDatabase));
    Ecrit ('Début horizon'+Tab+ValeurForm (0,DebutHorizon));
    Ecrit ('Fin horizon'+Tab+Valeurform (0,FinHorizon));

    SAUTLIGNE;

    EcritBordure  (80);
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (6.5,TkDecimal);
      InsertTab (8,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Type analyse'+Tab+'Valeur'+Tab+'unité');
    if Assigned (CtnList) then
       CtnList.DoReport (Report);
    Tabulation := TTabCollection.Create;
    EcritTabulation (Tabulation);

    EcritBordure  (80);

    SAUTLIGNE;
   (* if Texte <> 0 then
       begin
         Ecrit ('Commentaires d''interprétation ');
         EcritBordure (65);
         EcritTextehandle (@Texte,@Attribut);
         EcritSAUTLIGNE;
       end; *)
    EcritBordure (80);
    SAUTLIGNE;
    SAUTLIGNE;
  end;
{$endif}
end;

class function TCustCtnHECANA50.GetCtnClassID: string;
begin
  Result := TCustCtnHECANA50_gui;
end;

function TCtnHECAna50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECANA50.getTableName: String;
begin
  result:='HECANA50';
end;

function TCtnHECANA50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECANA50;
end;

procedure TCtnHecANA50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TCtnHecDna50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECANA50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECANA50,TCtnHECANA50]);
    RegisterInformationClass ([TCtnHECana50]);
  except
  end;

  RegisterInformationForm (IDInfoAnalyseSol,nil,tfPetit,'',TCtnHecAna50,'Analyse du sol');
finalization
  UnRegisterInformationForm (IDInfoAnalyseSol);
end.
