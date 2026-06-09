{ 13/02/2014 23:00:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 19:01:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecEte50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Informations,Graphics, Controls, Forms, Dialogs,
  DB, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECETE50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdObj : Longint;
   FIdRecord : longint;
   FIdStation : longint;
   FDateDebut : TDate;
   FDateFin : TDate;
   FRapportJour : Boolean;
   FRapportDecade : Boolean;
   FRapportMois : Boolean;
   FRapportCumul : Boolean;
   Procedure SetIdentObj(Value:AnsiString);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdObj : Longint read FIdObj write FIdObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdStation : longint read FIdStation write FIdStation;
   Property DateDebut : TDate read FDateDebut write FDateDebut;
   Property DateFin : TDate read FDateFin write FDateFin;
   Property RapportJour : Boolean read FRapportJour write FRapportJour;
   Property RapportDecade : Boolean read FRapportDecade write FRapportDecade;
   Property RapportMois : Boolean read FRapportMois write FRapportMois;
   Property RapportCumul : Boolean read FRapportCumul write FRapportCumul;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdObj : Longint read FIdObj write FIdObj;
   Property _03_IdRecord : longint read FIdRecord write FIdRecord;
   Property _04_IdStation : longint read FIdStation write FIdStation;
   Property _05_DateDebut : TDate read FDateDebut write FDateDebut;
   Property _06_DateFin : TDate read FDateFin write FDateFin;
   Property _07_RapportJour : Boolean read FRapportJour write FRapportJour;
   Property _08_RapportDecade : Boolean read FRapportDecade write FRapportDecade;
   Property _09_RapportMois : Boolean read FRapportMois write FRapportMois;
   Property _10_RapportCumul : Boolean read FRapportCumul write FRapportCumul;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECETE50 = class(TCustCtnHECETE50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function getTablename: String; override;
    function getAliasDatabase: String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHECDATATEO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdRecord : longint;
   FIdStation : longint;
   Procedure SetIdentObj(Value:AnsiString);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdStation : longint read FIdStation write FIdStation;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _03_IdRecord : longint read FIdRecord write FIdRecord;
   Property _04_IdStation : longint read FIdStation write FIdStation;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDATATEO50 = class(TCustCtnHECDATATEO50)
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
    property OnAfterLoad;
  end;

procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios, Dictios,CtnSysTools,
  CtnHecMet50Lib,
//  ObjetsCalculMeteo,
  WpToolsInterface;

constructor TCustCtnHECETE50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  KeyFieldCount:=3;
end;

procedure TCustCtnHECETE50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECETE50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdStation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Station météo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateDebut') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Date début';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DateFin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Date fin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('RapportJour') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rapport jour';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('RapportDecade') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rapport Décade';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('RapportMois') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rapport mois';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('RapportCumul') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Rapport cumul';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
end;

procedure TCustCtnHECETE50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHecEte50.DoReport (Report : TComponent);
(*
var
  P : TParamAnalyse;
*)

begin
(*
  P := nil;
  if CtnParentList.CtnMaster is TCustCtnHecMet50 then
     P := TCustCtnHecMet50 (CtnParentList.CtnMaster).ParamMeteo;
  if P = nil then exit;
*)

(*
  P := TParamAnalyse.Create;
  with P do
  begin
    SelectionsStation := AllocMultiSel (1);
    SelectionsStation^.Selections[0] := Dictionnaires.IdToIndex (IDDic[diDicStationMeteo],IdStation)-1;
    Calendrier.Debut := DateDebut;
    Calendrier.Fin := DateFin;
    Calendrier.NbJours := IntToStr (trunc (DateFin-DateDebut)+1);
    NewBase.Valeur := 5;
    NewBase.Seuil := 100;
    NewBaseConv (NewBase);
  end;

  if RapportDecade then AfficheAnalyseDecadeCalendrier (P,Report as TAfficheur);
  if RapportJour then AfficheAnalyseCalendrier (P,Report as TAfficheur);
  if RapportMois then AfficheAnalyseDecadeCalendrier (P,Report as TAfficheur);
//  if RapportMois then AfficheAnalyseMensuelle (P,Report as TAfficheur);
//  if RapportDecade then AfficheAnalyseDecadaire(P,Report as TAfficheur);
//  if RapportMois then AfficheSyntheseMensuelle(P,Report as TAfficheur);
  P.Free;
*)
end;

function TCtnHECETE50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECETE50.getTablename: String;
begin
   Result:='HECETE50';
end;

function TCtnHECETE50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECETE50;
end;


{ TCustCtnHECTEODATA50 }

constructor TCustCtnHECDATATEO50.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECDATATEO50.DoReport(Report: TComponent);
begin
  inherited;

end;

procedure TCustCtnHECDATATEO50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECDATATEO50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdStation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Station météo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


{ TCtnHECDATATEO50 }

function TCtnHECDATATEO50.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHECDATATEO50
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECETE50,TCtnHECDATATEO50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECETE50,TCtnHECETE50,TCtnHECDATATEO50]);
  except
  end;

end.
