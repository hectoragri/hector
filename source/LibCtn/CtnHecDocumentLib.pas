{ 07/07/2013 22:12:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/12/2011 17:05:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 11/07/2011 22:04:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 14/08/2010 23:41:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/08/2010 21:24:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 23/07/2010 19:16:27 (GMT+2:00) > [escriou2] checked in   }
{ 07/06/2010 00:03:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 06/06/2010 13:07:20 (GMT+2:00) > [escriou2] checked in   }
unit CtnHecDocumentLib;
{$ifdef AppliItbNet}
{$define uselistView}
{$endif}
{$ifdef AppliHector}
{$define uselistView}
{$endif}

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef UseListView}
  JvListView,ComCtrls,
{$endif}
  DB, HeCtn;


type
  TMasterCtnHECDOCument = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : string;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value:string);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : string read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : string read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  Public
    procedure AddFile (const aFilename : string);
{$ifdef UseListView}
    procedure AsListItems (ListItem : TListView);
{$endif}
  end;

  TCtnHECDOCument = class;
  TCustCtnInfoHECDOCument = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : string;
    FIdObjLoc : longint;
    FIdObj : word;
    FIDRECORD : longint;
    FTYPEDOC : string;
    FDOCSIZE : longint;
    FDATEMODIFICATION : TDATETime;
    FIdAuteur : longint;
    FSrcFileName : TFileName;
    fTypeName : string;
    fImageIndex :integer;
    fDescription : TCtnMemoField;
    procedure SetIDENTOBJ (Value : string);
    procedure setSrcFileName (value : TFileName);
    procedure setIdObj(const Value: word);
    procedure setIdObjLoc(const Value: longint);
  protected
    { Déclarations protégées }
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : string read FIDENTOBJ write SetIDENTOBJ;
    Property IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property IdObj : word read FIdObj write setIdObj;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    property DATEMODIFICATION : TDATETime read FDATEMODIFICATION write FDATEMODIFICATION;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    property SrcFileName : TFileName read FSrcFileName write setSrcFileName;
    Property TYPEDOC : string read FTYPEDOC write FTYPEDOC;
    Property DOCSIZE : longint read FDOCSIZE write FDOCSIZE;
    Property Description : TCtnMemoField read FDescription write FDescription;
    property TypeName : string read FTypeName write FTypeName;
    property IconIndex : integer read fImageIndex write fImageindex;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property LoadResult;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : string read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property _03_IdObj : word read FIdObj write setIdObj;
    Property _06_IDRECORD : longint read FIDRECORD write FIDRECORD;
    property _07_DATEMODIFICATION : TDATETime read FDATEMODIFICATION write FDATEMODIFICATION;
    property _11_SrcFileName : TFileName read FSrcFileName write setSrcFileName;
    Property _30_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _51_TYPEDOC : string read FTYPEDOC write FTYPEDOC;
    Property _70_DOCSIZE : longint read FDOCSIZE write FDOCSIZE;
    Property _80_Description : TCtnMemoField read FDescription write FDescription;
    property _85_TypeName : string read FTypeName write FTypeName;
    property _90_IconIndex : integer read fImageIndex write fImageindex;
  public
    function Document : TCtnHecDocument;
    function DisplayName : string;
    function FileExtension : string;
    function FileNameWithoutExtension : string;
  end;

  TCtnInfoHECDOCument = class(TCustCtnInfoHECDOCument)
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
    function GetChildCtnClass : TCtnClass; override;
  public
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
  end;

  TCtnHECDOCument = class(TCtnInfoHECDOCument)
  private
    { Déclarations privées }
    FDOC : TCtnBlobField;
  protected
  public
    { Déclarations publiques }
    Property DOC : TCtnBlobField read FDOC write FDOC;
    procedure AddFile (const AFileName : string);
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property LoadResult;
    property ReadWrite;
    property OnAfterLoad;
    Property _50_DOC : TCtnBlobField read FDOC write FDOC;
  public
    function SaveToFile  (const AFileName : string) : boolean; overload;
  end;

procedure Register;

