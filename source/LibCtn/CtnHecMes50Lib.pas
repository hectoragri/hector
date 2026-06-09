{ 07/01/2012 00:34:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/12/2011 00:08:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 09/01/2011 23:17:29 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 05/01/2004 15:21:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:18:30 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:18:10 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecMes50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMES50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FTexte : TCtnMemoField;
    fCompressed  : boolean;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdObjLoc (value : longint);
    procedure SetCompressed (value : boolean);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write SetIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Texte : TCtnMemoField read FTexte write FTexte;
    Property Compressed : boolean read FCompressed write SetCompressed;
    procedure Progress(Sender: TObject);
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
    Property _01_IdObjLoc : longint read FIdObjLoc write SetIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_Texte : TCtnMemoField read FTexte write FTexte;
    Property _04_Compressed : boolean read FCompressed write fCompressed;
   private
     fOldTextSize : longint;
   public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECMES50 = class(TCustCtnHECMES50)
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
  CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools,
{$ifdef ver185}
  zlib113,
{$else}
  zlib,
{$endif}
{$ifndef hectorlib}
  ObjetsStatutLib,
{$endif}
  CtnHECLOC50Lib,CtnConsts;

constructor TCustCtnHECMES50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECMES50.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECMES50.SetIdObjLoc (value : longint);
begin
  if FIdObjLoc <> Value then Modified := true;
  FIdObjLoc := value;
end;

procedure TCustCtnHECMES50.SetCompressed (value : boolean);
begin
  if FCompressed = Value then exit;
{$ifndef hectorlib}
  ActiveProgressBar;
{$endif}
  try
    fTexte.Memory.Position := 0;
    if value then
       CompressStream (true,true,fTexte.Memory,false,true,progress)
    else
       DeCompressStream (true,true,fTexte.Memory,false,true,progress);
  finally
{$ifndef hectorlib}
    DesactiveProgressbar;
{$endif}
  end;
  Modified := true;
  FCompressed := value;
end;

procedure TCustCtnHECMES50.Progress(Sender: TObject);
begin
  if sender is TDecompressionStream then
     begin
//       ProgressBar (trunc (100*foldTextSize/ftexte.Size));
       with TDecompressionStream (sender) do
       begin
{$ifndef hectorlib}
         ProgressBar (trunc (100*position/ftexte.Size));
{$endif}
       end;
     end;

  foldTextSize := ftexte.size;
{$ifndef hectorlib}
  if FCompressed then
     MessageStatusBar (cSBAction, 'Decompresse : '+IntToStr(ftexte.Size div 1000)+' ko')
   else
     MessageStatusBar (cSBAction, 'Compresse : '+IntToStr(ftexte.Size div 1000)+' ko')
{$endif}
end;

class procedure TCustCtnHECMES50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Texte') do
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

procedure TCustCtnHECMES50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECMES50.DoReport(report:Tcomponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    SautLigne;
    EcritTexteStream (FTexte.Memory);
    SautLigne;
    SautLigne;
  end;
{$endif}
end;

class function TCustCtnHECMES50.GetCtnClassID: string;
begin
  Result := '{246C2F53-C044-495F-AE3E-4ADD3B91B6AB}';
end;

function TCtnHECMES50.GetTableName : String;
begin
  Result := 'HECMES50';
end;

function TCtnHECMES50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECMES50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECMES50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECMES50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECMES50,TCtnHECMES50]);
  except
  end;

  RegisterInformationForm (IDInfoDescriptionMesures,nil,tfPetit,'',TCtnHecMes50);
  RegisterInformationForm (IDInfoDescriptionObjets,nil,tfPetit,'',TCtnHecMes50);
//  RegisterInformationForm (IDInfoDescriptionCulture,nil,tfPetit,'',TCtnHecMes50);
//  RegisterInformationForm (IDInfoDescriptionElevage,nil,tfPetit,'',TCtnHecMes50);
  RegisterInformationForm (IDInfoObservationsGenerales,nil,tfPetit,'',TCtnHecMes50);

finalization
  UnRegisterInformationForm (IDInfoDescriptionMesures);
  UnRegisterInformationForm (IDInfoDescriptionObjets);
//  UnRegisterInformationForm (IDInfoDescriptionCulture);
//  UnRegisterInformationForm (IDInfoDescriptionElevage);
  UnRegisterInformationForm (IDInfoObservationsGenerales);
end.
