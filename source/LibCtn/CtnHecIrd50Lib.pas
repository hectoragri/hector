{ 13/01/2015 08:49:40 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 13/01/2015 00:07:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 09/12/2014 19:54:37 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 17/01/2011 23:07:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:52:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 14:36:57 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecIrd50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
  Informations,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnhecird50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FDateIrrigation : TDate;
    FMmEau : Double;
    Procedure SetIdentObj(Value:AnsiString);
    function GetDataAsSoap : AnsiString;
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property DateIrrigation : TDate read FDateIrrigation write FDateIrrigation;
    Property MmEau : Double read FMmEau write FMmEau;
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
    Property _02_IdObj : word read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _05_DateIrrigation : TDate read FDateIrrigation write FDateIrrigation;
    Property _06_MmEau : Double read FMmEau write FMmEau;
  private
    Function GetComment : String;
  protected
    function GetInternalAsEdiXML : String; override;
  public
    Property DataAsSoap : AnsiString read GetDataAsSoap;
    property Comment : String read GetComment;
    procedure DoReport (Report:TComponent); override;
    procedure Store; override;
    procedure Suppress; override;
  end;


  (* Classe composant *)
type
  TCtnhecIrd50 = class(TCustCtnhecird50)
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,
  CtnHecCal50Lib,
  Constantes,CtnsysTools,WpToolsInterface;

constructor TCustCtnhecird50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdobj;
  KeyFieldCount:=3;
end;

procedure TCustCtnhecird50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnhecird50.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateIrrigation') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date irrigation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('MmEau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Mm eau';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnhecird50.Store;
var
  storeCal : Boolean;

begin
  storeCal := Modified;
  inherited store;
  if storeCal then
     AddDateCalendrier (IdentObj,IdIrrigation,idBetteraveSucriere,IDInfoIrrigation,
                          idSourceLOC,self.IdRecord,
                          DateIrrigation,DateIrrigation,
                          'Irrigation '+AttributeByName('mmeau').AsString+' mm');

end;

procedure TCustCtnhecird50.Suppress;
begin
  SuppressDateCalendrier (IdentObj,IdIrrigation,idBetteraveSucriere,IDInfoIrrigation,idSourceLOC,self.IdRecord);
  inherited Suppress;
end;

procedure TCustCtnhecird50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;
  
begin
//  Idobj := Owner.CreateNewIdObject(nil);

  if owner <> nil then
     o := Owner.LastObject;
  if o <> nil then
     begin
       Dateirrigation := TCustCtnHecIrd50(o).DateIrrigation;
     end;

end;

procedure TCustCtnHecIrd50.DoReport(Report:TComponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (DateToStr (DateIrrigation)+Tab+ ValeurForm (0,MmEau)+tab+'mm');
  end;
{$endif}
end;

Function TCustCtnHecIrd50.GetComment : String;
begin
  Result := 'Apport de ' + ValeurForm (0,MmEau)+' mm d''eau le '+ DateToStr (DateIrrigation);
end;

class function TCustCtnhecird50.GetCtnClassID: string;
begin
  Result := '{FAF62385-9931-48D5-A75E-B3D1EAACE57F}';
end;

function TCtnHECIRD50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnhecird50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnhecird50;
end;

function TCtnhecIrd50.GetTableName: String;
begin
  Result:='HECIRD50';
end;

function TCustCtnhecird50.GetDataAsSoap : AnsiString;
var
  AYear, AMonth, ADay: Word;
begin
  DecodeDate(FDateIrrigation, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
  Result := '<tourdeaudata jour="' +IntToStr(ADay) + '" mois="' +IntToStr(AMonth) + '" annee="' +IntToStr(AYear) + '" eau="' +FLoatToStr(FMmEau)+ '" />';
end;

function TCustCtnhecird50.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;

  //var pr reordonnancement
//  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm :AnsiString;
  fvaleur, fdate : AnsiString;

begin
	result := '';
  result := result + AttributeByName('dateIrrigation').AsTagDate('');
	result := result + AttributeByName('MmEau').AsTag('dose');
  result := result + tagStr('unite','mm');
  result :=  TagStr('intrant', result);
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnhecird50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnhecird50,TCtnhecird50]);
    RegisterInformationClass ([TCtnHECird50]);
  except
  end;
// objet détail  RegisterInformationForm (IDInfoIrrigation,nil,tfPetit,'',TCtnHecIRd50);
finalization
//  UnRegisterInformationForm (IDInfoIrrigation);
end.
