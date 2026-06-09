{ 10/04/2014 11:34:27 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 10/04/2014 11:02:12 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 15/06/2012 23:06:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:08:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 24/06/2005 09:52:32 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 17/02/2005 18:00:58 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 27/01/2005 18:25:16 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 21/04/2004 15:08:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/02/2004 18:26:37 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/02/2004 17:54:13 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:19:47 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 08/01/2002 14:19:05 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out /Ajout de la l'indexation internet\\Modification de la procedure Store }
unit CtnHecTPR50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, HeCtn,
  CtnHecMac50Lib,CtnHecUsa50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTPR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDRECORD : longint;
    FIDELEMENT : longint;
    FIDTYPEPRODUIT : longint;
    FDATECREATION : TDate;
    FNOM : AnsiString;
    FNOMPROVISOIRE : AnsiString;
    FIDFABRICANT : longint;
    FIDDISTRIBUTEUR : longint;
    FIDFORMULATION : longint;
    FDESCRIPTION : AnsiString;
    FANNEEHOMOLOGATION : TDate;
    FREHOMOLOGATION : TDate;
    FAPV : AnsiString;
    FDOSE : Double;
    FIDUNITEUSAGE : longint;
    FIDUTILISATION : longint;
    FIDUSAGEBETTERAVE : longint;
    FInternet : Boolean;
    FLibelleReduit : AnsiString;
    FIdProduitReference : longint;
    FIdClassement : AnsiString;
    FBetsy : Boolean;
    FVisibleDicionnaire : Boolean;
    FVisibleDictionnaire: Boolean;
    fNoDossierItb : ansiString;
    fArretcommercialisation : TDate;
    fArretUtilisation : TDate;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure setVisibleDictionnaire(const Value: Boolean);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDELEMENT : longint read FIDELEMENT write FIDELEMENT;
    Property IDTYPEPRODUIT : longint read FIDTYPEPRODUIT write FIDTYPEPRODUIT;
    Property DATECREATION : TDate read FDATECREATION write FDATECREATION;
    Property NOM : AnsiString read FNOM write FNOM;
    Property NOMPROVISOIRE : AnsiString read FNOMPROVISOIRE write FNOMPROVISOIRE;
    Property IDFABRICANT : longint read FIDFABRICANT write FIDFABRICANT;
    Property IDDISTRIBUTEUR : longint read FIDDISTRIBUTEUR write FIDDISTRIBUTEUR;
    Property IDFORMULATION : longint read FIDFORMULATION write FIDFORMULATION;
    Property DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    Property ANNEEHOMOLOGATION : TDate read FANNEEHOMOLOGATION write FANNEEHOMOLOGATION;
    Property REHOMOLOGATION : TDate read FREHOMOLOGATION write FREHOMOLOGATION;
    Property APV : AnsiString read FAPV write FAPV;
    Property DOSE : Double read FDOSE write FDOSE;
    Property IDUNITEUSAGE : longint read FIDUNITEUSAGE write FIDUNITEUSAGE;
    Property IDUTILISATION : longint read FIDUTILISATION write FIDUTILISATION;
    Property IDUSAGEBETTERAVE : longint read FIDUSAGEBETTERAVE write FIDUSAGEBETTERAVE;
    Property Internet : Boolean read FInternet write FInternet;
    property LibelleReduit : AnsiString read FLibelleReduit write FLibelleReduit;
    Property IDPRODUITReference : longint read FIDPRODUITReference write FIDPRODUITReference;
    property IdClassement : AnsiString read FIdclassement write FIdClassement;
    Property Betsy : Boolean read FBetsy write FBetsy;
    Property VisibleDictionnaire : Boolean read FVisibleDictionnaire write setVisibleDictionnaire;
    Property NODOSSIERITB: AnsiString read FNoDossierItb write FNoDossierItb;
    Property ARREtCOMMERCIALISATION : TDate read FARRETCOMMERCIALISATION write FARRETCOMMERCIALISATION;
    Property ARREtUtilisation : TDate read FARRETUtilisation write FARRETUtilisation;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _02_IDELEMENT : longint read FIDELEMENT write FIDELEMENT;
    Property _03_IDTYPEPRODUIT : longint read FIDTYPEPRODUIT write FIDTYPEPRODUIT;
    Property _04_DATECREATION : TDate read FDATECREATION write FDATECREATION;
    Property _05_NOM : AnsiString read FNOM write FNOM;
    Property _06_NOMPROVISOIRE : AnsiString read FNOMPROVISOIRE write FNOMPROVISOIRE;
    Property _07_IDFABRICANT : longint read FIDFABRICANT write FIDFABRICANT;
    Property _08_IDDISTRIBUTEUR : longint read FIDDISTRIBUTEUR write FIDDISTRIBUTEUR;
    Property _09_IDFORMULATION : longint read FIDFORMULATION write FIDFORMULATION;
    Property _10_DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    Property _11_ANNEEHOMOLOGATION : TDate read FANNEEHOMOLOGATION write FANNEEHOMOLOGATION;
    Property _12_REHOMOLOGATION : TDate read FREHOMOLOGATION write FREHOMOLOGATION;
    Property _13_APV : AnsiString read FAPV write FAPV;
    Property _14_IDUNITEUSAGE : longint read FIDUNITEUSAGE write FIDUNITEUSAGE;
    Property _15_IDUTILISATION : longint read FIDUTILISATION write FIDUTILISATION;
    Property _16_IDUSAGEBETTERAVE : longint read FIDUSAGEBETTERAVE write FIDUSAGEBETTERAVE;
    Property _17_Internet : Boolean read FInternet write FInternet;
    property _18_LibelleReduit : AnsiString read FLibelleReduit write FLibelleReduit;
    Property _19_IDPRODUITReference : longint read FIDPRODUITReference write FIDPRODUITReference;
    property _20_IdClassement : AnsiString read FIdclassement write FIdClassement;
    Property _21_Betsy : Boolean read FBetsy write FBetsy;
    Property _24_VisibleDictionnaire : Boolean read FVisibleDictionnaire write FVisibleDictionnaire;
    Property _30_DOSE : Double read FDOSE write FDOSE;
    Property _34_NODOSSIERITB: AnsiString read FNoDossierItb write FNoDossierItb;
    Property _40_ARREtCOMMERCIALISATION : TDate read FARRETCOMMERCIALISATION write FARRETCOMMERCIALISATION;
    Property _44_ARREtUtilisation : TDate read FARRETUtilisation write FARRETUtilisation;
  public
    procedure DoReport (Report:TComponent); override;
    function GetUsages : TMasterCtnHecUsa50;
    function GetMatieresActives : TMasterCtnHecMac50;
    procedure PrepareEtiquettes (Editeur : TComponent; ImageList: TImageList;Nombre : integer;Volume : double;IdUnite : integer;Commentaire : AnsiString);
  end;


  (* Classe composant *)
type
  TCtnHECTPR50 = class(TCustCtnHECTPR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
    procedure SetCreateCtnNodes (value : boolean); override;
  public
    { Déclarations publiques }
    procedure Store; override;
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
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
  CtnSysTools,
  CtnHecHtmlDocLib,
  CtnHecMat50Lib;

constructor TCustCtnHECTPR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIDRECORD;
  SQLOrderByStatement := 'nom';
  KeyFieldCount := 1;
end;

procedure TCustCtnHECTPR50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECTPR50.SetupFieldsProperties;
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
   with FieldInfoByName ('IDELEMENT') do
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
   with FieldInfoByName ('IDTYPEPRODUIT') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type produit';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeTraitement;
     ChildLinkDictionary := 'IDPRODUITReference';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DATECREATION') do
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
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('NOMPROVISOIRE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom provisoire ou Dossier firme';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('IDFABRICANT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Fabricant';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSocietePhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDDISTRIBUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Distributeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSocietePhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDFORMULATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Formulation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeFormulationPhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DESCRIPTION') do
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
   with FieldInfoByName ('NODOSSIERITB') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Numéro dossier ITB';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('ANNEEHOMOLOGATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Année homologation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('REHOMOLOGATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Année re-homologation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('APV') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Numéro AMM';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('LIBELLEREDUIT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Libellé réduit';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=5;
   end;
   with FieldInfoByName ('DOSE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Dose homologuée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDUNITEUSAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité usage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDUTILISATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Mode d''utilisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUtilisationProduitPhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDUSAGEBETTERAVE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Utilisation sur betterave';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOuiNonParfois;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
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
   with FieldInfoByName ('betsy') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Utilisable dans Besty';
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
   with FieldInfoByName ('IDPRODUITReference') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Produit équivalent à';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeTraitement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idclassement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Classement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('ArretCommercialisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Arrêt commercialisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('ArretUtilisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Arrêt utilisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
end;

procedure TCustCtnHECTPR50.setVisibleDictionnaire(const Value: Boolean);
begin
  if FVisibleDictionnaire <> Value then Modified := true;
  FVisibleDictionnaire := Value;
end;

procedure TCustCtnHECTPR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCtnHecTPR50.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TMasterCtnHecMac50.CreateWithDataset (self)).CreateCtnLink := true;
       InsertNode (TMasterCtnHecUsa50.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

procedure TCtnHecTPR50.Store;
var
  Obj : TCtnHECHTMLDOC;
  Modif : boolean;
  Usages : TMasterCtnHecUsa50;
  Usage : TCustCtnHecUsa50;
  MatieresActives : TMasterCtnHecMac50;
  MatiereActive : TCustCtnHecMac50;
  s : AnsiString;
  i : integer;
  Mat : TCtnHECMAT50;

begin
  Modif := Modified;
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
         Obj.URL := '/apps/betsy/pageinfo/pi_produit.asp';
         Obj.UtiliserURL := false;
         Obj.Source := 'ITB';
         Obj.Description.AsString := self.Nom;
         Obj.AbstractDoc.AsString := 'Fiche produit '+self.Nom;
         S := '<html><head><META NAME="Keywords" CONTENT="'+
         self.Nom+','+
         self.Description+','+
         'amm,'+self.APV+','+
         AttributeByName ('IdFabricant').AsDictioItem +','+
         AttributeByName ('idDistributeur').AsDictioItem+','+
         AttributeByName ('idTypeProduit').AsDictioItem+','+
         AttributeByName ('idUtilisation').AsDictioItem+','+
         AttributeByName ('idFormulation').AsDictioItem+','+
         AttributeByName ('idClassement').AsString+','+
         '"><title></title></head>';
         Usages := GetUsages;
         if Usages <> nil then
            for i := 0 to Usages.CountElement-1 do
            begin
              Usage := Usages.ObjectItems[i] As TCustCtnHecUsa50;

              S := S + Usage.AttributeByName ('idTypeEnnemi').AsDictioItem+',';
              S := S + Usage.AttributeByName ('idEnnemi').AsDictioItem+',';
              S := S + Usage.AttributeByName ('idStade').AsDictioItem+',';
            end;
         MatieresActives := GetMatieresActives;
         if MatieresActives <> nil then
            begin
              Mat := TCtnHecMat50.CreateWithDataset (self);
              try
                for i := 0 to MatieresActives.CountElement-1 do
                begin
                  MatiereActive := MatieresActives.ObjectItems[i] As TCustCtnHecMac50;

                  S := S + MatiereActive.AttributeByName ('IDMATIEREACTIVE').AsDictioItem+',';
                  Mat.IDENTOBJ := StrToInt(MatiereActive.IDENTOBJ);
                  Mat.Load;
                  if Mat.LoadResult then
                     begin
                       S := S + Mat.Description+',';
                       S := S + Mat.Toxicite+',';
                       S := S + Mat.Formule+',';
                       S := S + Mat.Classement+',';
                       S := S + Mat.Condition+',';
                       S := S + Mat.AttributeByName ('idFamille').AsDictioItem+',';
                     end;
                end;
                finally
                  Mat.Free;
                end;
            end;

         S := S+'<body><body/></html>';

         Obj.Doc.AsString := s;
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

function TCustCtnHECTPR50.GetUsages : TMasterCtnHecUsa50;
var
  i : integer;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    if CtnObjectNodes [i] is TMasterCtnHecUsa50 then
       begin
         Result := CtnObjectNodes [i] as TMasterCtnHecUsa50;
         Break;
       end;
  end;
end;

function TCustCtnHECTPR50.GetMatieresActives : TMasterCtnHecMac50;
var
  i : integer;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    if CtnObjectNodes [i] is TMasterCtnHecMac50 then
       begin
         Result := CtnObjectNodes [i] as TMasterCtnHecMac50;
         Break;
       end;
  end;
end;

procedure TCustCtnHECTPR50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECTPR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTPR50;
end;

function TCtnHECTPR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
		 Result := stAliasHector_Base;
end;

function TCtnHECTPR50.GetTableName : String;
begin
  Result := 'HECTPR50';
end;

procedure TCustCtnHECTPR50.PrepareEtiquettes (Editeur : TComponent;ImageList: TImageList; Nombre : integer;Volume : double;IdUnite : integer;Commentaire : AnsiString);
var
  i : integer;
  s1,s2,s3,s4,s5 : AnsiString;
  NumImage : integer;
{$ifdef UseWpTools}
  TableAff  : TAfficheur;
{$endif}

begin
{$ifdef UseWpTools}
  TableAff := TAfficheur.Create (self);
  try
    with TableAff,Dictionnaires do
    begin
      s1 := 'Amm :'+self.APV+' - '+AttributeByName ('idTypeProduit').AsDictioItem;
      S2 := AttributeByName ('IdFabricant').AsDictioItem;
      if idFabricant <> idDistributeur then
         s2 := s2+' - '+AttributeByName ('idDistributeur').AsDictioItem;
      s3 := AttributeByName ('idFormulation').AsDictioItem+' - '+ AttributeByName ('idClassement').AsString;
      s4 := 'Itb  : '+DateToStr (now);
      ChangePage (10,7.4);
      ChangeMarges (1.5,0,0,0);

      if pos ('X',idclassement) <> 0 then
         NumImage := 0
       else
      if pos ('C',idclassement) <> 0 then
         NumImage := 1
       else  
      if pos ('T',idclassement) <> 0 then
         NumImage := 2;

      for i := 0 to Nombre-1 do
      begin
        ChangeFontSize (16);
        AjouteFontStyle ([afsBold]);
        Ecrit (self.NOM);
        SupprimeFontStyle ([afsBold]);
        ChangeFontSize (7);
        Ecrit(s1);
        Ecrit(s2);
        Ecrit(s3);
        Ecrit('');
        ChangeFontSize (12);
        AjouteFontStyle ([afsBold]);
        Ecrit ('Qté : '+FloatToStr(volume)+' '+IdToLibelle (iddic[diDicUniteMesure],IdUnite,''));
        SupprimeFontStyle ([afsBold]);
        ChangeFontSize (7);
        Ecrit (Commentaire);
        if ImageList <> nil then
           EcritBitMap (ImageList, numImage);
        Ecrit(s4);
        SautPage;
      end;
    end;
  except
  end;
  if TableAff.NombreLigne <> 0 then
     TableAff.Visualise(Editeur);

  TableAff.Free;
{$endif}
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTPR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTPR50,TCtnHECTPR50]);
  except
  end;
end.
