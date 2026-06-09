{ 02/10/2012 21:18:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/09/2012 19:59:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/07/2012 23:20:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:24 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecDme50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,Informations,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDME50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FResidusRecolte : AnsiString;
    FQFumN : Double;
    FQFumP : Double;
    FQFumK : Double;
    FQFumMG : Double;
    FQFumBO : Double;
    FQFumMN : Double;
    FQFumCU : Double;
    FQFumS : Double;
    fIdMethodeCalcul : longint;
    fIdMethodesCalculs : TStringDictio;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetQFumN(Value:double);
    Procedure SetQFumP(Value:double);
    Procedure SetQFumK(Value:double);
    Procedure SetQFumMG(Value:double);
    Procedure SetQFumBO(Value:double);
    Procedure SetQFumMN(Value:double);
    Procedure SetQFumCU(Value:double);
    Procedure SetQFumS(Value:double);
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
    Property ResidusRecolte : AnsiString read FResidusRecolte write FResidusRecolte;
    Property QFumN : Double read FQFumN write SetQFumN;
    Property QFumP : Double read FQFumP write SetQFumP;
    Property QFumK : Double read FQFumK write SetQFumK;
    Property QFumMG : Double read FQFumMG write SetQFumMG;
    Property QFumBO : Double read FQFumBO write SetQFumBO;
    Property QFumMN : Double read FQFumMN write SetQFumMN;
    Property QFumCU : Double read FQFumCU write SetQFumCU;
    Property QFumS : Double read FQFumS write SetQFumS;
    procedure CalculeTeneurElement;
    property IdMethodeCalcul : longint read fIdMethodeCalcul write fIdMethodeCalcul;
    property IdMethodesCalculs : TStringDictio read fIdMethodesCalculs write fIdMethodesCalculs;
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
//   Property _03_ResidusRecolte : AnsiString read FResidusRecolte write FResidusRecolte;
    Property _04_QFumN : Double read FQFumN write SetQFumN;
    Property _05_QFumP : Double read FQFumP write SetQFumP;
    Property _06_QFumK : Double read FQFumK write SetQFumK;
    Property _07_QFumMG : Double read FQFumMG write SetQFumMG;
    Property _08_QFumBO : Double read FQFumBO write SetQFumBO;
    Property _09_QFumMN : Double read FQFumMN write SetQFumMN;
    Property _10_QFumCU : Double read FQFumCU write SetQFumCU;
    Property _11_QFumS : Double read FQFumS write SetQFumS;
    property _14_IdMethodeCalcul : longint read fIdMethodeCalcul write fIdMethodeCalcul;
    property _20_IdMethodesCalculs : TStringDictio read fIdMethodesCalculs write fIdMethodesCalculs;
  Public
    Procedure DoReport(Report:Tcomponent);Override;
  end;


  (* Classe composant *)
type
  TCtnHECDME50 = class(TCustCtnHECDME50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
    procedure Store; override;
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
{$ifdef UseWptools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnHECLOC50Lib,CtnHecAme50Lib;

constructor TCustCtnHECDME50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;
end;

procedure TCustCtnHECDME50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Procedure TCustCtnHECDME50.SetQFumN(Value:double);
begin
  if FQFumN <> value then Modified := true;
  FQFumN := value;
end;

Procedure TCustCtnHECDME50.SetQFumP(Value:double);
begin
  if FQFumP <> value then Modified := true;
  FQFumP := value;
end;

Procedure TCustCtnHECDME50.SetQFumK(Value:double);
begin
  if FQFumK <> value then Modified := true;
  FQFumK := value;
end;

Procedure TCustCtnHECDME50.SetQFumMG(Value:double);
begin
  if FQFumMG <> value then Modified := true;
  FQFumMG := value;
end;

Procedure TCustCtnHECDME50.SetQFumBO(Value:double);
begin
  if FQFumBO <> value then Modified := true;
  FQFumBO := value;
end;

Procedure TCustCtnHECDME50.SetQFumMN(Value:double);
begin
  if FQFumMN <> value then Modified := true;
  FQFumMN := value;
end;

Procedure TCustCtnHECDME50.SetQFumCU(Value:double);
begin
  if FQFumCU <> value then Modified := true;
  FQFumCU := value;
end;

Procedure TCustCtnHECDME50.SetQFumS(Value:double);
begin
  if FQFumS <> value then Modified := true;
  FQFumS := value;
end;

procedure TCustCtnHECDME50.CalculeTeneurElement;
begin
 QFumN := 1;
 QFumN := 0;
end;

class procedure TCustCtnHECDME50.SetupFieldsProperties;
begin
(*
   with FieldInfoByName ('ResidusRecolte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Résidus récolte';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=31;
   end;
*)
   with FieldInfoByName ('QFumN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure N';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumP') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure P';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumK') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure K';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumMG') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure MG';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumBO') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure Bo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumMN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure Mn';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumCU') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := True;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure Cu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QFumS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Apport Fumure S';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDMethodeCalcul') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Méthode de calcul';
     EditMask := '';
     Visible := true;//Modif 16.07.2012
     Dictionary := diDicFertilisationTypeCalcul;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IDMethodesCalculs') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 200;
     DisplayLabel := 'Méthodes de calcul';
     EditMask := '';
     Visible := true;
     Dictionary := diDicFertilisationTypeCalcul;
     ChildLinkDictionary := '';
     size := 200;
   end;
end;

procedure TCustCtnHECDME50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECDME50.DoReport(Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then exit;
  if CtnMasterSource is TCustCtnHecLoc50 then
  CtnMasterSource.DoReport (Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Résidus de récolte'+Tab+ResidusRecolte);
    Ecrit ('Quantité Unité N'+TAb+ValeurForm (0,QFumN));
    Ecrit ('Quantité Unité P'+Tab+ValeurForm (0,QFumP));
    Ecrit ('Quantité Unité K'+Tab+ValeurForm (0,QFumK));
    Ecrit ('Quantité Unité MgO'+Tab+ValeurForm (0,QFumMG));
    Ecrit ('Quantité Unité Bo'+Tab+ValeurForm (0,QFumBO));
    Ecrit ('Quantité Unité Cu'+Tab+ValeurForm (0,QFumCu));
    Ecrit ('Quantité Unité S'+Tab+ValeurForm (0,QFumS));

    ClearTabulation;
    SAUTLIGNE;
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (5,TkLeft);
      InsertTab (6,TkLeft);
      InsertTab (8,TkLeft);
    end;
    EcritTabulation (Tabulation);
    inherited DoReport (Report);
  end;
{$endif}
end;

class function TCustCtnHECDME50.GetCtnClassID: string;
begin
  Result := '{B791349F-4016-4B64-B94C-3099EF1C4FCF}';
end;

procedure TCtnHECDME50.Store;
begin
  if OneModified then
     Modified := true;
  inherited Store;
end;

function TCtnHECDME50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDME50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDME50;
end;

function TCtnHECDME50.GetTableName: String;
begin
  result:='HECDME50';
end;

procedure TCtnHEcDme50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecAme50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDME50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDME50,TCtnHECDME50]);
    RegisterInformationClass ([TCtnHECdme50]);
  except
  end;

  RegisterInformationForm (IDInfoAmendement,nil,tfGrand,'',TCtnHecDME50);
finalization
  UnRegisterInformationForm (IDInfoAmendement);
end.
