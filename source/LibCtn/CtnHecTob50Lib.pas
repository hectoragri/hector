{ 08/05/2018 22:32:39 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/01/2015 13:31:48 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 15/06/2012 23:06:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/03/2012 19:39:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:08:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 19/03/2007 17:29:14 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 21/02/2005 14:57:06 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/11/2004 09:53:29 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 12/10/2004 15:54:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 08/10/2004 17:04:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/10/2004 19:24:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 08/01/2004 18:46:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 12:16:37 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11/04/2003 16:22:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 11/04/2003 14:45:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$INCLUDE Directives.pas}
unit CtnHecTob50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
{$ifndef Hectorlib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  CtnHecVen50Lib,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTOB50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FIdElement: longint;
    FIdTypeObjet : longint;
    FDateCreation : TDate;
    FNom : AnsiString;
    FNomProvisoire : AnsiString;
    FIdObtenteur : longint;
    FIdDistributeur : longint;
    FIdSpecification : longint;
    FIdPloidie : longint;
    FDescription : AnsiString;
    FAnneeInscription : TDate;
    FReInscription : TDate;
    FCodeGEVES : AnsiString;
    FCodeGNIS : AnsiString;
    FInternet : Boolean;
    FAnneeResiliation : TDate;
    fVisibleDictionnaire : boolean;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdElement (value : longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdElement : longint read FIdElement write SetIdElement;
    Property IdTypeObjet : longint read FIdTypeObjet write FIdTypeObjet;
    Property DateCreation : TDate read FDateCreation write FDateCreation;
    Property Nom : AnsiString read FNom write FNom;
    Property NomProvisoire : AnsiString read FNomProvisoire write FNomProvisoire;
    Property IdObtenteur : longint read FIdObtenteur write FIdObtenteur;
    Property IdDistributeur : longint read FIdDistributeur write FIdDistributeur;
    Property IdSpecification : longint read FIdSpecification write FIdSpecification;
    Property IdPloidie : longint read FIdPloidie write FIdPloidie;
    Property Description : AnsiString read FDescription write FDescription;
    Property AnneeInscription : TDate read FAnneeInscription write FAnneeInscription;
    Property ReInscription : TDate read FReInscription write FReInscription;
    Property CodeGEVES : AnsiString read FCodeGEVES write FCodeGEVES;
    Property CodeGNIS : AnsiString read FCodeGNIS write FCodeGNIS;
    Property Internet : Boolean read FInternet write FInternet;
    Property AnneeResiliation : TDate read FAnneeResiliation write FAnneeResiliation;
    Property VisibleDictionnaire : Boolean read FVisibledictionnaire write FVisibleDictionnaire;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_IdTypeObjet : longint read FIdTypeObjet write FIdTypeObjet;
    Property _03_DateCreation : TDate read FDateCreation write FDateCreation;
    Property _04_Nom : AnsiString read FNom write FNom;
    Property _05_NomProvisoire : AnsiString read FNomProvisoire write FNomProvisoire;
    Property _06_IdObtenteur : longint read FIdObtenteur write FIdObtenteur;
    Property _07_IdDistributeur : longint read FIdDistributeur write FIdDistributeur;
    Property _08_IdSpecification : longint read FIdSpecification write FIdSpecification;
    Property _09_IdPloidie : longint read FIdPloidie write FIdPloidie;
    Property _10_Description : AnsiString read FDescription write FDescription;
    Property _11_AnneeInscription : TDate read FAnneeInscription write FAnneeInscription;
    Property _12_ReInscription : TDate read FReInscription write FReInscription;
    Property _13_AnneeResiliation : TDate read FAnneeResiliation write FAnneeResiliation;
    Property _14_CodeGEVES : AnsiString read FCodeGEVES write FCodeGEVES;
    Property _15_CodeGNIS : AnsiString read FCodeGNIS write FCodeGNIS;
    Property _16_IdElement : longint read FIdElement write SetidElement;
    Property _17_Internet : Boolean read FInternet write FInternet;
    Property _20_VisibleDictionnaire : Boolean read FVisibledictionnaire write FVisibleDictionnaire;
  public
    function GetDerniereVente : TCustCtnHecVen50;
  end;


  (* Classe composant *)
type
  TCtnHECTOB50 = class(TCustCtnHECTOB50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnNodes (value : boolean); override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    procedure Store; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

{$ifndef Hectorlib}
type
  TDBCustomLookupComboBoxTOB = class(TDBTableLookupComboBox)
  private
    FInternalOnCloseUp : TNotifyEvent;
    procedure CMExit(var Message: TWMNoParams); message CM_EXIT;
  protected
    procedure DoUpdate (Sender : TObject); override;
  public
    constructor Create (AOwner : TComponent); override;
    procedure DoOnCloseUp (Sender : TObject);
  end;
{$endif}

function LitNomObjet (CleRecd : AnsiString; var NomObjet : AnsiString) : boolean;
  {-Lit un nom d'objet dans la base}
  
function LitCodeObjet (var CleRecd : AnsiString; var NomObjet : AnsiString) : boolean;
  {-Lit un code objet et le nom exact d'objet dans la base}

function IdElementToCodeObjet (IdValue : longint): AnsiString;
  {-Lit un nom d'objet dans la base}

function LitCodeGEVES (CleRecd : AnsiString; var GEVES : AnsiString) : boolean;
  {-Lit un code GEVES d'objet dans la base}

function LitIdObtenteur (CleRecd : AnsiString) : integer;

function LitAnneePremiereExperimentation (CleRecd : AnsiString) : AnsiString;

procedure Register;

implementation

uses
  Variants,CtnConsts,CtnDBTools,IDDictios,Dictios,CtnHecSem50Lib,
  MemoryDataset,CtnHecNiv50Lib,CtnHecPho50Lib,CtnHecHtmlDocLib,
  constantes;

constructor TCustCtnHECTOB50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

procedure TCustCtnHECTOB50.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECTOB50.SetIdElement (value : longint);
begin
  if FIdElement <> Value then Modified := true;
  FIdElement := value;
end;

class procedure TCustCtnHECTOB50.SetupFieldsProperties;
begin
   with FieldInfoByName ('Identobj') do
   begin
     Visible := true;
     ReadOnly := true;
     DisplayWidth := 30;
     DisplayLabel := 'Code de la variété';
     Dictionary := diDicVide;
     Size := 8;
   end;
   with FieldInfoByName ('IdElement') do
   begin
     Visible := true;
     ReadOnly := true;
     DisplayLabel := 'Libellé de la variété';
     Dictionary := diDicVarietes;
   end;
   with FieldInfoByName ('IdTypeObjet') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stDateCreation) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Date création';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Nom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := true;
     DisplayWidth := 30;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
//     Dictionary := diDicVarietes;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('NomProvisoire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom provisoire';
     EditMask := '';
     Visible := true;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('IdObtenteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Obtenteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicObtenteur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdDistributeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Distributeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDistributeur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdSpecification') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Spécification CTPS';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSpecificationCTPS;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdPloidie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Ploïdie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicPloidie;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('AnneeInscription') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année Inscription';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('ReInscription') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année Réinscription';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('AnneeResiliation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Derniére commercialisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('CodeGEVES') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Code GEVES';
     EditMask := '00000000';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('CodeGNIS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Code GNIS';
//     EditMask := '000-000>A';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('internet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Publié sur internet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('visibleDictionnaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Visible dans les listes déroulantes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
end;

procedure TCustCtnHECTOB50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECTOB50.GetDerniereVente : TCustCtnHecVen50;
var
  i : integer;
  o : TCustCtnHecVen50;
  idordre : integer;

begin
  Result := nil;
  idOrdre := 0;
  for i := 0 to CountElement -1 do
  begin
    o := ObjectItems[i] as TCustCtnHecVen50;
    if idOrdre < o.IdOrdre then
       begin
         Result := o;
         idOrdre := o.IDORDRE;
       end;
  end;
end;

function TCtnHECTOB50.GetTableName : String;
begin
  Result := 'HECTOB50';
end;

function TCtnHECTOB50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHecTOB50.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TMasterCtnHECPHO50.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

procedure TCtnHecTOB50.Store;
var
  Obj : TCtnHECHTMLDOC;
  Modif : boolean;

begin
  Modif := Modified;
  if IdElement = 0 then
     IdElement := Dictionnaires.LibelleToID(iddic[diDicVarietes],cLangage,0,Nom,Self.AliasDatabase);
  inherited Store;
  if not Modif then exit;
  try
    Obj := TCtnHECHTMLDOC.CreateWithDataset (nil);
    try
    if self.Internet then
       begin
         Obj.IdentObj := self.IdentObj;
         Obj.Load;
         Obj.IdentObj := self.IdentObj;
         Obj.TypeDoc := 'html';
         Obj.INDEXER := true;
         Obj.INDEXERDOC := true;
         Obj.INDEXERTAG := true;
         Obj.VisibleCherche := true;
         Obj.DATEMODIFICATION := Now;
         Obj.URL := '/apps/carteidentite/carteidvar.asp';
         Obj.UtiliserURL := false;
         Obj.Source := 'ITB';
         Obj.Description.AsString := self.Nom;
         Obj.AbstractDoc.AsString := 'Carte d''identité de la variété';
         Obj.Doc.AsString := '<html><head><META NAME="Keywords" CONTENT="'+
         self.Nom+','+
         AttributeByName ('IdObtenteur').AsDictioItem +','+
         AttributeByName ('idDistributeur').AsDictioItem+','+
         AttributeByName ('idSpecification').AsDictioItem+','+
         AttributeByName ('idPloidie').AsDictioItem+','+
         '"><title></title></head></html>';
         Obj.Modified := true;
         Obj.Store;
       end
     else
       begin
         Obj.IdentObj := self.IdentObj;
         Obj.Load;
         if Obj.LoadResult then
            begin
              Obj.VisibleCherche := false;
              Obj.Modified := true;
              Obj.Store;
            end;
       end;
    finally
      Obj.Free;
    end;
  except
  end;
end;


procedure TCtnHecTOB50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecVen50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       Ctnlist.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECTOB50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOB50;
end;

function IdElementToCodeObjet (IdValue : longint): AnsiString;
  {-Lit un nom d'objet dans la base}
var
  DescVarTemp : TCtnHECTOB50;

begin
  Result := '';
  DescVarTemp := TCtnHECTOB50.CreateWithDataset (nil);
  try
    with DescVarTemp do
    begin
      Locate ('IdElement',IdValue);
      if LoadResult then
         Result := IdentObj;
    end
  finally
    DescVarTemp.Free;
  end;
end;

function LitNomObjet (CleRecd : AnsiString; var NomObjet : AnsiString) : boolean;
  {-Lit un nom d'objet dans la base}
var
  DescVarTemp : TCtnHECTOB50;

begin
  Result := false;
  DescVarTemp := TCtnHECTOB50.CreateWithDataset (nil);
  try
    with DescVarTemp do
    begin
      IdentObj := CleRecd;
      Load;
      if LoadResult then NomObjet := Nom
        else
         NomObjet := '';
      Result := LoadResult;
    end;
  finally
    DescVarTemp.Free;
  end;
end; {LitNomObjet}

function LitCodeObjet (var CleRecd : AnsiString; var NomObjet : AnsiString) : boolean;
  {-Lit un code objet et le nom exact d'objet dans la base}
var
  DescVarTemp : TCtnHECTOB50;

begin
  Result := false;
  DescVarTemp := TCtnHECTOB50.CreateWithDataset (nil);
  try
    with DescVarTemp do
    begin
      IdentObj := CleRecd;
      Locate ('nom',VarArrayOf([UpperCase(nomobjet)]));
      if LoadResult then
         begin
           CleRecd := IdentObj;
           NomObjet := Nom;
         end
        else
         NomObjet := '';
      Result := LoadResult;
    end;
  finally
    DescVarTemp.Free;
  end;
end; {LitNomObjet}

function LitIdObtenteur (CleRecd : AnsiString) : integer;
var
  DescVarTemp : TCtnHECTOB50;

begin
  DescVarTemp := TCtnHECTOB50.CreateWithDataset (nil);
  try
    with DescVarTemp do
    begin
      IdentObj := CleRecd;
      Load;
      if LoadResult then Result := IdDistributeur
        else
         Result := 0;
//      Result := LoadResult;
    end;
  finally
    DescVarTemp.Free;
  end;
end;

function LitCodeGEVES (CleRecd : AnsiString; var GEVES : AnsiString) : boolean;
  {-Lit un code GEVES d'objet dans la base}
var
  DescVarTemp : TCtnHECTOB50;

begin
  Result := false;
  DescVarTemp := TCtnHECTOB50.CreateWithDataset (nil);
  try
    with DescVarTemp do
    begin
      IdentObj := CleRecd;
      Load;
      if LoadResult then CodeGEVES := CodeGEVES
        else
         CodeGEVES := '';
      Result := LoadResult;
    end;
  finally
    DescVarTemp.Free;
  end;
end; {LitCodeGEVES}

function LitAnneePremiereExperimentation (CleRecd : AnsiString) : AnsiString;
var
  Q : TMemoryDataset;
begin
  Result := '';
  {$ifndef UseSoapOnly}
  q := TMemoryDataset.Create(nil);
  try
    Q.SelectSQL.Text := 'SELECT first 1 DISTINCT  H.ANNEE  FROM HECBIB50 H, HECNIV50 H1 WHERE '+
    '((strpos(''7'',H.CODEPROTOCOLE) = 1) OR  (strpos(''9'',H.CODEPROTOCOLE) = 1)) '+
    ' and (H.CODEPROTOCOLE<>''980'') and (H.CODEPROTOCOLE<>''981'') '+
    ' and (h.codeprotocole<>''701'') and (h.codeprotocole<>''702'') and (h.codeprotocole<>''703'') '+
    'AND (H1.IDENTOBJ = H.IDENTOBJ) AND (H1.CODENFACTEUR ='''+CleRecd+''') ORDER BY H.cleANNEE deSC ';

    CreateQuery (nil,q,stAliasHector_Local,nil);
    q.Active := true;
    Result := Q.Fieldbyname('annee').AsString;
  finally
    Q.Free;
  end;
{$endif}
end;


 //*********************************************
 //                Lookups
 //*********************************************
{$ifndef Hectorlib}
constructor TDBCustomLookupComboBoxTOB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
(*
  CreateQuery (self,LkupDataset,stAliasHector_Local,nil);
  with LkupDataset do
  begin
    TransactionActive;
    if not Active then
       begin
       end;
  end;
*)
{$endif}
  LkupDataset.Active := true;
  ListSource := ListDataSource;
  KeyField := 'Identobj';
  Listfield := 'Nom;Identobj';
  DropDownWidth := 350;
  DropdownRows := 20;
  DropDownAlign := daRight;
  Color := clYellow;

  FInternalOnCloseup := OnCloseUp;
  OnCloseUp := DoOnCloseUp;
{$endif}
end;

procedure TDBCustomLookupComboBoxTOB.DoOnCloseUp(Sender : TObject);
begin
  DoUpdate (sender);
  if Assigned (FInternalOnCloseup) then
     FInternalOnCloseUp (self);
end;

procedure TDBCustomLookupComboBoxTOB.DoUpdate(Sender : TObject);
var
  N : AnsiString;
  ObjTmp : TCustomCtnObject;
  Refr : boolean;

begin
{$ifndef UseSoapOnly}
  N := LkupDataset.FieldByName ('Nom').AsString;
  Refr := false;

  ObjTmp := GetCtnObjectFromComponent (Owner);
  if ObjTmp  is TCustCtnHecSem50 then
     begin
       if TCustCtnHecSem50 (ObjTmp).Nom <> N then
          begin
            Refr := true;
            with TCustCtnHecSem50 (ObjTmp) do
            begin
              Nom := N;
              IdEchantillon := 0;
            end;
          end;
     end
   else
  if ObjTmp  is TCustCtnHecNiv50 then
     begin
       if TCustCtnHecNiv50 (ObjTmp).Nom <> N then
          begin
            Refr := true;
            with TCustCtnHecNiv50 (ObjTmp) do
            begin
              Nom := N;
              IdEchantillon := 0;
            end;
          end;
     end;
     
  if Assigned (ObjTmp) then
     if Refr then
        ObjTmp.Refresh;
{$endif}
end;

procedure TDBCustomLookupComboBoxTOB.CMExit(var Message: TWMNoParams);
begin
  inherited;
  DoUpdate (self);
end;
{$endif}

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECTOB50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOB50,TCtnHECTOB50]);
  except
  end;
end.
