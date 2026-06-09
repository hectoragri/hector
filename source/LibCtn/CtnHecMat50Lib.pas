{ 17/01/2011 23:07:23 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 19/03/2004 15:09:34 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:19:36 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecMat50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  DB,
{$ifndef HectorLib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMAT50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : longint;
    FIDRECORD : longint;
    FDATECREATION : TDate;
    FNOM : AnsiString;
    FDESCRIPTION : AnsiString;
    FIDFAMILLE : integer;
    FTOXICITE : AnsiString;
    FFORMULE : AnsiString;
    FCLASSEMENT : AnsiString;
    FCONDITION : AnsiString;
    FRangProfil : integer;
    FCodeAgriTox: integer;
    procedure SetIDENTOBJ (Value : longint);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : longint read FIDENTOBJ write SetIDENTOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property DATECREATION : TDate read FDATECREATION write FDATECREATION;
    Property NOM : AnsiString read FNOM write FNOM;
    Property DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    Property IDFamille : longint read FIDFamille write FIDFamille;
    Property Toxicite : AnsiString read FToxicite write FToxicite;
    Property Formule : AnsiString read FFormule write FFormule;
    Property Classement : AnsiString read FClassement write FClassement;
    Property Condition : AnsiString read FCondition write FCondition;
    Property RangProfil : integer read FRangProfil write FRangProfil;
    property Code_AgriTox : Integer Read FCodeAgriTox write FCodeAgriTox;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : longint read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _02_DATECREATION : TDate read FDATECREATION write FDATECREATION;
    Property _03_NOM : AnsiString read FNOM write FNOM;
    Property _04_DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    Property _05_IDFamille : longint read FIDFamille write FIDFamille;
    Property _06_Toxicite : AnsiString read FToxicite write FToxicite;
    Property _07_Formule : AnsiString read FFormule write FFormule;
    Property _08_Classement : AnsiString read FClassement write FClassement;
    Property _09_Condition : AnsiString read FCondition write FCondition;
    Property _10_RangProfil : integer read FRangProfil write FRangProfil;
    property _11_Code_AgriTox : Integer Read FCodeAgriTox write FCodeAgriTox;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECMAT50 = class(TCustCtnHECMAT50)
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,
  CtnSysTools;

constructor TCustCtnHECMAT50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

procedure TCustCtnHECMAT50.SetIDENTOBJ (Value : longint);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECMAT50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDENTOBJ') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDRECORD') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DATECREATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('DESCRIPTION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('Formule') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Formule chimique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('Toxicite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Toxicité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('Classement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Classement et risques';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('Conditions d''utilisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Conditions d''utilisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('idFamille') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Famille';
     EditMask := '';
     Visible := true;
     Dictionary := diDicFamilleMatiereActivePhyto;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('rangprofil') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Rang profil betsy';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end; //Ajt 12.03.2012 RedMine #643
   with FieldInfoByName ('Code_AgriTox') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Code AgriTox';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
     Size :=0;
   end; //Fin Ajt 12.03.2012 RedMine #643
end;

procedure TCustCtnHECMAT50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECMAT50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECMAT50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECMAT50;
end;

function TCtnHECMAT50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECMAT50.GetTableName : String;
begin
  Result := 'HECMAT50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECMAT50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECMAT50,TCtnHECMAT50]);
  except
  end;
end.
