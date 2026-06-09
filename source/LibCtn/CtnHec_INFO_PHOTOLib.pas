{ 07/01/2017 13:36:40 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.104)  }
{ 26/06/2015 21:41:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 16/05/2015 23:59:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 21/08/2014 13:44:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 20/12/2011 00:21:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:07 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHec_INFO_PHOTOLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
  CtnDBCtrls,
{$endif}  
  Constantes,Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHEC_INFO_PHOTO = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDRECORD : longint;
    fLibelle : AnsiString;
    Fcle : AnsiString;
    fIdAuteur : integer;
    procedure SetIdentobj (value : AnsiString);
    procedure setIDOBJLOC(const Value: longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write setIDOBJLOC;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property Libelle : AnsiString read FLibelle write FLibelle;
    Property Cle : AnsiString read FCle write FCle;
    Property Idauteur : integer read fIdAuteur write FIdAuteur;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _01_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _02_IDOBJLOC : longint read FIDOBJLOC write setIDOBJLOC;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_Cle : AnsiString read FCle write FCle;
    Property _05_Libelle : AnsiString read FLibelle write FLibelle;
    Property _10_Idauteur : integer read fIdAuteur write FIdAuteur;
  end;


  (* Classe composant *)
type
  TCtnHEC_INFO_PHOTO = class(TCustCtnHEC_INFO_PHOTO)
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
  end;


{$ifdef AppliHector}
type
  TDBLookupDossierPhoto = class(TDBLookup)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}

procedure Register;

implementation

uses
{$ifdef AppliHector}
  UExpertImagePho,
{$endif}
  Ctnconsts,IDDictios,CtnDBTools;

constructor TCustCtnHEC_INFO_PHOTO.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TCustCtnHEC_INFO_PHOTO.SetupFieldsProperties;
begin
   with FieldInfoByName ('Libelle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Nom dossier photo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('cle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Code dossier photo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size := 8;
   end;
   with FieldInfoByName ('IdAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Identifiant auteur dossier';
     EditMask := '';
     Visible := true;
     Dictionary := diDicAuteursPhototheque;
     ChildLinkDictionary := '';
   end;
end;

class function TCustCtnHEC_INFO_PHOTO.GetCtnClassID: string;
begin
  result := '{5A91288C-1CA6-4F5B-B0DF-805142FE5744}';
end;

procedure TCustCtnHEC_INFO_PHOTO.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentobj := value;
end;

procedure TCustCtnHEC_INFO_PHOTO.setIDOBJLOC(const Value: longint);
begin
  if Value <> FIdObjloc then Modified := true;
  FIDOBJLOC := Value;
end;

function TCtnHEC_INFO_PHOTO.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHEC_INFO_PHOTO.GetTableName: String;
begin
   result:='HEC_INFO_PHOTO';
end;

function TCtnHEC_INFO_PHOTO.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHEC_INFO_PHOTO;
end;

{$ifdef AppliHector}
//TDBLookup
procedure TDBLookupDossierPhoto.DropDown;
begin
  with TExpertImagePho.Create (self) do
  try
    ChoixDossier := true;
    FreeTreeNode := false;
    CleAlbum := self.DataSource.DataSet.FieldByName('cle').AsString;
    Haut0.Caption := 'Choisir votre album';

    Self.ModalResult := ShowModal;
    if Self.ModalResult = mrOk then
       begin
        self.Text := AlbumName;
        self.DataSource.DataSet.FieldByName('cle').AsString := CleAlbum;
        self.DataSource.DataSet.FieldByName('libelle').AsString := AlbumName;
        self.DataSource.DataSet.FieldByName('idauteur').AsInteger := IdAuteurAlbum;

       end;
  finally
    Free;
  end;
end;
{$endif}


(*
                Application.CreateForm(TMadPhotos, MadPhotos);
                MadPhotos.ParamUser := MadLoginNet.Param;
                MadPhotos.Prepare;

uses
UdlgTreeView
unit VirtualTreeViewNode
UMADPhotos
  with TExpertImagePho.Create (self) do
  try
    if ShowModal = mrOk then
       begin
         BaliseImg := '{#imgphoto '
                     +'idphoto='+IntToStr(idrecordAlbum)+' ';

       end;
  finally
    Free;
  end;

procedure TfrmGestionMenu.btnAjouterRefClick(Sender: TObject);
var
  Node : TVTreeNode;
  i : integer;

begin
  if pcNetOrg.ActivePage = TSReference then
     begin
       i := SelectNode (self, TreeNodesWeb,'References');
       if i >= 0 then
          begin
            Node := TreeNodesWeb.searchNodeInt (i);
            SetREF.Append;
            SetREF.FieldByName('Libelle').AsString := Node.NomDossier;
            SetREF.FieldByName('IdKeyRef').AsInteger := Node.CleDossier;
            SetREF.Post;
          end;
     end
   else
  if pcNetOrg.ActivePage = TSAutorisations then
     begin
       ModifieDroit;
     end;
end;
*)

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHEC_INFO_PHOTO]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHEC_INFO_PHOTO,TCtnHEC_INFO_PHOTO]);
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHEC_INFO_PHOTO','libelle',TDBLookupDossierPhoto);
    RegisterCtnPropertyEditor('TCtnHEC_INFO_PHOTO','cle',TDBLookupDossierPhoto);
{$endif}
  except
  end;
  RegisterInformationForm (IDInfoPhotos,nil,tfPetit,'',TCtnHec_INFO_PHOTO);
finalization
  UnRegisterInformationForm (IDInfoPhotos);
end.