resourceString
   stAuteurDocument= 'Auteur du document';
   stSourceDocument= 'Source du document';
   stTypeDocument= 'Type document';
   stDateModification= 'Date modification';
   stTailleDocument= 'Taille document';
   stDescription= 'Titre / Description';
   stUrlDocument= 'Url document';
   stVisibleRecherche= 'Visible dans la recherche';
   stValidationSouhaite= 'Validation souhaitée';
   stResponsableValidation= 'Responsable de la validation';
   stUrlRecherche= 'Utiliser Url dans le résultat recherche';
   stIndexerDescription= 'Indexer description';
   stIndexerDocument= 'Indexer document';
   stIndexertitre= 'Indexer balise titre';
   stIndexerKeyWord= 'Indexer balise Keywords';
   stUrlImage= 'Url des images';
   stLierUrlImage= 'Lier les Url image';
   stStockerImageBase= 'Stocker les image dans la base';
   stResume= 'Résumé texte ou html';
   stEmailContact= 'e-mail contact auteur';
   stSourceFichierJoint= 'Source du fichier joint';
   stFichierJointTelechargeable= 'Fichier joint téléchargeable';
   stPrioriteCherche= 'Priorité d''affichage recherche';
   stAutoOpen= 'Ouverture directe du document téléchargeable';
   stAddDownloadLink= 'Afficher le lien du document téléchargeable avec le résumé';
   stSiteMap= 'Créer une référence Google SiteMap';
   stSourceAbstract= 'Source du fichier de résumé';

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,
{$ifdef usewptools}
  WPrteDefs,
{$endif}
  ShellApi,JclFileUtils,CtnSysTools;

{$ifdef UseListView}

function GetShellImage(aFileName : string; Large, Open: Boolean): Integer;
var
  FileInfo: TSHFileInfo;
  Flags: Integer;
