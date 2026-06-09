{ 23/09/2016 23:00:32 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/11/2015 21:28:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.14)  }
{ 31/10/2015 23:32:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 15/06/2015 23:11:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 14/04/2015 23:44:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 21/12/2014 21:05:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 11/12/2014 23:22:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 17/01/2011 23:07:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 16/11/2006 18:06:07 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 14/11/2005 18:03:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 11/10/2004 16:45:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 20/09/2004 19:06:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 21/04/2004 14:52:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecIde50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,
{$ifdef AppliHector}
	ObjetsBlocDefEssai,
{$endif}
  CtnHecBib50Lib,CtnHecLis50Lib,CtnHecRIV50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECIDE50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObj : longint;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdObjEssai : AnsiString;
    FAnnee : AnsiString;
    FRegroupe : Boolean;
    FRepUtile : Double;
    FPoids : Double;
    FRatio : Double;
    procedure SetIdentObj (value : AnsiString);
    procedure SetRegroupe (value : boolean);
    procedure SetRatio (value : double);
    procedure SetPoids (value : double);
  protected
    procedure SetCreateCtnNodes (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure Store; override;
    procedure Suppress; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property IdObjEssai : AnsiString read FIdObjEssai write fIdObjEssai;
    Property Annee : AnsiString read FAnnee write FAnnee;
    Property Regroupe : Boolean read FRegroupe write SetRegroupe;
    Property RepUtile : Double read FRepUtile write FRepUtile;
    Property Poids : Double read FPoids write setPoids;
    Property Ratio : Double read FRatio write setRatio;
  published
    { Déclarations publiées }
    property CreateCtnLink;  // Crée les objets liés
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _02_IdObj : longint read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
    Property _06_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _07_Annee : AnsiString read FAnnee write FAnnee;
    Property _08_Regroupe : Boolean read FRegroupe write SetRegroupe;
    Property _10_RepUtile : Double read FRepUtile write FRepUtile;
    Property _16_Poids : Double read FPoids write setPoids;
    Property _18_Ratio : Double read FRatio write setRatio;
  private
//    FMasterCtnHecLis50 : TMasterCtnHecLIS50;
//    FMasterCtnHecRiv50 : TMasterCtnHecRIV50;
  public
   {Bloc de définition des essais}
{$ifdef AppliHector}
    BDEF        : TCtnDefEssai;
{$endif}
    NoListe     : byte;

    MOYG        : real;
    SCETOT      : real;
    DDLTOT      : word;
    DDLPOND     : word;

    SCERE       : real;
    DDLRE       : word;
    VRE         : real;

    SCEF        : real;
    DDLF        : word;
    VF          : real;
    PRF         : real;
    function NombreDonneesRegroup : byte;
    function SelectionDonnees : TMasterCtnHecLIS50;
    function SelectionNiveaux : TMasterCtnHecRIV50;
    function Implantation : TCustCtnHecBib50;
  end;


  (* Classe composant *)
type
  TCtnHECIDE50 = class(TCustCtnHECIDE50)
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
  CtnConsts,Constantes,CtnDbTools,IDDictios;

constructor TCustCtnHECIDE50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 2;
  self.SQLOrderByStatement := ' idordre ';
end;

class procedure TCustCtnHECIDE50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdObjEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Essai';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('Regroupe') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Regroupé';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('poids') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Poids pond.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
     Precision := 6;
   end;
   with FieldInfoByName ('ratio') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ratio pond.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
     Precision := 6;
   end;
end;

procedure TCustCtnHECIDE50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  if Annee = '' then
     Annee := FormatDateTime ('yyyy',Now);
  Regroupe := true;
  RepUtile := LONGINIT;
end;

procedure TCustCtnHECIDE50.Store;
begin
{$ifdef AppliHector}
  if Assigned (BDEF) then
     BDEF.StoreAll (false,false);
{$endif}
  inherited Store;
end;

procedure TCustCtnHECIDE50.Suppress;
begin
  inherited Suppress;
end;

procedure TCustCtnHECIDE50.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECIDE50.SetRatio(value: double);
begin
  if Value <> FRatio then Modified := true;
  FRatio := value;
end;

procedure TCustCtnHECIDE50.SetPoids(value: double);
begin
  if Value <> FPoids then Modified := true;
  FPoids := value;
end;

procedure TCustCtnHECIDE50.Setregroupe (value : boolean);
begin
  if Value <> FRegroupe then Modified := true;
  FRegroupe := value;
end;

function TCustCtnHecIDE50.NombreDonneesRegroup : byte;
begin
  Result := 0;
  if SelectionDonnees <> nil then
     Result := SelectionDonnees.CountElement;
end;

procedure TCustCtnHecIDE50.SetCreateCtnNodes (value : boolean);
var
  Node : TCustomCtnObject;

begin
  if Value then
     begin
       Node := InsertNode (TMasterCtnHecLIS50.Create (self));
       node.LinkFieldbyName := false;
       Node.CreateDataset := true;
       Node.CreateCtnLink := true;
       node := InsertNode (TMasterCtnHecRIV50.Create (self));
       node.LinkFieldbyName := false;
       Node.CreateDataset := true;
       Node.CreateCtnLink := true;
       node := InsertNode (TCtnHecBIB50.Create (self));
       Node.CtnMasterFields := 'IdObjEssai:IdentObj;';
       node.LinkFieldbyName := true;
       Node.MergeToMaster := True;
       Node.CreateDataset := true;
       Node.CreateCtnLink := false;
       Node.ReadOnly := true;
     end;
end;

function TCustCtnHecIDE50.SelectionDonnees : TMasterCtnHecLis50;
begin
  Result := GetNodeByClassName (TMasterCtnHecLis50.ClassName) as TMasterCtnHecLis50;
end;

function TCustCtnHecIDE50.SelectionNiveaux : TMasterCtnHecRiv50;
begin
  Result := GetNodeByClassName (TMasterCtnHecRiv50.ClassName) as TMasterCtnHecRiv50;
end;

function TCustCtnHecIDE50.Implantation : TCustCtnHecBib50;
begin
  Result := GetNodeByClassName (TCtnHecbib50.ClassName) as TCustCtnHecBib50;
end;

function TCtnHECIDE50.GetTableName : String;
begin
  Result := 'HECIDE50';
end;

function TCtnHECIDE50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECIDE50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIDE50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECIDE50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECIDE50,TCtnHECIDE50]);
  except
  end;
end.
