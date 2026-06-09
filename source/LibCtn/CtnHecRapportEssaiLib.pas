{ 13/01/2016 23:08:03 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 17/03/2014 09:14:45 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 17/01/2011 23:07:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:21:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:18:30 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:18:10 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecRapportEssaiLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,ComCtrls,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)

type
  TMasterCtnHECRapportEssai = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    property onAfterLoad;
   public
    procedure AddNodes (ATreeView : TTreeView; ANode : TTreeNode);
    procedure RefreshNodes (ATreeView : TTreeView; ANode : TTreeNode);
  end;

type
  TCustCtnHECRapportEssai = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FDateCreation : TDateTime;
    FTitre : AnsiString;
    fIdAuteur : longint;
    FDescription : TCtnRTFMemoField;
//    FTexte : TCtnMemoField;
    FIdTypeAcces : longint;
    FInternet : boolean;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdObjLoc (value : longint);
    function GetDateCreation : TDateTime;
  protected
    function GetObjectName : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write SetIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    property DateCreation : TDateTime read GetDateCreation write fDateCreation;
    property Titre : AnsiString read ftitre write ftitre;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property Description : TCtnRTFMemoField read FDescription write FDescription;
//    Property Texte : TCtnMemoField read FTexte write FTexte;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property Internet : boolean read FInternet write FInternet;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write SetIdObjLoc;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    property _04_DateCreation : TDateTime read GetDateCreation write fDateCreation;
    property _05_Titre : AnsiString read ftitre write ftitre;
    Property _06_Description : TCtnRTFMemoField read FDescription write FDescription;
    Property _07_IdAuteur : longint read FIdAuteur write FIdAuteur;
//    Property _17_Texte : TCtnMemoField read FTexte write FTexte;
    Property _10_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _11_Internet : boolean read FInternet write FInternet;
   public
    procedure DoReport (Report : TComponent); override;
    function NodeName : AnsiString;
  end;


  (* Classe composant *)
type
  TCtnHECRapportEssai = class(TCustCtnHECRapportEssai)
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
  public
    procedure SauveRapport (const AIdentobj,ATitre,ADescription : AnsiString; Editeur : TComponent; Auteur : longint);
  end;


procedure Register;

implementation

uses
  CtnDBTools,IDDictios,Dictios,
{$ifdef usewptools}
  WprteDefs,
  WPctrRich,
{$endif}
  CtnHecMes50Lib,
  Constantes,CtnSysTools,CtnHECLOC50Lib,CtnConsts;

constructor TMasterCtnHECRapportessai.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECRapportEssai.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECRapportEssai.SetupFieldsProperties;
begin
end;

procedure TMasterCtnHecRapportEssai.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecrapportessai.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


procedure TMasterCtnHecRapportEssai.AddNodes (ATreeView : TTreeView; ANode : TTreeNode);
var
  i : integer;
  o : TCustCtnHecRapportEssai;
  n : TtreeNode;

begin
  for i := 0 to self.CountElement -1 do
  begin
    o := TCustCtnHecRapportEssai(ObjectItems[i]);

    n := ATreeView.Items.AddChild (ANode,o.nodename);
    n.Data := o;
  end;
end;

procedure TMasterCtnHecRapportEssai.RefreshNodes (ATreeView : TTreeView; ANode : TTreeNode);

  procedure SetNodetext (ANode : TTreeNode);
  var
    f : TCustomCtnObject;
    i : integer;

  begin
    if ANode.Data <> nil then
       begin
         f := TCustomCtnObject(ANode.Data);
//         if ANode.text <> TvStrEssaiListeNiveaux then
            ANode.Text := f.ObjectName;
       end;
    for i := 0 to ANode.Count -1 do
      SetNodeText(ANode.Item[i]);
  end;

begin
  ATreeView.Items.BeginUpdate;
  try
    SetNodeText (ANode);
  finally
    ATreeView.Items.EndUpdate;
  end;
