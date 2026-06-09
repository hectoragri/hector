{ 08/05/2018 22:31:50 (GMT+2:00) > [herve.escriou] checked in   }
{ 21/12/2016 21:29:49 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.103)  }
{ 22/09/2015 23:25:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 127.0.0.1)  }
{ 22/09/2015 21:57:17 (GMT+2:00) > [escriou2] checked in   }
{ 17/01/2011 23:08:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 07/12/2006 16:23:41 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 21/02/2005 14:57:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/11/2004 18:17:03 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 20/09/2004 18:46:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 12:05:19 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecVen_tprLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECVen_tpr = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
  public
    procedure DoReport (Report:TComponent); override;
 end;


  TCustCtnHECVEN_tpr = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJ : integer;
    FIDORDRE : longint;
    FIDRECORD : longint;
    FIDCAMPAGNE : longint;
    FVENTES : Double;
    FPRIXcatalogue : Double;
    FPRIXagriculteur : Double;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJ : integer read FIDOBJ write FIDOBJ;
    Property IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDCAMPAGNE : longint read FIDCAMPAGNE write FIDCAMPAGNE;
    Property VENTES : Double read FVENTES write FVENTES;
    property PrixCatalogue : double read FPrixCatalogue write FPrixCatalogue;
    property PrixAgriculteur : double read FPrixAgriculteur write FPrixAgriculteur;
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
    Property _01_IDOBJ : integer read FIDOBJ write FIDOBJ;
    Property _02_IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDCAMPAGNE : longint read FIDCAMPAGNE write FIDCAMPAGNE;
    Property _06_VENTES : Double read FVENTES write FVENTES;
    property _10_PrixCatalogue : double read FPrixCatalogue write FPrixCatalogue;
    property _12_PrixAgriculteur : double read FPrixAgriculteur write FPrixAgriculteur;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECVEN_tpr = class(TCustCtnHECVEN_tpr)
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
  CtnSysTools;

constructor TCustCtnHECVEN_tpr.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'idordre desc';
end;

procedure TCustCtnHECVEN_tpr.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECVEN_tpr.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDCAMPAGNE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Campagne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCampagnes;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('VENTES') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ventes % ha déployés';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PRIXcatalogue') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Prix catalogue';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PRIXAgriculteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Prix culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECVEN_tpr.SetupChildCtnObject (Owner : TCtnObjectList);
var
  attr : TAttribute;

begin
//  Idobj := Owner.CreateNewIdObject(nil);

  Attr := AttributeByName('idcampagne');
  IDCAMPAGNE := Dictionnaires.LibelleReduitToID(attr.FieldInfo.IDDictionary,cLangage,0,YearToString(now),'');
end;

procedure TCustCtnHECVEN_tpr.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECVEN_tpr.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECVEN_TPR;
end;

function TCtnHECVen_tpr.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECVEN_tpr.GetTableName : String;
begin
  Result := 'HECVEN_TPR';
end;


{ TMasterCtnHECVen_tpr }

constructor TMasterCtnHECVen_tpr.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECVen_tpr.DoReport(Report: TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (9,TkLeft);
      InsertTab (13,TkLeft);
      InsertTab (14.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    SAUTLIGNE;
    Ecrit ('INFO');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

procedure TMasterCtnHECVen_tpr.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECven_tpr.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECVen_tpr.SetIDENTOBJ(Value: AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECVEN_tpr,TMasterCtnHECVen_tpr]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECVEN_tpr,TCtnHECVEN_tpr,TMasterCtnHECVen_tpr]);
  except
  end;
end.
