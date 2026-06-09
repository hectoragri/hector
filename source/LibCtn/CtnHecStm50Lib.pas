{ 10/03/2016 22:48:42 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/03/2014 09:14:46 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 14/02/2014 15:10:48 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 13/02/2014 23:03:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/09/2013 11:03:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 17/01/2011 23:08:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 19/06/2010 16:49:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/05/2010 23:16:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 07/04/2010 20:54:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/03/2010 20:11:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 31/05/2005 17:08:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 22/07/2004 19:20:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 11:58:28 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/05/2003 15:15:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit CtnHecStm50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
     CtnLkupCommune,CtnDbCtrls,
{$endif}
   HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECSTM50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDSTATION : longint;
    FIDRECORD : longint;
    FNOM : AnsiString;
    FCOMMUNE : AnsiString;
    FIDTYPE : longint;
    FIDGESTIONNAIRE : longint;
    FPROPRIETAIRE : AnsiString;
    FAltitude : longint;
    FLongitude : double;
    FLatitude : double;
    FLambertX : longint;
    FLambertY : longint;
    fVariables_disponibles : AnsiString;
    fDateDebut : TDate;
    fDateFin : TDate;
    FIdAuteur : longint;
    fIdTypeAcces : longint;
    FCodeInsee : AnsiString;
    fZoom : integer;
    FIDSTATION_ETP : longint;
    procedure SetIdStation (value : longint);
    procedure SetIdStation_Etp (value : longint);
    procedure setZoom(const Value: longint);
    procedure SetLatitude (value : double);
    procedure SetLongitude (value : double);
    procedure SetNom (value : AnsiString);
    procedure SetCommune (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDSTATION : longint read FIDSTATION write SetIDSTATION;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property NOM : AnsiString read FNOM write setNOM;
    Property COMMUNE : AnsiString read FCOMMUNE write setCOMMUNE;
    Property IDTYPE : longint read FIDTYPE write FIDTYPE;
    Property IDGESTIONNAIRE : longint read FIDGESTIONNAIRE write FIDGESTIONNAIRE;
    Property PROPRIETAIRE : AnsiString read FPROPRIETAIRE write FPROPRIETAIRE;
    Property Altitude : longint read FAltitude write FAltitude;
    Property Longitude : double read FLongitude write setLongitude;
    Property Latitude : double read FLatitude write setLatitude;
    Property Lambertx : longint read FLambertx write FLambertx;
    Property Lamberty : longint read FLamberty write FLamberty;
    property Variables_disponibles : AnsiString read fVariables_disponibles write fVariables_disponibles;
    property DateDebut : tDate read fDateDebut write fDateDebut;
    property DateFin : tDate read fDateFin write fDateFin;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property COdeInsee : AnsiString read FCOdeInsee write FCOdeInsee;
    Property Zoom : longint read FZoom write setZoom;
    Property IDSTATION_ETP : longint read FIDSTATION_ETP write SetIDSTATION_ETP;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDSTATION : longint read FIDSTATION write SetIDSTATION;
    Property _01_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _02_NOM : AnsiString read FNOM write FNOM;
    Property _03_COMMUNE : AnsiString read FCOMMUNE write FCOMMUNE;
    Property _04_IDTYPE : longint read FIDTYPE write FIDTYPE;
    Property _05_IDGESTIONNAIRE : longint read FIDGESTIONNAIRE write FIDGESTIONNAIRE;
    Property _06_PROPRIETAIRE : AnsiString read FPROPRIETAIRE write FPROPRIETAIRE;
    Property _07_Altitude : longint read FAltitude write FAltitude;
    Property _08_Longitude : double read FLongitude write FLongitude;
    Property _09_Latitude : double read FLatitude write FLatitude;
    Property _10_Lambertx : longint read FLambertx write FLambertx;
    Property _11_Lamberty : longint read FLamberty write FLamberty;
    property _12_Variables_disponibles : AnsiString read fVariables_disponibles write fVariables_disponibles;
    property _14_DateDebut : tDate read fDateDebut write fDateDebut;
    property _15_DateFin : tDate read fDateFin write fDateFin;
    Property _24_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _26_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _30_CodeInsee : AnsiString read FCOdeInsee write FCOdeInsee;
    Property _32_Zoom : longint read FZoom write setZoom;
    Property _34_IDSTATION_ETP : longint read FIDSTATION_ETP write SetIDSTATION_ETP;
  end;

  (* Classe composant *)
type
  TCtnHECSTM50 = class(TCustCtnHECSTM50)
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

{$ifdef AppliHector}
type
  TDBLookupCommuneStation = class(TDBCustomLookupCommune)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}

procedure Register;

implementation

uses
  Ctnconsts,IDDictios,CtnDBTools;

constructor TCustCtnHECSTM50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

class procedure TCustCtnHECSTM50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDSTATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identifiant Station';
     EditMask := '';
     Visible := false;
//     Dictionary := diDicStationMeteo;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDSTATION_etp') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identifiant Station ETP';
     EditMask := '';
     Visible := false;
     Dictionary := diDicStationMeteo;
//     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := true;
     DisplayWidth := 0;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('COMMUNE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := true;
     DisplayWidth := 0;
     DisplayLabel := 'Commune';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('IDTYPE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de station';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDGESTIONNAIRE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Gestionnaire de la station';
     EditMask := '';
     Visible := true;
     Dictionary := diDicGestionnaireStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PROPRIETAIRE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Propriétaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('Altitude m') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Altitude de la station';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('longitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Longitude de la station';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('latitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Latitude de la station';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('lambertx') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Coordonnée lambert X m';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('lamberty') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Coordonnée lambert Y m';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('variables_disponibles') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Variables disponibles';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('datedebut') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Données disponibles depuis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('datefin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Données disponibles jusqu''à';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IdTypeacces') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Droit d''accès';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAcces;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Idauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Auteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
end;

procedure TCustCtnHECSTM50.setZoom(const Value: longint);
begin
  if Fzoom <> Value then Modified := true;
  FZoom := Value;
end;

procedure TCustCtnHECSTM50.SetCommune(value: AnsiString);
begin
  if Value <> FCommune then Modified := true;
  FCommune := value;
end;

procedure TCustCtnHECSTM50.SetIdStation (value : longint);
begin
  if Value <> FIdStation then Modified := true;
  FIdStation := value;
end;

procedure TCustCtnHECSTM50.SetIdStation_etp (value : longint);
begin
  if Value <> FIdStation_etp then Modified := true;
  FIdStation_etp := value;
end;

procedure TCustCtnHECSTM50.SetLatitude(value: double);
begin
  if Value <> FLatitude then Modified := true;
  FLatitude := value;
end;

procedure TCustCtnHECSTM50.SetLongitude(value: double);
begin
  if Value <> FLongitude then Modified := true;
  FLongitude := value;
end;

procedure TCustCtnHECSTM50.SetNom(value: AnsiString);
begin
  if Value <> FNom then Modified := true;
  FNom := value;
end;

function TCtnHECSTM50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSTM50.GetTableName: String;
begin
   result:='HECSTM50';
end;

function TCtnHECSTM50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSTM50;
end;

{$ifdef AppliHector}
procedure TDBLookupCommuneStation.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'CodeInsee:10;codepostal:10;nom';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;
    AndSearch :=true;
    ReadOnly := false;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue;
        self.SelectAll;
*)
        self.datasource.dataset.fieldByName('Altitude').AsFloat := LkupDataset.fieldbyname('altitudemin').AsFloat;
        self.datasource.dataset.fieldByName('commune').AsString := LkupDataset.fieldbyname('nom').AsString;
        self.datasource.dataset.fieldByName('codeinsee').AsString := LkupDataset.fieldbyname('codeinsee').AsString;
        self.datasource.dataset.fieldByName('longitude').AsFloat := LkupDataset.fieldbyname('longitude').AsFloat;
        self.datasource.dataset.fieldByName('latitude').AsFloat := LkupDataset.fieldbyname('latitude').AsFloat;
       end;
  finally
    freeForm;
  end;
end;

{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECSTM50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECSTM50,TCtnHECSTM50]);
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECSTM50','Commune',TDBLookupCommuneStation);
{$endif}
  except
  end;
end.
