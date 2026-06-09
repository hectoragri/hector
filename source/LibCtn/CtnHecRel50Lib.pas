{ 17/01/2011 23:07:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecRel50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECREL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdobjLoc : longint;
    FIdRecord : longint;
    FDateReliquat : TDate;
    FNombreHorizon : word;
    FReliquatHorizon1 : double;
    FReliquatHorizon2 : double;
    FReliquatHorizon3 : double;
    FReliquatHorizon4 : double;
    FDoseConseillee : double;
    FDoseAppliquee : double;
    FBesoin : double;
    FContribMineralisation : double;
    FContribOrganique : double;
    FContribCalcique : double;
    FContribResidus : double;
		FContribEngraisVert : double;
		FIdModeRaisonnement : LongInt;
    FVOLATILISATION : DOUBLE;
    Fapportpluvio : DOUBLE;
    Freliquatapresculture : DOUBLE;
    Fapportirrigation : DOUBLE;
    Flixiviation : DOUBLE;
    forganisation : DOUBLE;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetReliquatHorizon(index : integer; Value : double);
    function GetReliquatHorizon(index : integer) : double;
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdobjLoc : longint read FIdobjLoc write FIdobjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateReliquat : TDate read FDateReliquat write FDateReliquat;
    Property NombreHorizon : word read FNombreHorizon write FNombreHorizon;
    Property ReliquatHorizon1 : double read FReliquatHorizon1 write FReliquatHorizon1;
    Property ReliquatHorizon2 : double read FReliquatHorizon2 write FReliquatHorizon2;
    Property ReliquatHorizon3 : double read FReliquatHorizon3 write FReliquatHorizon3;
    Property ReliquatHorizon4 : double read FReliquatHorizon4 write FReliquatHorizon4;
    Property DoseConseillee : double read FDoseConseillee write FDoseConseillee;
    Property DoseAppliquee : double read FDoseAppliquee write FDoseAppliquee;
    Property Besoin : double read FBesoin write FBesoin;
    Property ContribMineralisation : double read FContribMineralisation write FContribMineralisation;
		Property ContribOrganique : double read FContribOrganique write FContribOrganique;
    Property ContribCalcique : double read FContribCalcique write FContribCalcique;
    Property ContribResidus : double read FContribResidus write FContribResidus;
		Property ContribEngraisVert : double read FContribEngraisVert write FContribEngraisVert;
		Property IdModeRaisonnement : LongInt read FIdModeRaisonnement write FIdModeRaisonnement;
    property VOLATILISATION : DOUBLE read FVOLATILISATION write fvolatilisation;
    property ApportPluvio : DOUBLE read FApportPluvio write fApportPluvio;
    property ReliquatApresCulture : DOUBLE read FReliquatApresCulture write fReliquatApresCulture;
    property ApportIrrigation : DOUBLE read FApportIrrigation write fApportIrrigation;
    property Lixiviation : DOUBLE read FLixiviation write fLixiviation;
    property Organisation : DOUBLE read FOrganisation write fOrganisation;
	published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdobjLoc : longint read FIdobjLoc write FIdobjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_DateReliquat : TDate read FDateReliquat write FDateReliquat;
    Property _04_NombreHorizon : word read FNombreHorizon write FNombreHorizon;
    Property _05_ReliquatHorizon1 : double read FReliquatHorizon1 write FReliquatHorizon1;
    Property _06_ReliquatHorizon2 : double read FReliquatHorizon2 write FReliquatHorizon2;
    Property _07_ReliquatHorizon3 : double read FReliquatHorizon3 write FReliquatHorizon3;
    Property _08_ReliquatHorizon4 : double read FReliquatHorizon4 write FReliquatHorizon4;
    Property _09_DoseConseillee : double read FDoseConseillee write FDoseConseillee;
    Property _10_DoseAppliquee : double read FDoseAppliquee write FDoseAppliquee;
    Property _11_Besoin : double read FBesoin write FBesoin;
    Property _12_ContribMineralisation : double read FContribMineralisation write FContribMineralisation;
    Property _13_ContribOrganique : double read FContribOrganique write FContribOrganique;
    Property _14_ContribCalcique : double read FContribCalcique write FContribCalcique;
    Property _15_ContribResidus : double read FContribResidus write FContribResidus;
		Property _16_ContribEngraisVert : double read FContribEngraisVert write FContribEngraisVert;
		Property _17_IdModeRaisonnement : LongInt read FIdModeRaisonnement write FIdModeRaisonnement;
    property _20_VOLATILISATION : DOUBLE read FVOLATILISATION write fvolatilisation;
    property _22_ApportPluvio : DOUBLE read FApportPluvio write fApportPluvio;
    property _24_ReliquatApresCulture : DOUBLE read FReliquatApresCulture write fReliquatApresCulture;
    property _26_ApportIrrigation : DOUBLE read FApportIrrigation write fApportIrrigation;
    property _28_Lixiviation : DOUBLE read FLixiviation write fLixiviation;
    property _30_Organisation : DOUBLE read FOrganisation write fOrganisation;
   public
		procedure DoReport (Report : TComponent); override;
    property ReliquatHorizon [index : integer] : double read GetReliquatHorizon write SetReliquatHorizon;
  end;


  (* Classe composant *)
type
  TCtnHECREL50 = class(TCustCtnHECREL50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnHECLOC50Lib;


constructor TCustCtnHECREL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;
end;

class procedure TCustCtnHECREL50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdobjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
	 with FieldInfoByName ('IdModeRaisonnement') do
	 begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
		 DisplayLabel := 'Mode Raisonnement';
     EditMask := '';
		 Visible := true;
		 Dictionary := diDicReliquatModeRaisonnement;
		 ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Position := 1;
	 end;
   with FieldInfoByName ('DateReliquat') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date reliquat';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
     Position := 2;
	 end;
   with FieldInfoByName ('NombreHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Nombre horizons';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Position := 3;
   end;
   with FieldInfoByName ('ReliquatHorizon1') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Reliquat Horizon1';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 4;
   end;
   with FieldInfoByName ('ReliquatHorizon2') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Reliquat Horizon2';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 5;
   end;
   with FieldInfoByName ('ReliquatHorizon3') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Reliquat horizon3';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 6;
   end;
   with FieldInfoByName ('ReliquatHorizon4') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Reliquat Horizon4';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 7;
   end;
   with FieldInfoByName ('DoseConseillee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Dose Conseillée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 8;
   end;
   with FieldInfoByName ('DoseAppliquee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Dose Appliquée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 9;
   end;
   with FieldInfoByName ('Besoin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Besoin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 10;
   end;
	 with FieldInfoByName ('reliquatapresculture') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Reliquat après culture';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 11;
	 end;

   with FieldInfoByName ('ContribMineralisation') do
   begin
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Contrib. Minéralisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 12;
   end;

	 with FieldInfoByName ('ContribEngraisVert') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Contrib. Engrais Vert';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 13;
	 end;
   with FieldInfoByName ('ContribResidus') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Contrib. Résidus';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 14;
   end;

   with FieldInfoByName ('ContribOrganique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Contrib. Amend. Org.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 15;
   end;
   with FieldInfoByName ('ContribCalcique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Contrib. Calcique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 15;
     Position := 16;
   end;
	 with FieldInfoByName ('apportpluvio') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Apport pluviométrie';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 17;
	 end;
	 with FieldInfoByName ('apportirrigation') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Apport irrigation';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 18;
	 end;
	 with FieldInfoByName ('lixiviation') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Lixiviation';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 19;
	 end;
	 with FieldInfoByName ('organisation') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Organisation microbienne';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 20;
	 end;
	 with FieldInfoByName ('volatilisation') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Perte Volatilisation';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
     Precision := 15;
     Position := 21;
	 end;


end;

procedure TCustCtnHECREL50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

Procedure TCustCtnHECREL50.setIdentObj(value:AnsiString);
Begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;


Procedure TCustCtnHECREL50.SetReliquatHorizon(index : integer; Value:double);
begin
  case index of
   1 : ReliquatHorizon1 := value;
   2 : ReliquatHorizon2 := value;
   3 : ReliquatHorizon3 := value;
   4 : ReliquatHorizon4 := value;
  end;
end;

class function TCustCtnHECREL50.GetCtnClassID: string;
begin
  Result := '{A2985455-A116-462A-93A1-767AEA8FE2BC}';
end;

function TCustCtnHECREL50.GetReliquatHorizon(index : integer) : double;
begin
  case index of
   1 : Result := ReliquatHorizon1;
   2 : Result := ReliquatHorizon2;
   3 : Result := ReliquatHorizon3;
   4 : Result := ReliquatHorizon4;
  end;
end;

procedure TCustCtnHECREL50.DoReport(Report:Tcomponent);
  {-Edite le masque de saisie reliquat azote}
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation :=TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (6,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Reliquat azote ');
    EcritBordure (80);
    Ecrit ('Date du prélévement'+TAB+ DateToDateString (FDate,DateReliquat));
    Ecrit ('Reliquat horizon 1'+TAB+ValeurForm (0,ReliquatHorizon1));
    Ecrit ('Reliquat horizon 2'+TAB+ValeurForm (0,ReliquatHorizon2));
    Ecrit ('Reliquat horizon 3'+TAB+ValeurForm (0,ReliquatHorizon3));
    Ecrit ('Reliquat horizon 4'+TAB+ValeurForm (0,ReliquatHorizon4));
    Ecrit ('Dose conseillée '+TAB+Valeurform (0,DoseConseillee));
    Ecrit ('Dose appliquée '+TAB+ValeurForm (0,DoseAppliquee));
    Ecrit ('Contribution minéralisation '+TAB+ValeurForm (0,ContribMineralisation));
    Ecrit ('Contribution résidus du précédent '+TAB+Valeurform (0,ContribResidus));
    Ecrit ('Contribution apport organique '+TAB+Valeurform (0,ContribOrganique));
    Ecrit ('Contribution apport calcique '+TAB+Valeurform (0,ContribCalcique));
    Ecrit ('Contribution engrais vert '+TAB+Valeurform (0,ContribEngraisVert));
    EcritBordure (80);
    SautLigne;
  end;
{$endif}
end; {-EditeReliquatAzote}

function TCtnHECREL50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECREL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECREL50;
end;

function TCtnHECREL50.GetTablename: String;
begin
  Result:='HECREL50';
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECREL50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECREL50,TCtnHECREL50]);
  except
  end;

  RegisterInformationForm (IDInfoInterReliquatAzote,nil,tfGrand,'',TCtnHecREL50);
finalization
  UnRegisterInformationForm (IDInfoInterReliquatAzote);
end.
