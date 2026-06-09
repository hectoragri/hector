{ 17/01/2011 23:06:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 12/09/2010 23:47:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 11/07/2010 19:34:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/12/2009 23:04:35 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 21/10/2005 15:31:49 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/01/2004 15:14:26 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/07/2003 13:22:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 18/03/2002 18:10:55 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:10:37 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecFor50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, CtnHecTyf50Lib ,
  wpToolsInterface, HeCtn;

(* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECFOR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDRECORDDONNEE : longint;
    FIDRECORD : longint;
    FIDTYPECALCUL : longint;
    FExpression : TCtnMemoField;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure SetExpression (Value : TStrings);
    function GetExpression : TStrings;
    procedure SetIDTypeCalcul (Value : longint);
    function GetFormule: AnsiString;
    procedure SetFormule(const Value: AnsiString);
    procedure SetIDRECORD(const Value: longint);
    procedure SetIDRECORDDonnee(const Value: longint);
  protected
//    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDRECORDDonnee : longint read FIDRECORDDonnee write SetIDRECORDDonnee;
    Property IDRECORD : longint read FIDRECORD write SetIDRECORD;
    Property IDTYPECALCUL : longint read FIDTYPECALCUL write SetIDTYPECALCUL;
    Property Formule : AnsiString read GetFormule write SetFormule;
    Property Expression : TCtnMemoField read FExpression write FExpression;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDRECORDDonnee : longint read FIDRECORDDonnee write FIDRECORDDonnee;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_IDTYPECALCUL : longint read FIDTYPECALCUL write SetIDTYPECALCUL;
    Property _04_Expression : TCtnMemoField read FExpression write FExpression;
  public
    procedure DoReport (Report:TComponent); override;
    function UtiliseDonnee (IdDonnee : longint;CreateNew : boolean=false) : TCustCtnHecTyf50;
  end;


  (* Classe composant *)
type
  TCtnHECFOR50 = class(TCustCtnHECFOR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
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
  TCustCtnHECFOR_ModeleStat = class(TCustCtnHECFOR50)
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
  end;

type
  TCtnHECFOR_ModeleStat = class(TCustCtnHECFOR_ModeleStat)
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
  CtnDBTools,IDDictios,Dictios,
{$ifdef usewptools}
  WPrteDefs,
{$endif}
  CtnSysTools,CtnConsts;

constructor TCustCtnHECFOR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECFOR50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
     If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHECFOR50.SetIDRECORD(const Value: longint);
begin
  If Value <> FIDRecord then Modified:=True;
  FIDRECORD := Value;
end;

procedure TCustCtnHECFOR50.SetIDRECORDDonnee(const Value: longint);
begin
  If Value <> FIDRecordDonnee then Modified:=True;
  FIDRECORDDonnee := Value;
  setIdRecord (value);
end;

(*
procedure TCustCtnHECFOR50.SetFormule (Value : AnsiString);
begin
  if not Modified then
     If Value <> FFormule then Modified:=True;
  FFormule := Value;
end;
*)

procedure TCustCtnHECFOR50.SetIDTypeCalcul (Value : longint);
begin
  if not Modified then
     If Value <> FIDTypeCalcul then Modified:=True;
  FIDTypeCalcul := Value;
end;

procedure TCustCtnHECFOR50.SetExpression (Value : TStrings);
begin
  if not Modified then
     If Value.Text <> FExpression.Lines.Text then Modified:=True;
  FExpression.Lines.clear;
  FExpression.Assign(Value);
end;

procedure TCustCtnHECFOR50.SetFormule(const Value: AnsiString);
begin
  if not Modified then
     If Value <> FExpression.Lines.Text then Modified:=True;
  FExpression.Lines.clear;
  FExpression.AsString := Value;
end;

function TCustCtnHECFOR50.GetExpression : TStrings;
begin
  Result := FExpression.Lines;
end;

function TCustCtnHECFOR50.GetFormule: AnsiString;
begin
  Result := FExpression.AsString;
end;

class procedure TCustCtnHECFOR50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDENTOBJ) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDTYPECALUL') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type calcul';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Expression') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;


procedure TCtnHECFOR50.SetCreateCtnLink (value : boolean);
var
  obj : TCustomCtnObject;

begin
  if Value = CreateCtnLink then exit;

//  if AnsiSameText(Classname,'TCtnHECFOR50') then
//     begin
//     end;

  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       obj := TCtnHECTYF50.Create (self);
       CtnList.CtnDetail := obj;
       obj.CreateCtnLink := true;
       obj.LinkFieldbyName := false;
       obj.CreateDataset := true;
       self.LinkFieldbyName := false;
     end;
          
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnHECFOR50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCustCtnHECFOR50.UtiliseDonnee (IdDonnee : longint;CreateNew : boolean=false) : TCustCtnHecTyf50;
var
  i : integer;

begin
  Result := nil;
  for i := 0 to CountElement-1 do
  begin
    if (ObjectItems[i] as TCustCtnHecTYf50).IdDonnee = IdDonnee then
       begin
         Result := ObjectItems[i] as TCustCtnHecTyf50;
         Break;
       end;
  end;

  if (Result = nil) and CreateNew then
     begin
       Result := LCreateAndAddCtnObject as TCustCtnHecTyf50;
       Result.IDRECORDDONNEE := self.IDRECORD;
       Result.NOMVARIABLE := 'V'+Chr (65+countElement-1);
       Result.IDDonnee := Iddonnee;
       Result.Utile := true;
     end;
end;

function TCtnHECFOR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECFOR50;
end;

function TCtnHECFOR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECFOR50.GetTableName : String;
begin
  Result := 'HECFOR50';
end;

procedure TCustCtnHECFOR_ModeleStat.SetCreateCtnLink (value : boolean);
var
  obj : TCustomCtnObject;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);

       CtnList.CtnMaster := self;
       obj := TCtnHECTYP_Covariable.Create (self);
       CtnList.CtnDetail := obj;
       obj.CreateCtnLink := true;
       obj.LinkFieldbyName := false;
       obj.CreateDataset := true;
       self.LinkFieldbyName := false;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECFOR_ModeleStat.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECFOR_ModeleStat;
end;

function TCtnHECFOR_ModeleStat.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECFOR_ModeleStat.GetTableName : String;
begin
  Result := 'HECFOR_MODELE';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECFOR50,TCtnHECFOR_ModeleStat]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECFOR50,TCtnHECFOR50,TCustCtnHECFOR_ModeleStat,TCtnHECFOR_ModeleStat]);
  except
  end;
end.