end;


constructor TCustCtnHECRapportEssai.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
(*
  'left join hecuti50 uti on (reg.idauteur=uti.idutilisateur and uti.appli = ''HECTOR'') '+
    ' where idTypeacces= 0 or (idtypeacces='+IntToStr(idTypeAccesAuteur)+' and idauteur='+IntToStr(MadloginHector.Param.idutilisateur)+')';
// ITB
  if MadloginHector.Param.isITB then
     BREG.selectsql.add(  ' or (idTypeAcces = '+IntToStr(idTypeAccesGroupe)+' and strpos(uti.coderegion,''ABCDEILMNOSPRUXV'')<>0)')
   else
// SAS
     BREG.selectsql.add(  ' or (idTypeAcces = '+IntToStr(idTypeAccesGroupe)+' and strpos(uti.coderegion,''FGHJQT'')<>0)');
  BREG.selectsql.add(  ' order by Annee desc,IdentObj desc');
*)

end;

procedure TCustCtnHECRapportEssai.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECRapportEssai.SetIdObjLoc (value : longint);
begin
  if FIdObjLoc <> Value then Modified := true;
  FIdObjLoc := value;
end;

function TCustCtnHECRapportEssai.GetObjectName : String;
begin
  Result := NodeName;
end;

function TCustCtnHECRapportEssai.GetDateCreation : TDateTime;
begin
  Result := fDateCreation;
  if frac(Result) = 0 then
     Result := Result+0.25;
end;

class procedure TCustCtnHECRapportEssai.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdTypeAcces') do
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
   with FieldInfoByName ('Internet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Publiable sur internet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('titre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Titre';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('datecreation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date création';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd-mm-yy hh:mm:ss';
     EditFormat := '';
   end;
   with FieldInfoByName ('idauteur') do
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
   with FieldInfoByName ('Texte') do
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
   end;
   with FieldInfoByName ('description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Description';
     DisplayRows := 20;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECRapportEssai.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECRapportEssai.NodeName : AnsiString;
begin
  if titre = '' then
     Result := ''
   else
     Result := DateToStr(DateCreation)+'-'+TimeToStr(DateCreation) +'-'+Titre+'- ('+AttributeByName('idauteur').AsDictioitem+')';
end;

procedure TCustCtnHECRapportEssai.DoReport(report:Tcomponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    SautLigne;
    SautLigne;
    SautLigne;
  end;
{$endif}
end;

procedure TCtnHECRapportEssai.SauveRapport (const AIdentObj,ATitre,ADescription : AnsiString; Editeur : TComponent; Auteur : longint);
var
  ObjMes : TCtnHECMES50;

begin
  objMes := TCtnHECMES50.CreateWithDataset(self);
  try
{$ifdef usewptools}
    self.IdentObj := AIdentObj;
    DateCreation := now; //today;
    idauteur := auteur;
    idobjloc := GetNewId;
    idrecord := idobjLoc;
    self.titre := Atitre;
    self.description.AsString := ADescription;
    objMes.CtnMasterSource := self;
//    objmes.identobj := identobj;
//    objmes.idobjloc := idobjloc;
    objMes.Compressed := false;
    try
      objmes.texte.Memory.Position := 0;
      TWPRichText (Editeur).Savetostream(objmes.texte.Memory);
    except
    end;
    objMes.Compressed := true;
    Modified := true;
    Store;
//    objMes.store;
{$endif}
  finally
    objMes.Free;
  end;
end;

function TCtnHECRapportEssai.GetTableName : String;
begin
  Result := 'HECRAPPORTESSAI';
end;

function TCtnHECRapportEssai.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECRapportEssai.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRapportEssai;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECRapportEssai,TMasterCtnHECRapportEssai]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECRapportEssai,TCtnHECRapportEssai,TMasterCtnHECRapportEssai]);
  except
  end;
end.
