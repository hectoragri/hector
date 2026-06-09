{ 08/05/2018 22:31:55 (GMT+2:00) > [herve.escriou] checked in   }
{ 20/04/2016 23:14:10 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 09/12/2014 19:54:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 17/01/2011 23:08:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 07/06/2005 14:43:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/06/2005 14:31:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/06/2005 14:14:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/06/2005 13:19:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 02/06/2005 11:11:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 24/09/2004 11:56:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 20/09/2004 19:05:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 14/06/2004 14:57:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 14:37:18 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 11:57:13 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 27/05/2003 16:11:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 26/05/2003 14:38:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
{$include directives.pas}
unit CtnIrrigation_KcLib;

interface

{.$define UseLocalParser}

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
{$ifndef appliitbservices}
  ParserPlus,wpToolsInterface,
{$endif}
  HeCtn, ctnsystools;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnIrrigation_kc = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : AnsiString;
    FIDOBJLOC : longint;
    procedure SetIdentobj (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor destroy; override;
    Property Identobj : AnsiString read FIdentobj write SetIdentobj;
    Property IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_Identobj : AnsiString read FIdentobj write SetIdentobj;
    Property _01_IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
  public
    procedure DoReport (Report:TComponent); override;
  private
{$ifndef appliitbservices}
{$ifndef UseLocalParser}
    FParser : TParserPlus;
{$endif}
{$endif}
    Function GetComment : AnsiString;
  public
    procedure DoOnParserError (Sender: TObject; E: Exception);
    function GetKcFromStade(idStade : Integer;DateEnCours,DS,DL,DC : TDate) : double;
    function ChercheDetail(IdStade : Integer): integer;
    property Comment : AnsiString read GetComment;
 end;

  TCustCtnIrrigation_kc = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : AnsiString;
    FIDOBJLOC : longint;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FIDAnnee : integer;
    FIDStadeDebutPlage : longint;
    FIDStadeFinPlage : longint;
    FKc : TCtnMemoField;
    procedure SetIdentobj (Value : AnsiString);
    procedure SetEquationKc (Value : TStrings);
    function GetEquationKc : TStrings;
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property Identobj : AnsiString read FIdentobj write SetIdentobj;
    Property IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDAnnee : integer read FIDAnnee write FIDAnnee;
    property IdStadeDebutPlage : longint read FIdStadeDebutPlage write FIdStadeDebutPlage;
    property IdStadeFinPlage : longint read FIdStadeFinPlage write FIdStadeFinPlage;
    Property kc : TCtnMemoField read Fkc write Fkc;
    Property EquationKc : TStrings read GetEquationKc write SetEquationKc;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_Identobj : AnsiString read FIdentobj write SetIdentobj;
    Property _01_IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
    Property _02_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDAnnee : integer read FIDAnnee write FIdAnnee;
    property _05_IdStadeDebutPlage : longint read FIdStadeDebutPlage write FIdStadeDebutPlage;
    property _06_IdStadeFinPlage : longint read FIdStadeFinPlage write FIdStadeFinPlage;
    Property _07_kc : TCtnMemoField read Fkc write Fkc;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnIrrigation_kc = class(TCustCtnIrrigation_kc)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function getAliasDatabase: String; override;
    function GetTableName : String; override;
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
  CtnDBTools,IDDictios,Dictios,Constantes,
  CtnConsts;


constructor TMasterCtnIrrigation_kc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
{$ifndef appliitbservices}
{$ifndef UseLocalParser}
  FParser := TParserPlus.Create(self);
  fParser.OnParserError := DoOnParserError;
{$endif}
{$endif}
end;

procedure TMasterCtnIrrigation_kc.DoOnParserError (Sender: TObject; E: Exception);
begin
end;

destructor TMasterCtnIrrigation_kc.Destroy;
begin
{$ifndef appliitbservices}
{$ifndef UseLocalParser}
  FParser.Free;
{$endif}
{$endif}
  inherited Destroy;
end;

procedure TMasterCtnIrrigation_kc.SetIdentobj (Value : AnsiString);
begin
  if not Modified then
     if Value <> FIdentobj then Modified := true;
  FIdentobj := Value;
end;

procedure TMasterCtnIrrigation_kc.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TCtnIrrigation_kc.CreateWithDataset(self);
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnIrrigation_kc.Doreport(report:TComponent);
begin
  inherited Doreport (Report);
end;

Function TMasterCtnIrrigation_kc.GetComment : AnsiString;
Var
  I : Integer;
  obj : TCustCtnIrrigation_kc;

begin
  result := '';
  if (self=nil) then exit;
  for I := 0 to CountElement -1 do
  begin
    Obj := ObjectItems[i] as TCustCtnIrrigation_kc;
    if (Obj <> nil) then
        Result := Result + Dictionnaires.IdToLibelle(iddic[diDicStadeBetterave],cLangage,0,obj.FIDStadeDebutPlage,Self.AliasDatabase)+ ' - ' +
        Dictionnaires.IdToLibelle(iddic[diDicStadeBetterave],cLangage,0,obj.FIDStadeFinPlage,Self.AliasDatabase) +' : Coeficient cultural = '+ Obj.EquationKc.Text;
  end;
end;

// Public
Function TMasterCtnIrrigation_kc.GetKcFromStade(idStade : Integer;DateEnCours,DS,DL,DC : TDate) : double;
var
  i : integer;
  obj : TCustCtnIrrigation_kc;
  st : AnsiString;
{$ifndef appliitbservices}
{$ifdef UseLocalParser}
  fparser : TParserPlus;
{$endif}
{$endif}
begin
  Result := 0;
  I := ChercheDetail(idStade);
  Obj := ObjectItems[I] as TCustCtnIrrigation_kc;

  If (Obj <> nil) then
     begin
       // Evaluation de la valeur
{$ifndef appliitbservices}
{$ifdef UseLocalParser}
       fparser := TParserPlus.Create (self);
{$endif}
{$endif}
       try
{$ifndef appliitbservices}
         with fparser do
         begin
           Variable['J'] := trunc(DateEnCours);
           Variable['JOUR'] := trunc(DateEnCours);
           Variable['DS'] := trunc(DS);
           Variable['DL'] := trunc(DL);
           Variable['DC'] := trunc(DC);
           Expression := Uppercase (Obj.EquationKc.Text);

           try
             Result := Value;
{$ifndef appliitbservices}
{$ifndef UseLocalParser}
             Expression := '';
//             ClearVariables;
{$endif}
{$endif}
           except
             Result := -5;
           end;
         end;
{$endif}
       finally
{$ifndef appliitbservices}
{$ifdef UseLocalParser}
         fparser.free;
{$endif}
{$endif}
       end;
     end;
end;

function TMasterCtnIrrigation_kc.ChercheDetail(IdStade : Integer): integer;
var
  i : integer;
  obj : TCustCtnIrrigation_kc;

begin
  Result := -1;
  for i := 0 to CountElement-1 do
  begin
    Obj := ObjectItems[i] as TCustCtnIrrigation_kc;
    if (Obj.FIDStadeDebutPlage = IdStade) then
      begin
        Result := i;
        Break;
      end;
  end;
end;

constructor TCustCtnIrrigation_kc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
  SQLOrderByStatement := 'idobj'
end;

procedure TCustCtnIrrigation_kc.SetIdentobj (Value : AnsiString);
begin
  if not Modified then
     If Value <> FIdentobj then Modified:=True;
  FIdentobj := Value;
end;

procedure TCustCtnIrrigation_kc.SetEquationKc (Value : TStrings);
begin
  if not Modified then
     If Value.Text <> FKc.Lines.Text then Modified:=True;
  FKc.Lines.clear;
  FKc.Assign(Value);
end;

function TCustCtnIrrigation_kc.GetEquationKc : TStrings;
begin
try
  Result := FKc.Lines;
except
  Result := nil;
end
end;

class procedure TCustCtnIrrigation_kc.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdAnnee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStadeDebutPlage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Stade début plage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStadeFinPlage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Stade fin plage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('kc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Equation KC';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnIrrigation_kc.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnIrrigation_kc.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnIrrigation_kc.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnIrrigation_kc;
end;

function TCtnIrrigation_kc.getAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;


function TCtnIrrigation_kc.GetTableName : String;
begin
  Result := 'IRRIGATION_KC';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnIrrigation_kc]);
  RegisterComponents(stHeobject,[TMasterCtnIrrigation_kc]);
end;


Initialization
  try
    RegisterClasses([TCustCtnIrrigation_kc,TCtnIrrigation_kc]);
    RegisterClasses([TMasterCtnIrrigation_kc]);
  except
  end;
end.