begin
  FillChar(FileInfo, SizeOf(FileInfo), #0);
  Flags := SHGFI_SYSICONINDEX or SHGFI_ICON;
  if Open then Flags := Flags or SHGFI_OPENICON;
  if Large then Flags := Flags or SHGFI_LARGEICON
  else Flags := Flags or SHGFI_SMALLICON;
  SHGetFileInfo(PChar(aFileName),
                0,
                FileInfo,
                SizeOf(FileInfo),
                Flags);
  Result := FileInfo.iIcon;
end;
//function GetFileNameIcon(const FileName: string; Flags: Cardinal = 0): HICON;
{$endif}

{ TMasterCtnHECDOCument }

procedure TMasterCtnHECDOCument.AddFile(const aFilename: string);
var
  o : TCustCtnInfoHecDocument;
  d : TCtnHecDocument;

begin
  o := self.LCreateAndAddCtnObject as TCustCtnInfoHecDocument;
  o.modified := false;
  o.Document.AddFile(aFileName);

  o.TYPEDOC := o.Document.TYPEDOC;
  o.DOCSIZE := o.Document.DOCSIZE;
  o.DATEMODIFICATION := o.Document.DATEMODIFICATION;
  o.SrcFileName := o.Document.SrcFileName;
{$ifdef UselistView}
  o.document.TypeName :=  FileGetTypeName(aFileName);
  o.TypeName :=  o.Document.TypeName;
  o.document.IconIndex := GetShellImage(o.srcfileName, false, False);
  o.iconIndex := o.Document.IconIndex;
{$endif}
end;

{$ifdef UseListView}

procedure TMasterCtnHECDOCument.AsListItems(ListItem: TListView);
var
  i : integer;
  Flags: Integer;

  procedure Ajoute (Item : TCustCtnInfoHecDocument); far;
  var
    IT,itTemp : TListItem;
    O : word;
    C : string [2];
    j : integer;

  begin
    with Item do
    begin
      IT := ListItem.Items.Add;
      It.Caption := DisplayName;
      It.ImageIndex := fImageIndex;

(*
  Flags := SHGFI_TYPENAME or SHGFI_SYSICONINDEX or SHGFI_ICON;
  if Open then Flags := Flags or SHGFI_OPENICON;
  if Large then Flags := Flags or SHGFI_LARGEICON
  else Flags := Flags or SHGFI_SMALLICON;
*)

//      it.ImageIndex := GetFileNameIcon(DisplayName, Flags);
//      it.ImageIndex := GetShellImage('icons\icon'+ExtractFileExt (srcfileName), Listitem.ViewStyle = vsIcon, False);
      it.ImageIndex := GetShellImage(ExtractFileName(srcfileName), Listitem.ViewStyle = vsIcon, False);

      if ListItem.ViewStyle <> vsReport then Exit;

      It.SubItems.Add(Format('%f mo', [DocSize/(8*1024*1024)]));

      It.SubItems.Add(fTypeName);
      try
        It.SubItems.Add(DateToStr (DateModification));
      except
      end;
    end;
  end;

begin
  if ListItem = nil then  exit;

  ListItem.Items.BeginUpdate;
  try
    ListItem.Items.Clear;

    for i := 0 to CountElement -1 do
      Ajoute (ObjectItems[i] as TCustCtnInfoHecDocument);
  finally
    ListItem.Items.EndUpdate;
  end;
end;
{$endif}

constructor TMasterCtnHECDOCument.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 2;
end;

class function TMasterCtnHECDOCument.GetCtnClassID: string;
begin
  Result := '{83BE3B0A-1CCC-4ADB-9826-569CECBBC0EA}';
end;

procedure TMasterCtnHECDOCument.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnInfoHecDocument.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECDOCument.SetIdentObj(Value: string);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECDOCument.SetupFieldsProperties;
begin
  inherited;

end;


constructor TCustCtnInfoHECDOCument.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := 'Idobj';
  KeyFieldCount := 3;
end;

function TCustCtnInfoHECDOCument.DisplayName: string;
begin
  Result := extractFileName (fsrcFileName);
end;

function TCustCtnInfoHECDOCument.Document: TCtnHecDocument;
begin
  result := GetNodeByClassName('tCtnHecDocument') as TCtnHecDocument;
  if result = nil then
     begin
       Result := AddNode('TCtnHecDocument',true) as TCtnHecDocument;
     end;

  Result.IdentObj := Identobj;
  Result.IdObjLoc := idObjLoc;
  Result.IdObj := IdObj;
//  Result.FillCtnMasterFields(self,nil);
end;

function TCustCtnInfoHECDOCument.FileExtension: string;
begin
  Result := sysutils.ExtractFileExt(fsrcFileName);
end;

function TCustCtnInfoHECDOCument.FileNameWithoutExtension: string;
var
  s : string;

begin
  s := ExtractFileName(fsrcFileName);
  Result := copy (s,1,pos(FileExtension,s)-1);
end;

class function TCustCtnInfoHECDOCument.GetCtnClassID: string;
begin
  Result := '{93F06958-5891-4E20-9050-95204F1C7947}';
end;

procedure TCustCtnInfoHECDocument.SetIDENTOBJ (Value : string);
begin
  if not Modified then
     if Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnInfoHECDOCument.setIdObj(const Value: word);
begin
  if not Modified then
     if Value <> FIdObj then Modified:=True;
  FIdObj := Value;
end;

procedure TCustCtnInfoHECDOCument.setIdObjLoc(const Value: longint);
begin
  if not Modified then
     if Value <> FIdObjLoc then Modified:=True;
  FIdObjLoc := Value;
end;

procedure TCustCtnInfoHECDOCument.setSrcFileName(value: TFileName);
begin
  if not Modified then
     if Value <> FsrcFileName then Modified:=True;
  FSrcFileName := Value;
end;

procedure TCustCtnInfoHECDocument.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

function TCtnInfoHecDocument.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnInfoHecDocument;
end;

function TCtnInfoHECDocument.GetTableName : string;
begin
  Result := 'HECDOCUMENT';
end;

function TCtnInfoHECDocument.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasHector_Base;
end;

procedure TCtnHECDOCument.AddFile (const AFileName : string);
var
  D2 : TDateTime;

begin
  SrcFileName := AfileName;
  TypeDoc := Lowercase(ExtractFileExt(srcFileName));
  Doc.LoadFromFile(srcFileName);
  DocSize := Doc.Size;
  GetFileLastWrite (aFileName,d2);
  DATEMODIFICATION := d2;
end;

function TCtnHECDOCument.SaveToFile(const AFileName: string): boolean;
begin
  Load;
  fDoc.Position := 0;
  fDoc.SaveToFile(AFileName);
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHecDocument,TCtnHECDOCument,TCtnInfoHECDocument]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHecDocument,TCtnHECDOCument,TCtnInfoHECDocument]);
  except
  end;
end.

