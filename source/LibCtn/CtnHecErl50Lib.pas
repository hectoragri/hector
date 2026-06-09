{ 17/01/2011 23:06:50 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecErl50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECERL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FIdentObjEx : AnsiString;
    FIdPrecedent : longint;
    FPrecedent : AnsiString;
    FResidusEnfouis : Boolean;
    FPrairie : Boolean;
    FEngraisVert : Boolean;
    FIdTypeSol : longint;
    FTypeSol : AnsiString;
    FProfSol : word;
    FArgile : Double;
    FPh : Double;
    FMatOrg : Double;
    FCsurN : Double;
    FCaTotal : Double;
    FIdFumureOrganique : longint;
    FTFumOrg : AnsiString;
    FDateFumOrg : TDate;
    FQFumOrg : Double;
    FNFumOrg : Double;
    FIdFumureCalcique : longint;
    FTFumCa : AnsiString;
    FDateFumCa : TDate;
    FQFumCa : Double;
    FNFumCa : Double;
    FIrrigation : Boolean;
    Procedure SetidentObj(value:AnsiString);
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
    Property IdentObjEx : AnsiString read FIdentObjEx write FIdentObjEx;
    Property IdPrecedent : longint read FIdPrecedent write FIdPrecedent;
    Property Precedent : AnsiString read FPrecedent write FPrecedent;
    Property ResidusEnfouis : Boolean read FResidusEnfouis write FResidusEnfouis;
    Property Prairie : Boolean read FPrairie write FPrairie;
    Property EngraisVert : Boolean read FEngraisVert write FEngraisVert;
    Property IdTypeSol : longint read FIdTypeSol write FIdTypeSol;
    Property TypeSol : AnsiString read FTypeSol write FTypeSol;
    Property ProfSol : word read FProfSol write FProfSol;
    Property Argile : Double read FArgile write FArgile;
    Property Ph : Double read FPh write FPh;
    Property MatOrg : Double read FMatOrg write FMatOrg;
    Property CsurN : Double read FCsurN write FCsurN;
    Property CaTotal : Double read FCaTotal write FCaTotal;
    Property IdFumureOrganique : longint read FIdFumureOrganique write FIdFumureOrganique;
    Property TFumOrg : AnsiString read FTFumOrg write FTFumOrg;
    Property DateFumOrg : TDate read FDateFumOrg write FDateFumOrg;
    Property QFumOrg : Double read FQFumOrg write FQFumOrg;
    Property NFumOrg : Double read FNFumOrg write FNFumOrg;
    Property IdFumureCalcique : longint read FIdFumureCalcique write FIdFumureCalcique;
    Property TFumCa : AnsiString read FTFumCa write FTFumCa;
    Property DateFumCa : TDate read FDateFumCa write FDateFumCa;
    Property QFumCa : Double read FQFumCa write FQFumCa;
    Property NFumCa : Double read FNFumCa write FNFumCa;
    Property Irrigation : Boolean read FIrrigation write FIrrigation;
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
    Property _03_IdentObjEx : AnsiString read FIdentObjEx write FIdentObjEx;
    Property _04_IdPrecedent : longint read FIdPrecedent write FIdPrecedent;
    Property _05_Precedent : AnsiString read FPrecedent write FPrecedent;
    Property _06_ResidusEnfouis : Boolean read FResidusEnfouis write FResidusEnfouis;
    Property _07_Prairie : Boolean read FPrairie write FPrairie;
    Property _08_EngraisVert : Boolean read FEngraisVert write FEngraisVert;
    Property _09_IdTypeSol : longint read FIdTypeSol write FIdTypeSol;
    Property _10_TypeSol : AnsiString read FTypeSol write FTypeSol;
    Property _11_ProfSol : word read FProfSol write FProfSol;
    Property _12_Argile : Double read FArgile write FArgile;
    Property _13_Ph : Double read FPh write FPh;
    Property _14_MatOrg : Double read FMatOrg write FMatOrg;
    Property _15_CsurN : Double read FCsurN write FCsurN;
    Property _16_CaTotal : Double read FCaTotal write FCaTotal;
    Property _17_IdFumureOrganique : longint read FIdFumureOrganique write FIdFumureOrganique;
    Property _18_TFumOrg : AnsiString read FTFumOrg write FTFumOrg;
    Property _19_DateFumOrg : TDate read FDateFumOrg write FDateFumOrg;
    Property _20_QFumOrg : Double read FQFumOrg write FQFumOrg;
    Property _21_NFumOrg : Double read FNFumOrg write FNFumOrg;
    Property _22_IdFumureCalcique : longint read FIdFumureCalcique write FIdFumureCalcique;
    Property _23_TFumCa : AnsiString read FTFumCa write FTFumCa;
    Property _24_DateFumCa : TDate read FDateFumCa write FDateFumCa;
    Property _25_QFumCa : Double read FQFumCa write FQFumCa;
    Property _26_NFumCa : Double read FNFumCa write FNFumCa;
    Property _27_Irrigation : Boolean read FIrrigation write FIrrigation;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECERL50 = class(TCustCtnHECERL50)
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools,CtnHECLOC50Lib;

constructor TCustCtnHECERL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;
end;

class procedure TCustCtnHECERL50.SetupFieldsProperties;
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
   with FieldInfoByName ('IdentObjEx') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdPrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Precedent') do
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
   with FieldInfoByName ('ResidusEnfouis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Résidus Enfouis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Prairie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Prairie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('EngraisVert') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Engrais vert';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeSol') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de Sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeSol;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TypeSol') do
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
   with FieldInfoByName ('ProfSol') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Profondeur Sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Argile') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Argile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Ph') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Valeur du Ph';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('MatOrg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Matière Organique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CsurN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rapport C sur N';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CaTotal') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Ca Total';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdFumureOrganique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Fumure Organique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicAmendementORG;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TFumOrg') do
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
   with FieldInfoByName ('DateFumOrg') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date Fum. Org.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('QFumOrg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Apport Fum. Organique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NFumOrg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'N Fum. Organique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdFumureCalcique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Fumure Calcique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicAmendementCA;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TFumCa') do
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
   with FieldInfoByName ('DateFumCa') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date apport Ca.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('QFumCa') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Apport Ca.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NFumCa') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre Apports Ca.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Irrigation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Irrigation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
end;

procedure TCustCtnHECERL50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECERL50.DoReport(Report:TComponent);
var
  s : AnsiString;

begin
  if not LoadResult THEN
     exit;
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
   Ecrit ('Renseignements reliquat azote ');
    EcritBordure (80);
    Ecrit ('Précédent'+TAB+IdToLibelle (IDDic[DiDicCulture],IdPrecedent,Self.AliasDatabase));
    Ecrit ('Résidus enfouis'+TAB+ChaineOuiNon (Prairie));
    Ecrit ('Effet prairie (1 à 5 ans)'+TAB+ChaineOuiNon (Prairie));
    Ecrit ('Engrais vert'+TAB+ChaineOuiNon (EngraisVert));
    Ecrit ('Type de sol'+TAB+IdToLibelle (IDDic[DidicTypeSol],IdTypeSol,Self.AliasDatabase));
    Ecrit ('Argile '+TAB+Valeurform (0,Argile)+TAB+'pour mille ');
    Ecrit ('Matière organique'+TAB+ValeurForm (1,MatOrg)+TAB+'pour mille');
    Ecrit ('Rapport C/N'+TAB+ValeurForm (1,CsurN));
    Ecrit ('Calcaire total'+TAB+Valeurform (1,CaTotal)+TAB+'pour mille ');
    S := IdToLibelle (IDDic[DiDicAmendementOrg],IdFumureOrganique,Self.AliasDatabase);
    if  S <> '' then
        begin
          Ecrit ('Type apport organique'+TAB+S);
          Ecrit ('Quantité t/ha ou m3/ha'+TAB+Valeurform (1,QFumORG));
          Ecrit ('Date de l''apport'+TAB+DateToDateString (FDate,DateFumORG));
        end;
    S := IdToLibelle (IDDic[DidicAmendementCa],IdFumureCalcique,Self.AliasDatabase);
    if  S <> '' then
        begin
          Ecrit ('Type apport calcique'+TAB+S);
          Ecrit ('Quantité t/ha ou m3/ha'+TAB+Valeurform (1,QFumCA));
          Ecrit ('Date de l''apport'+TAB+DateToDateString (FDate,DateFumCA));
        end;
    Ecrit ('Irrigation'+TAB+ChaineOuiNon (Irrigation));
    EcritBordure (80);
    SAUTLIGNE;
  end;
{$endif}
end;

class function TCustCtnHECERL50.GetCtnClassID: string;
begin
  Result := '{E563C762-D98F-4C65-A66D-A0802EF84EB5}';
end;

function TCtnHECERL50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECERL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECERL50;
end;

procedure TCustCtnHECERL50.SetidentObj(value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

function TCtnHECERL50.GetTableName: String;
begin
   Result:='HECERL50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECERL50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECERL50,TCtnHECERL50]);
  except
  end;

  RegisterInformationForm (IdInfoRensReliquat,nil,tfGrand,'',TCtnHecERL50);
finalization
  UnRegisterInformationForm (IdInfoRensReliquat);
end.
