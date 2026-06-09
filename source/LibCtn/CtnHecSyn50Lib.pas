{ 13/11/2016 19:37:35 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 12/11/2016 00:45:03 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 19/10/2016 22:50:00 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 12/10/2016 00:04:46 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/10/2015 11:01:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 21/10/2015 23:35:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.6)  }
{ 20/10/2015 00:29:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.6)  }
{ 18/10/2015 23:51:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 04/10/2015 22:41:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 01/10/2015 23:29:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 21/12/2014 21:05:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 17/01/2011 23:08:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 01/11/2010 23:10:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 16/05/2007 17:35:04 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 07/05/2003 10:57:28 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 18/03/2002 18:17:48 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:16:17 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{$include Directives.pas}
unit CtnHecSyn50Lib;

interface

uses
  Windows, Messages,
  SysUtils,Classes,
  Graphics,Controls,
  Forms,Dialogs,
  HeCtn,
  ObjetsEssaiLib,
{$ifndef UseSoapOnly}
{$ifdef UseFIBFIBPlus}
  FIBMadCtnHecSyn50Lib,
{$endif}
{$endif}
  CtnHecMoy50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECSYN50 = class;
  TMasterCtnHECSYN50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjFacteur : integer;
    FIdObjListe : integer;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetIdObjFacteur(Value : integer);
    function GetSyntheseDonnees (Index : integer) : TCustCtnHecSyn50;
  Protected
    Function GetTableName : String;Override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjFacteur : integer read FIdObjFacteur Write SetIdObjFacteur;
    Property IdObjListe:integer read FIdObjListe Write fIdObjListe;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _02_IdObjFacteur : integer read FIdObjFacteur Write SetIdObjFacteur;
  private
{$ifndef UseSoapOnly}
    FMadCloture : TMadClotureEssai;
{$endif}
  Public
    fIdRecordDonnee : integer;
    fIdTypeDonnee : integer;
    fFacteur : integer;
    procedure PrepareListe (NbDonnee,NbNiveaux: Integer);
    property SyntheseDonnees [index : integer] : TCustCtnHecSyn50 read GetSyntheseDonnees; Default;
    procedure Suppress; override;
    procedure SuppressDonnee(IdRecordDonnee,IdTypeDonnee,IdObjListe,idObjFacteur : integer);
    procedure Store; override;
    procedure StoreDonnee (Nod,IdtypeDonnee,IdObjListe : integer);
    function ChercheSYN (aIdObjListe,aidObjFacteur :integer) : TCustCtnHecSyn50;
  end;

  TCustCtnHECSYN50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjListe : integer;
    FIdObjFacteur : integer;
    FIdRecord : longint;
    FMoyTemoin : Double;
    FEcartType : Double;
    FMoyGenerale : Double;
    fddlre : integer;
    FRisque : Double;
    FMoyTemoin2 : Double;
    procedure setIdentObj(const Value: AnsiString);
    procedure setIdObjFacteur(const Value: integer);
    procedure SetIdObjListe(const Value: integer);
    procedure setEcartType(const Value: Double);
    procedure setMoyGenerale(const Value: Double);
    procedure setMoyTemoin(const Value: Double);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjListe : integer read FIdObjListe write SetIdObjListe;
    Property IdObjFacteur : integer read FIdObjFacteur write SetIdObjFacteur;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property MoyTemoin : Double read FMoyTemoin write setMoyTemoin;
    Property EcartType : Double read FEcartType write setEcartType;
    Property MoyGenerale : Double read FMoyGenerale write setMoyGenerale;
    Property Risque : Double read FRisque write FRisque;
    property NbDdlre : integer read fddlre write fddlre;
    Property MoyTemoin2 : Double read FMoyTemoin2 write FMoyTemoin2;
    procedure Store; override;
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
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjListe : integer read FIdObjListe write setIdObjListe;
    Property _02_IdObjFacteur : integer read FIdObjFacteur write setIdObjFacteur;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_MoyTemoin : Double read FMoyTemoin write FMoyTemoin;
    Property _05_EcartType : Double read FEcartType write FEcartType;
    Property _06_MoyGenerale : Double read FMoyGenerale write FMoyGenerale;
    Property _07_Risque : Double read FRisque write FRisque;
    property _08_Ddlre : integer read fddlre write fddlre;
    Property _10_MoyTemoin2 : Double read FMoyTemoin2 write FMoyTemoin2;
  private
    FIdTypeDonnee : longint;
    FSVRE : double;
    FEtr : double;
    FCV : double;
    FIDTestStatistique : longint;
    FMoyDonnee : TMoyenneDonnee;
    FListeMoyDonnee : TListeMoyenneDonnee;
    function GetMoyennesDonnee (index : integer): TMoyenneDonnee;
  public
//    function ListeMoyenne : TCustCtnHECMOY50;
    function _ListeMoyenne (index : integer) : TMoyenneDonnee;
    function ListeMoyennesDonnee : TListeMoyenneDonnee;
    procedure Prepare (AIdentObj : AnsiString; aIdObjListe : integer; AIdObjFacteur : word; NbNiv : integer);
    property ETR : double read FEtr write FEtr;
    property CV : double read FCV write FCV;
    property SVRE : double read FSVRE write FSVRE;
    // Gestion de la liste
    property MoyennesDonnee [index : integer] : TMoyenneDonnee read GetMoyennesDonnee;
  private
    FNbDonnees : integer;
    FNbNiveaux : integer;
    FColonneIndice : boolean;
  public
    IdRecordDonnee : integer;
    procedure PrepareListe (NbDonnees, NbNiv : integer);
    procedure ListPrepare (AIdentObj : AnsiString; AIdObjFacteur : word);
    procedure SetColonneIndice (indice : boolean);
    procedure Tri (Descendant : boolean);
  end;


  (* Classe composant *)
type
  TCtnHECSYN50 = class(TCustCtnHECSYN50)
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

procedure Register;

implementation

uses
  Variants,CtnDBTools,
  Constantes,IDDictios,
{$ifdef AppliHector}
	ObjetsBlocDefEssai,
{$endif}
  CtnConsts,
  CtnMasterHecTyp50Lib;
{$ifndef UseSoapOnly}
{$endif}


constructor TCustCtnHECSYN50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
end;

destructor TCustCtnHECSYN50.Destroy;
begin
  if Assigned (FMoyDonnee) then
     FMoyDonnee.Free;
  if Assigned (FListeMoyDonnee) then
     FListeMoyDonnee.Free;
  inherited Destroy;
end;

class procedure TCustCtnHECSYN50.SetupFieldsProperties;
begin
   with FieldInfoByName ('moytemoin') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Coefficient des témoins ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     Precision := 6;
   end;
   with FieldInfoByName ('moytemoin2') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Moyenne des témoins ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     Precision := 6;
   end;
   with FieldInfoByName ('ecartType') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Ecart type résiduel';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 6;
   end;
   with FieldInfoByName ('moyGenerale') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Moyenne générale de l''essai';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 6;
   end;
   with FieldInfoByName ('risque') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Signification (risque)';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 6;
   end;
   with FieldInfoByName ('ddlre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Degré liberté erreur résiduelle';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Precision := 6;
   end;
end;

procedure TCustCtnHECSYN50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECSYN50.ListeMoyennesDonnee : TListeMoyenneDonnee;
begin
  Result := FListeMoyDonnee;
end;

function TCustCtnHECSYN50.GetMoyennesDonnee (index : integer) : TMoyenneDonnee;
begin
  Result := FListeMoyDonnee [index];
end;

function TCustCtnHECSYN50._ListeMoyenne (index : integer) : TMoyenneDonnee;
begin
  Result := FMoyDonnee;
end;

procedure TCustCtnHECSYN50.Prepare (AIdentObj : AnsiString; aIdObjListe : integer; AIdObjFacteur : word; NbNiv : integer);
begin
  IdentObj := AIdentObj;
  IdObjFacteur := AIdObjFacteur;
  IdObjListe := aIdObjListe;

  FListeMoyDonnee := TListeMoyenneDonnee.Create (NbNiv);
end;

procedure TCustCtnHECSYN50.PrepareListe (NbDonnees, NbNiv : integer);
var
  IDON    : integer;
  SynTemp : TCustCtnHECSYN50;

begin
  FNbDonnees := NbDonnees-self.CountDetail;
  FNbNiveaux := NbNiv;
  FColonneIndice := false;
  for IDON := 1 to FNbDonnees do
  begin
    SynTemp := LCreateAndAddCtnDetail as TCustCtnHECSYN50;
    SynTemp.Prepare (IdentObj,idon,IdObjFacteur,FNbNiveaux);
    SynTemp.CreateCtnLink := true;
    synTemp.Modified := false;
  end;
end;

procedure TCustCtnHECSYN50.ListPrepare (AIdentObj : AnsiString; AIdObjFacteur : word);
var
  i : integer;

  procedure Prep (Item : TCustCtnHECSYN50);
  begin
    Item.Prepare (AIdentObj,i,AIdObjFacteur,FNbNiveaux);
  end;

begin
  for i := 0 to CtnParentList.count -1 do
    TCustCtnHECSYN50(CtnParentlist.ObjectItems[i]).Prepare (AIdentObj,i,AIdObjFacteur,FNbNiveaux);
//    Prep (TCustCtnHECSYN50(CtnParentlist.ObjectItems[i]));
end;

procedure TCustCtnHECSYN50.SetColonneIndice (Indice : boolean);
begin
  FColonneIndice := Indice;
end;

procedure TCustCtnHECSYN50.setEcartType(const Value: Double);
begin
  if FEcartType <> value then Modified := true;
  FEcartType := Value;
end;

procedure TCustCtnHECSYN50.setIdentObj(const Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := Value;
end;

procedure TCustCtnHECSYN50.setIdObjFacteur(const Value: integer);
begin
  if FIdObjFacteur <> value then Modified := true;
  FIdObjFacteur := Value;
end;

procedure TCustCtnHECSYN50.SetIdObjListe(const Value: integer);
begin
  if FIdObjliste <> value then Modified := true;
  FIdObjListe := Value;
end;

procedure TCustCtnHECSYN50.setMoyGenerale(const Value: Double);
begin
  if FMoyGenerale <> value then Modified := true;
  FMoyGenerale := Value;
end;

procedure TCustCtnHECSYN50.setMoyTemoin(const Value: Double);
begin
  if FMoyTemoin <> value then Modified := true;
  FMoyTemoin := Value;
end;

procedure TCustCtnHECSYN50.Tri (Descendant : boolean);
begin
  FListeMoyDonnee.Tri (Descendant);
end;

procedure TCustCtnHECSYN50.Store;
var
  i : integer;
{$ifndef UseSoapOnly}
  FMadCloture : TMadClotureEssai;
  fMSyn : TMasterCtnHECSYN50;
{$endif}
begin
  inherited Store;
//  if (not ReadWrite) then exit;

  if not Assigned (FListeMoyDonnee) then exit;
{$ifndef UseSoapOnly}
  FMadCloture := TMasterCtnHecSyn50(CtnParentList.CtnMaster).FMadCloture;
  fMSyn := TMasterCtnHECSYN50(CtnParentList.CtnMaster);
  try
    with FMadCloture.QMoy do
    for i:=  1 to FListeMoyDonnee.Count do
    begin
      with FListeMoyDonnee [i] do
      begin
        if (flisteMoyDonnee[i].valeur = -9999999) or (flisteMoyDonnee[i].IdObjNiveau=0) then  continue;
        First;
        if not Locate('identobj;idobjliste;idobjfacteur;idobjniveau',VarArrayOf([fmSyn.IdentObj,fMSyn.Idobjliste,fmSyn.IdObjFacteur,idobjniveau]),[]) then
           Append
          else
           Edit;

        FieldByName ('IdentObj').AsString := fMSyn.IdentObj;
        FieldByName ('IdobjListe').AsInteger := fMSyn.Idobjliste;
        FieldByName ('Idobjfacteur').AsInteger := fMSyn.Idobjfacteur;
        FieldByName ('Idobjniveau').AsInteger := Idobjniveau;
        FieldByName ('Idrecord').AsInteger := 0;
        FieldByName ('valeur').AsFloat := valeur;
        FieldByName ('valeurtemoin').AsFloat := ValeurTemoin;
        post;
      end;
    end;
  finally
  end;
{$endif}
end;

function TCtnHECSYN50.GetTableName : String;
begin
  Result := 'HECSYN50';
end;

procedure TCtnHecSyn50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecMoy50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := True;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECSYN50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSYN50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSYN50;
end;

function TMasterCtnHECSYN50.ChercheSYN(aIdObjListe,aidObjFacteur: integer): TCustCtnHecSyn50;
var
  i : integer;
  o : TCustCtnHECSYN50;

begin
  Result := nil;
  for i := 0 to CountElement-1 do
  begin
    o := ObjectItems[i] as TCustCtnHECSYN50;
    if (o.IdObjListe = aIdObjListe) and (o.FIdObjFacteur=aIdObjFacteur) then
       begin
         Result := o;
         Exit;
       end;

  end;
end;

constructor TMasterCtnHECSYN50.Create(AOwner: TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

destructor TMasterCtnHECSYN50.Destroy;
begin
{$ifndef UseSoapOnly}
    if Assigned (FMadCloture) then
       FMadCloture.Free;
{$endif}
  inherited Destroy;
end;

function TMasterCtnHECSYN50.GetSyntheseDonnees(Index: integer): TCustCtnHecSyn50;
begin
  Result := CtnList.ObjectItems [index-1] as TCustCtnHecSyn50;
end;

function TMasterCtnHECSYN50.GetTableName: String;
begin
  Result := '';
end;

procedure TMasterCtnHecSyn50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSyn50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecSyn50.SetIdentObj (value : AnsiString);
begin
  if not Modified then
     if value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;

Procedure TMasterCtnHECSYN50.SetIdObjFacteur(Value : integer);
begin
  if not Modified then
     if value <> FIdObjFacteur then Modified := true;
  FIdObjFacteur := value;
end;

class procedure TMasterCtnHECSYN50.SetupFieldsProperties;
begin
end;

procedure TMasterCtnHECSYN50.SuppressDonnee(IdRecordDonnee,IdTypeDonnee,IdObjListe,idObjFacteur : integer);
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
var
  ObjTmp : TCtnDefEssai;
{$endif}
{$endif}
{$endif}

begin
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
  if not Assigned (FMadCloture) then
     FMadCloture := TMadClotureEssai.Create (self);
  ObjTmp := Owner as TCtnDefEssai;
  FMadCloture.ClearSynthese(IdentObj,idrecordDonnee,idTypeDonnee,idobjliste,idObjFacteur);
{$endif}
{$endif}
{$endif}
end;

procedure TMasterCtnHECSYN50.Suppress;
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
var
  ObjTmp : TCtnDefEssai;
  obj : TCustCtnHecSyn50;
  i : integer;
  NBDON : integer;
  JDON     : integer;
  ILIG     : integer;
{$endif}
{$endif}
{$endif}

begin
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
  if not Assigned (FMadCloture) then
     FMadCloture := TMadClotureEssai.Create (self);
  try
    ObjTmp := Owner as TCtnDefEssai;
    NBDON := ObjTmp.ListeTravail.SelectionCount;
    if NBDON = 0 then exit;
      for JDON := 1 to NBDON do
       for i := 1 to ObjTmp.ListeTravail.CountElement do
        if (objtmp.ListeTravail.OrdreEdition [objtmp.ListeTravail.GetSelIndex (I)]= JDON) then
           with objtmp.ListeTravail [objtmp.ListeTravail.GetSelIndex (i)] do
           begin
             ILIG := objtmp.ListeTravail.GetSelIndex (i);
             FMadCloture.ClearSynthese(IdentObj,ObjTmp.ListeTravail [ilig].idrecord,ObjTmp.ListeTravail [ilig].idtypeDonnee,ilig,fFacteur);
           end;
  finally
  end;
{$endif}
{$endif}
{$endif}
end;

{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
function NbFacteurSynthese (objtmp : TCtnDefEssai) : integer;
begin
  Result := 1;
    case ObjTmp.Description.IdDispositif of
      IDDispRegroupBloc,
      IDDispRegroupMixedModel,
      IDDispRepetitionSansBloc,
      IDDispRandomisation,
      IDDispSpatial,
      IDDispBlocsIncomplets,
      IDDispAlphaPlan,
      IDDispAlphaPlanLatin,
      IDDispLatticeEquilibre,
      IDDispBloc,
      IDDispCarreLatin : Result := 1;

      IDDispFactorielSansBloc,
      IDDispFactorielBloc,
      IDDispSplitPlot,
      IDDispCrissCross,
      IDDispSplitPlot123,
      IDDispSplitPlot1_23,
      IDDispSplitPlot12_3,
      IDDispCrissCross123,
      IDDispCrissCross1_23 : Result := 3;
    end;
end;
{$endif}
{$endif}
{$endif}

procedure TMasterCtnHECSYN50.StoreDonnee (Nod,IdTypeDonnee,IdObjListe : integer);
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
var
  ObjTmp : TCtnDefEssai;
  IdOrdreTmp : integer;
  ILIG : integer;
  kfact : integer;
{$endif}
{$endif}
{$endif}

begin
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
  ObjTmp := Owner as TCtnDefEssai;
  if not ObjTmp.ListeTravail [nod].Validation then exit;

  if not Assigned(FMadCloture) then
     FMadCloture := TMadClotureEssai.Create (self);
  try
    FMadCloture.InitSynthese(identobj,IdtypeDonnee,fIdObjListe,ObjTmp.FactEnCours);
//    inherited Store;


    if ObjTmp.FactEnCours <= NbFacteurSynthese (objtmp) then
       with FMadCloture do
       begin
         ILIG := NoD;//objtmp.ListeTravail.IndexAtIdRecord(idRecordDonnee);
         with ObjTmp.ListeTravail [ilig] do
         begin
           if not QTYS.Locate ('identobj;idrecord;idtypedonnee;clefichier',VarArrayOf([ObjTmp.Identobj,idrecord,idtypedonnee,ilig]),[]) then
              QTYS.Append;
           IdOrdreTmp := IdOrdre;
           IdOrdre := idObjListe;
           TransferToDataset (QTYS);
           QTYS.Edit;
           QTYS.fieldbyname('idtypedonnee').asinteger := idtypedonnee;
           QTYS.fieldbyname('ordre').asinteger := ilig;
           QTYS.fieldbyname('clefichier').asinteger := ilig;
           IdOrdre := IdOrdreTmp;
           Modified := false;
         end;
       end;

    inherited Store;
    FMadCloture.StoreSynthese;
  finally
  end;

{$endif}
{$endif}
{$endif}
end;

procedure TMasterCtnHECSYN50.Store;
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
var
  ObjTmp : TCtnDefEssai;
  i : integer;
  IdOrdreTmp : integer;
  NBDON : integer;
  JDON     : integer;
  ILIG     : integer;
{$endif}
{$endif}
{$endif}

begin
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef AppliItbNet}
  if not Assigned(FMadCloture) then
     FMadCloture := TMadClotureEssai.Create (self);
  try
//    inherited Store;
    ObjTmp := Owner as TCtnDefEssai;
    NBDON := ObjTmp.ListeTravail.SelectionCount;
    if NBDON = 0 then exit;
    FMadCloture.InitSynthese(identobj,fIdTypeDonnee,fIdObjListe,ObjTmp.FactEnCours);

    if ObjTmp.FactEnCours <= NbFacteurSynthese (objtmp) then
       with FMadCloture do
       for JDON := 1 to NBDON do
         for i := 1 to ObjTmp.ListeTravail.CountElement do
           if (objtmp.ListeTravail.OrdreEdition [objtmp.ListeTravail.GetSelIndex (I)]= JDON) then
              with objtmp.ListeTravail [objtmp.ListeTravail.GetSelIndex (i)] do
              begin
                ILIG := objtmp.ListeTravail.GetSelIndex (i);
                with ObjTmp.ListeTravail [ilig] do
                begin
                  if not QTYS.Locate ('identobj;idrecord;idtypedonnee;clefichier',VarArrayOf([ObjTmp.Identobj,idrecord,idtypedonnee,ilig]),[]) then
                     QTYS.Append;
                  IdOrdreTmp := IdOrdre;
                  IdOrdre := i;
                  TransferToDataset (QTYS);
                  QTYS.Edit;
                  QTYS.fieldbyname('idtypedonnee').asinteger := idtypedonnee;
                  QTYS.fieldbyname('ordre').asinteger := ilig;
                  QTYS.fieldbyname('clefichier').asinteger := ilig;
                  IdOrdre := IdOrdreTmp;
                  Modified := false;
                end;
              end;

    inherited Store;
    FMadCloture.StoreSynthese;
  finally
  end;
{$endif}
{$endif}
{$endif}
end;

procedure TMasterCtnHECSYN50.PrepareListe (NbDonnee,NbNiveaux: integer);
var
  ObjTmp : TCustCtnHecSyn50;

begin
  objTmp := nil;
  if Assigned (CtnList) then
     ObjTmp := CtnList.CtnDetail as TCustCtnHecSyn50;

  if Assigned (ObjTmp) then
     begin
       ObjTmp.IdObjFacteur := IdObjFacteur;
       ObjTmp.PrepareListe (NbDonnee,NbNiveaux);
     end;
end;


procedure Register;
begin
  RegisterComponents('Heobject',[TMasterCtnHECSYN50,TCtnHECSYN50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECSYN50,TCtnHECSYN50,TMasterCtnHecSyn50]);
  except
  end;
{$ifndef UseSoapOnly}
{$endif}
Finalization
{$ifndef UseSoapOnly}
{$endif}
end.
