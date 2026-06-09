{ 13/11/2011 18:30:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
unit UObjFertibetAgroInput;

interface

uses
  Windows, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, UPlageDates, ctnSystools, Collection,
{$ifdef HectorLib}
  LibDictionnary,
{$else}
Dictios,
{$endif}
  IdDictios,UObjFertibetDB;

type
  TExportation = Record
    expTotal: double;
    case isVersion2: Boolean of
      False:
      (isResidusEnfouis: boolean;
       expNoble: double;
       expResidus: double;)
  end;
  
  TCultures = class (TObjectList)
  private
    procedure ajoute(aNature : integer; aValeurRendement : double; aUniteRendement : integer; aEnfouissementResidus : boolean; aDateRecolte : TdateTime; aDateImplantation : Tdatetime);
  public
    loaderror : string;
    constructor Create();
    destructor Destroy; override;
    procedure LoadFromXml(aXml : string);
    function getEnfouissementResidus_fromAnnee(aAnnee : integer) : boolean;
    function getIndexCulture_fromDate(aDate : TDateTime) : integer;
    function getIndexCulture_JusteAvantDate(aDate: TDateTime; aEcart : integer): integer;
    function getIndexCulture_JusteApresDate(aDate: TDateTime; aEcart : integer): integer;
    class function getNewCultureHtml():string;
  end;


  TCulture = class (TObject)
  private
    FDateRecolte : Tdatetime;
    FDateImplantation : Tdatetime;
    FEnfouissementResidus : boolean;
    // Année pour la quelle cette culture est prise en compte
    function GetAnneeCampagne : integer;
    function GetValeurRendement_t_ha: double;
    function TauxExportation (aTypeConseil : integer) : double;
    function exportationV2 ( aTypeConseil : integer ) : TExportation;
    function exportationV3 ( aTypeConseil : integer ) : TExportation;

  public
    Nature : integer;
    ValeurRendement : double;
    UniteRendement : integer;
    CommentCulture : string;
    destructor Destroy;
    function GetUniteRendement : integer;
    function exportation ( aTypeConseil : integer; version: integer ) : TExportation;
    property EnfouissementResidus : Boolean read FEnfouissementResidus write FEnfouissementResidus; //true = enfouis, false = exporté
    property DateRecolte : TDateTime read FDateRecolte write FDateRecolte;
    property DateImplantation : TDateTime read FDateImplantation write FDateImplantation;
    property AnneeCampagne : integer read GetAnneeCampagne;
    property ValeurRendement_t_ha : double read GetValeurRendement_t_ha;
    function getCultureDescription : string;
    function asXml:string;
  end;

  Tcompositions = class (TObjectList)
  private
    procedure ajoute(aTypeElement : integer; aValeurResultat : Double; aUniteResultat : integer); overload;
  public
    procedure LoadFromXml(aXml : string);
  end;

  Tcomposition = class(TObject)
  private
    fTypeElement : Integer;
    fValeurResultat : Double;
    fUniteResultat : Integer;
  public
    property TypeElement : Integer read fTypeElement write fTypeElement;
    property ValeurResultat : Double  read fValeurResultat write fValeurResultat;
    property UniteResultat : Integer  read fUniteResultat write fUniteResultat;
    function getCompositionDescription : string;
  protected
  end;

  TAnalyses = class (TObjectList)
  private
  public
    loaderror : string;
    procedure LoadFromXml(aXml : string);
    // ajoute une analyse :
    procedure ajoute(aDateAnalyse : TDateTime; aTypeMethode : Integer; aMethodeAnalyse : Integer; aXmlComposition : string);
  end;

  TAnalyse = class(TObject)
  private
    fDateAnalyse : TDateTime;
    fTypeMethode : Integer;
    fMethodeAnalyse : Integer;
  public
    Compositions : Tcompositions;
    constructor Create;
    destructor Destroy; override;
    property DateAnalyse : TDateTime read fDateAnalyse write fDateAnalyse;
    property TypeMethode : integer read fTypeMethode write fTypeMethode;
    property MethodeAnalyse : integer read fMethodeAnalyse write fMethodeAnalyse;
  protected
  end;


  TFertilisations = class (TObjectList)
  private
    // procedure ajoute(aTypeFertilisation : Integer; aDateApport : TDateTime; aUniteApport : Integer; aQuantiteApportee : Double; aXmlComposition : string);overload;
    procedure ajoute(aTypeFertilisation : Integer; aNatureFertilisation : integer; aDateApport : TDateTime; aUniteApport : Integer; aQuantiteApportee : Double; aXmlComposition : string);
  public
    loaderror : string;
    constructor Create;
    destructor Destroy; override;
    procedure LoadFromXml(aXml : string);
  end;

  TFertilisation = class(TObject)
  private
//    procedure ajoute(aTypeFertilisation : Integer; aNatureFertilisation : integer; aDateApport : TDateTime; aUniteApport : Integer; aQuantiteApportee : Double; aXmlComposition : string);
    procedure ajouteComposition(aTypeAnalyse,aTypeElement: Integer; aDate: TDateTime; aValeurResultat: Double; aUniteResultat: Integer);
    function GetAnneeCampagne : integer;
  public
    TypeFertilisation : Integer;
    NatureFertilisation : Integer;
    DateApport : TDateTime;
    UniteApport : Integer;
    Compositions : TCompositions;
    QuantiteApportee : Double;
    {
    property ApportP2O5 : double read GetApportP2O5;
    property ApportK2O : double read GetApportK2O;
    }
    constructor Create;
    destructor Destroy; override;
    function Apport (aTypeConseil : integer) : double;
    property AnneeCampagne : integer read GetAnneeCampagne;
    function getFertilisationDescription : string;
  end;




implementation

uses
  comctrls, UObjFertibetConstantes, ctnconsts,
  xmltools,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
  XDOM_3_1,
{$else}
  dkadomCore,
{$endif}
{$endif}
  XMLDataset, JvJCLUtils, UWebFactory;

{ TCultures }
procedure TCultures.ajoute(aNature: integer; aValeurRendement: double;
  aUniteRendement: integer; aEnfouissementResidus: boolean; aDateRecolte,
  aDateImplantation: Tdatetime);
var
  c : TCulture;
begin
// Ajout d'une culture
  c := TCulture.Create();
  c.Nature := aNature;
  c.ValeurRendement := aValeurRendement;
  c.UniteRendement := aUniteRendement;
  c.EnfouissementResidus := aEnfouissementResidus;
  c.DateRecolte := aDateRecolte;
  c.DateImplantation := aDateImplantation;
  Add(c);
end;

constructor TCultures.Create();
begin
  inherited create;
  DestroyObjects := true;
end;

destructor TCultures.destroy;
begin
  inherited Destroy;
end;

procedure TCultures.LoadFromXml(aXml: string);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodeList;

  XMLdocCulture : TDomDocument;
  aListeCulture : TDomNodeList;
  aNodeCulture : TDomNode;

  I, J : Integer;
  Nature : integer;
  RendementValeur : double;
  UniteRendement : integer;
  EnfouissementResidus : boolean;
  DateRecolte : Tdatetime;
  DateImplantation : Tdatetime;
  str : string;
begin
  // parcours du Xml
  // Création des différentes cultures
  // dans l'ordre de leur date implantation

  try
    // parse xml
    XMLparser := TxmlToDomParser.Create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
//      aListe := TDomNodeList.create(nil);
      aListe := GetListeFromTagName(XMLdocument, sCulture);
      loaderror := '';
      For I:= 0 to aListe.length-1 Do
         begin
           // Xml correspondant à 1 culture
           aXml := _NodeToCodeContent(aListe.Item(i));
{$ifdef VER180}
           XMLDocCulture := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
           XMLdocCulture := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
           XMLDocCulture := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
//           aListeCulture := TDomNodeList.create(nil);
           aListeCulture := GetListeFromTagName(XMLdocument, sCulture);
           aNodeCulture := Tdomnode.create(nil);
           try

             try
               aNodeCulture := DocToNode(XMLdocCulture, sNature);
               // importation paramètre :
               Nature := StrToInt(NodeToAttributeValue(aNodeCulture,'value'));
             except
               on EConvertError do
                 loaderror := '<b>Nature de la culture Numero' +inttostr(I+1)+ ' non définie.</b>';
             end;

             try
               // Rendement de la culture
               aNodeCulture := DocToNode(XMLdocCulture, sRendementValeur);
               RendementValeur := strtofloat(NodeToTextContent(aNodeCulture));
             except
               on EConvertError do
                 loaderror := '<b>Rendement de la culture Numero' +inttostr(I+1)+ ' non définie.</b>';
             end;

             try
               // Unité du rendement
               aNodeCulture := DocToNode(XMLdocCulture, sUniteRendement);
               UniteRendement := StrToInt(NodeToAttributeValue(aNodeCulture,'value'));
             except
               on EConvertError do
                 loaderror := 'Unité du rendement de la culture Numero' +inttostr(I+1)+ ' non défini.';
             end;
             
             try
               // Enfouissement des résidus
               aNodeCulture := DocToNode(XMLdocCulture, sEnfouissementResidus);
               EnfouissementResidus := (NodeToAttributeValue(aNodeCulture,'value') = 'true');
             except
               on EConvertError do
                 loaderror := '<b>Enfouissement des résidus de la culture Numero' +inttostr(I+1)+ ' non défini.</b>';
             end;

             // Date de récolte
             aNodeCulture := DocToNode(XMLdocCulture, sDateRecolte);
             try
               //
               if ( (StrToInt(NodeToAttributeValue(aNodeCulture, 'annee')) = 0) or (StrToInt(NodeToAttributeValue(aNodeCulture, 'mois'))=0) or (StrToInt(NodeToAttributeValue(aNodeCulture, 'jour'))=0 ) )  then
                 loaderror := '<b>Date de récolte de la culture Numero' +inttostr(I+1)+ ' non définie.</b>'
               else
                 DateRecolte := EncodeDate(StrToInt(NodeToAttributeValue(aNodeCulture, 'annee')), StrToInt(NodeToAttributeValue(aNodeCulture, 'mois')),StrToInt(NodeToAttributeValue(aNodeCulture, 'jour')));
             except
               on EConvertError do
                 loaderror := '<b>Date de récolte de la culture Numero' +inttostr(I+1)+ ' non définie.</b>';
             end;

             // Date d'implantation
             aNodeCulture := DocToNode(XMLdocCulture, sDateImplantation);
             try
               if ( (StrToInt(NodeToAttributeValue(aNodeCulture, 'annee')) = 0) or (StrToInt(NodeToAttributeValue(aNodeCulture, 'mois'))=0) or (StrToInt(NodeToAttributeValue(aNodeCulture, 'jour'))=0 ) )  then
                 loaderror := '<b>Date de semis de la culture Numero' +inttostr(I+1)+ ' non définie.</b>'
               else
                 DateImplantation := EncodeDate(StrToInt(NodeToAttributeValue(aNodeCulture,'annee')), StrToInt(NodeToAttributeValue(aNodeCulture, 'mois')),StrToInt(NodeToAttributeValue(aNodeCulture, 'jour')));
             except
               on EConvertError do
                 loaderror := '<b>Date d''implantation de la culture Numero' +inttostr(I+1)+ ' non définie.</b>';
             end;

           finally

             // ajout à la liste
             if (Nature <> 0) then
               ajoute(Nature, RendementValeur, UniteRendement, EnfouissementResidus, DateRecolte, DateImplantation);

           end;
         end;
    finally
      // aListe.Free;
    end;
  finally
     XMLparser.Free;
  end;
end;


{ TculturesCalcul }
function TCultures.getEnfouissementResidus_fromAnnee(aAnnee: integer): boolean;
var
  c : TCulture;
  i : integer;

begin
  // Recherche si les residus de la culture n ont été enfouis
  // renvoie true ou false
  // comment faire si plusieurs cultures la même année ?
  result := false;
  for i := 0 to Count-1 do
  begin
    c := TCulture(items[i]);
    with c do
       if ( c.AnneeCampagne = aAnnee) then
         begin
           result := EnfouissementResidus;
         end
  end;
end;

function TCultures.getIndexCulture_fromDate(aDate: TDateTime): integer;
var
  c : TCulture;
  i : integer;

begin
  // Quelle est la culture présenta à une date donnée?
  result := 999;
  for i := 0 to Count-1 do
  begin
    c := TCulture(items[i]);
    with c do
       if  ( (c.FDateImplantation <= aDate) and (aDate <= c.FDateRecolte ) )then
         begin
           result := i;
           exit;
         end
  end;
end;

function TCultures.getIndexCulture_JusteAvantDate(aDate: TDateTime; aEcart : integer): integer;
var
  c : TCulture;
  i : integer;
  EcartMini : integer;
begin
  // Quelle est la culture précédent une date donnée ?
  // pendant les aEcart jours précédents ...
  result := 999;
  EcartMini := 0;

  if (aEcart = 0) then
    begin
      // retourne la première culture précédente sans période de recherche
      for i := 0 to Count-1 do
      begin
        c := TCulture(items[i]);
        with c do
           begin
             if ( (EcartMini = 0) AND (aDate >= c.FDateRecolte) ) // Première occurence
               OR ( (EcartMini <> 0) AND (aDate >= c.FDateRecolte) AND (EcartMini > aDate - c.FDateRecolte) ) then  // on a trouvé une date plus proche
               begin
                 EcartMini := trunc(aDate - c.FDateRecolte);
                 result := i;
                end;
           end
      end;
    end
  else
    begin
      // retourne la première culture précédente dans période de recherche
      for i := 0 to Count-1 do
      begin
        c := TCulture(items[i]);
        with c do
           begin
             if ( (EcartMini = 0) AND (aDate >= c.FDateRecolte) AND (aDate - c.FDateRecolte <= aEcart) ) // Première occurence
               OR ( (EcartMini <> 0) AND (aDate >= c.FDateRecolte) AND (EcartMini > aDate - c.FDateRecolte) AND (aDate - c.FDateRecolte <= aEcart) ) then  // on a trouvé une date plus proche
               begin
                 EcartMini := trunc(aDate - c.FDateRecolte);
                 result := i;
                end;
           end
      end;
    end;
end;

class function TCultures.getNewCultureHtml: string;
var
	webFactory: TWebFactory;

begin
	webFactory := TWebFactory.Create(nil);
	result := webFactory.dijitInputDico('C1T','C1T','culturesStore');
end;

function TCultures.getIndexCulture_JusteApresDate(aDate: TDateTime; aEcart : integer): integer;
var
  c : TCulture;
  i : integer;
  EcartMini : integer;
begin
  // Quelle est la culture précédent une date donnée ?
  // pendant les aEcart jours précédents ...
  result := 999;
  EcartMini := 0;

  if (aEcart = 0) then
    begin
      // retourne la première culture précédente sans période de recherche
      for i := 0 to Count-1 do
      begin
        c := TCulture(items[i]);
        with c do
           begin
             if ( (EcartMini = 0) AND (aDate <= c.FDateImplantation) ) // Première occurence
               OR ( (EcartMini <> 0) AND (aDate <= c.FDateImplantation) AND (EcartMini > c.FDateImplantation - aDate) ) then  // on a trouvé une date plus proche
               begin
                 EcartMini := trunc( c.FDateImplantation - aDate );
                 result := i;
                end;
           end
      end;
    end
  else
    begin
      // retourne la première culture précédente dans période de recherche
      for i := 0 to Count-1 do
      begin
        c := TCulture(items[i]);
        with c do
           begin
             if ( (EcartMini = 0) AND (aDate <= c.FDateImplantation) AND (c.FDateImplantation-aDate <= aEcart) ) // Première occurence
               OR ( (EcartMini <> 0) AND (aDate <= c.FDateImplantation) AND (EcartMini > c.FDateImplantation - aDate) AND ( c.FDateImplantation - aDate <= aEcart) ) then  // on a trouvé une date plus proche
               begin
                 EcartMini := trunc( c.FDateImplantation - aDate );
                 result := i;
                end;
           end
      end;
    end;
end;


{ début Tculture }
function TCulture.getAnneeCampagne: integer;
begin
  // A quelle campagne est associé cette culture ?
  // Date de récolte  ?    (validé par RD)
  // ( majorité des mois en culture ? )
  result := ExtractYear(FDateRecolte);
end;

function TCulture.getCultureDescription: string;
var
  strEnfouissement : string;
begin
  // Génère un descriptif de la culture :
  if (self.EnfouissementResidus) then strEnfouissement := 'Oui'
  else strEnfouissement := 'Non';
  // Dictionnaires
  result := 'Culture : ' + Dictionnaires.IdToLibelle (iddic[diDicCulture], self.Nature, AliasDatabaseName) + ' - Valeur de rendement : ' +floattostr(self.ValeurRendement)+ ' - Enfouissement des résidus : ' +strEnfouissement+ ' - Date d''implantation : ' +datetostr(self.DateImplantation)+ ' - Date de récolte : ' +datetostr(self.DateRecolte);
  //result := 'Culture:' +inttostr(self.Nature)+ ' Valeurrendement:' +floattostr(self.ValeurRendement)+ ' Uniterendement:' +inttostr(self.UniteRendement)+ ' EnfouissementResidus:' +strEnfouissement+ ' DateImplantation:' +datetostr(self.DateImplantation)+ ' DateRecolte:' +datetostr(self.DateRecolte);
end;

function TCulture.GetValeurRendement_t_ha: double;
begin
  // Expression du rendement en t/ha
  result := 0;
  // chargement de l'unité du rendement associé à la culture si non présente ...
  if (UniteRendement = 0) then
      UniteRendement := GetUniteRendement;
  if ( UniteRendement = k_unite_rendement_qtx_ha) then
    // rendement saist en qtx/ha
    result := valeurrendement/10
  else if ( UniteRendement = k_unite_rendement_t_ha) then
    // t/ha,
    result := valeurrendement;
end;

function TCulture.GetUniteRendement: integer;
begin
  // Unité par défaut
  result := k_unite_rendement_t_ha;
  if ( (nature = K_AVOINE)
    or (nature = K_BLE_HIVER)
    or (nature = K_BLE_PRINTEMPS)
    or (nature = K_BLE_DUR)
    or (nature = K_COLZA_HIVER)
    or (nature = K_COLZA_PRINTEMPS)
    or (nature = K_FEVEROLE)
    or (nature = K_MAIS_GRAIN)
    or (nature = K_LIN_OLEAGINEUX)
    or (nature = K_ORGE_HIVER)
    or (nature = K_ORGE_PRINTEMPS)
    or (nature = K_PAVOT_OEILLETTE)
    or (nature = K_POIS_CONSERVE)
    or (nature = K_POIS_PROTEAGINEUX)
    or (nature = K_SOJA)
    or (nature = K_TOURNESOL) ) then
  // K_CEREALE
  // K_ESCOURGEON
    result :=  k_unite_rendement_qtx_ha
  else if ( nature = K_TABAC ) then
     result :=  k_unite_rendement_kg_ha;
  {
  // t de ms
  K_LUZERNE
  K_MAIS_ENSILAGE
  K_BETTERAVE_SUCRIERE
  K_BETTERAVE_FOURRAGERE
  K_BETTERAVE_ROUGE
  K_CAROTTE
  K_ENDIVES
  K_HARICOTS
  K_LIN_FIBRE
  K_OIGNON
  K_PdT_FECULE
  K_PdT_CONSOMMATION
  K_RAY_GRASS
  K_EPINARD
  K_AIL
  K_CHANVRE
  K_FRAISIER
  K_POMMIERS
  K_TOUTES_CULTURES
  K_BANANIER
  K_DACTYLE
  K_TRITICALE
  K_VESCE
  K_VIGNE
  K_SEIGLE
  K_SORGHO
  K_TREFLE
  K_RICIN
  K_PRAIRIE_NATURELLE
  K_MOUTARDE
  K_CHOUX
  K_JACHERE
  K_JACHERE_CRUCIFERES
  K_JACHERE_GRAMINEES
  K_JACHERE_LEGUMINEUSES
  K_JACHERE_SPONTANEE
  K_FETUQUE
  }
end;


function TCulture.asXml: string;
begin
  result := '  <p name="cultureType" value="'+intToStr(self.Nature)+'" />' +
          	'	 <p name="dateImplantation" '+DateAsEDIStr(FDateImplantation)+'/>' +
						'	 <p name="dateRecolte" '+DateAsEDIStr(FDateRecolte)+'/>' +
            '	 <p name="enfouissementResidus" value="'+BoolToStr(FEnfouissementResidus)+'"/>' +
						'	 <p name="valeurRendement" value="'+FloatToStr(ValeurRendement)+ '"/>' +
						'	 <p name="uniteRendement" value="'+intToStr(UniteRendement)+'"/>';
end;

destructor TCulture.Destroy;
begin

end;

function TCulture.exportation ( aTypeConseil : integer; version: integer ) : TExportation;
var
  aTauxExportation : double;
begin
	if version = K_VERSION2 then
  	result := ExportationV2(aTypeConseil)
  else
    result := ExportationV3(aTypeConseil);
end;

function TCulture.exportationV2 ( aTypeConseil : integer ) : TExportation;
var
  aTauxExportation : double;
	tExp: TExportation;
begin
  // dépend :
  // ValeurRendement ( t de ms / ha) ???
  // taux d'exportation en kg P2O5 / t ms de la culture
  tExp.isVersion2 := true;
  aTauxExportation := TauxExportation( aTypeConseil );
  // propagation pb valeur
  if (aTauxExportation = K_valeur_vide) then
    tExp.expTotal := K_valeur_vide
  else
    tExp.expTotal :=  ValeurRendement_t_ha * aTauxExportation;
end;

function TCulture.exportationV3 ( aTypeConseil : integer ) : TExportation;
var
  coefResidusInc, qteResidusExp: double;
  tExp: TExportation;
begin
	tExp.isVersion2 := false;
  tExp.isResidusEnfouis := false;
	tExp.expNoble := K_valeur_vide;
  tExp.expResidus := K_valeur_vide;
  tExp.isResidusEnfouis := EnfouissementResidus;
  if tExp.isResidusEnfouis then
		tExp.expResidus := 0
  else
		tExp.expResidus := DbGet_Fertibet_Exportation_For_Type(aTypeConseil, Nature, false, K_VERSION3, K_valeur_vide);
  coefResidusInc := DbGet_Fertibet_Exportation_For_Type(aTypeConseil, Nature, true, K_VERSION3, K_valeur_vide);    
  tExp.expNoble := ValeurRendement_t_ha * coefResidusInc;
  tExp.expTotal := tExp.expNoble + tExp.expResidus;
  result := tExp;
end;

function TCulture.TauxExportation ( aTypeConseil : integer ) : double;
var
  aTauxExportation : double;
begin
  // Dépend de la nature de la culture : Nature
  // Devresidus : EnfouissementResidus
  // Relation du tableau 1
  commentculture := '';
  if ( aTypeConseil = k_Typeconseil_P2O5 ) then
    begin
      // >> P2O5
      aTauxExportation := DbGet_Exportation_P2O5(Nature, EnfouissementResidus, K_VERSION2, K_valeur_vide);
      if (aTauxExportation <> K_valeur_vide) then
        result := aTauxExportation
      else
        begin
          result := K_valeur_vide;
          commentculture := '<b>Relation non définie dans nos bases : Taux d''exportation en P2O5 pour la culture ' +Dictionnaires.IdToLibelle (iddic[diDicCulture], self.Nature, AliasDatabaseName)+ ' ( ' +inttostr(self.Nature)+ ') quand les résidus sont enfouis = ' + booltostr(EnfouissementResidus) + '.</b>';
        end
    end
  else
    begin
      aTauxExportation := DbGet_Exportation_K2O(Nature, EnfouissementResidus, K_VERSION2, K_valeur_vide);
      if (aTauxExportation <> K_valeur_vide) then
        result := aTauxExportation
      else
        begin
          result := K_valeur_vide;
          commentculture := '<b>Relation non définie dans nos bases : Taux d''exportation en K2O pour la culture ' +Dictionnaires.IdToLibelle (iddic[diDicCulture], self.Nature, AliasDatabaseName)+ ' quand les résidus sont ' + '-' + '.</b>';
        end
    end;
end;

{ fin Tculture }


{ début Tcompositions}
procedure TCompositions.ajoute(aTypeElement : integer; aValeurResultat : Double; aUniteResultat : integer);
var
  c : TComposition;
begin
  // Ajout d'un resultat d'analyse dans un analyse
  c := TComposition.Create;
  c.TypeElement := aTypeElement;
  c.ValeurResultat := aValeurResultat;
  c.UniteResultat := aUniteResultat;
  add(c);
end;

procedure Tcompositions.LoadFromXml(aXml: string);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  I : integer;
  XMLdocComposition : TDomDocument;
  aListeComposition : TDomNodeList;
  aNodeComposition : TDomNode;
  nature_element : integer;
  analyse_valeur : double;
  analyse_unite : integer;
begin
  if (aXml = '') then exit;
  try

    // parse xml
    XMLparser := TxmlToDomParser.Create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

      // chargement des trio nature / valeur / unité
      aListeComposition := GetListeFromTagName(XMLdocument, sComposition);
      For I := 0 to aListeComposition.length-1 Do
        begin
          // Xml - 1 composition
          aXml := _NodeToCodeContent(aListeComposition.Item(I));
{$ifdef VER180}
          XMLDocComposition := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
          XMLdocComposition := XMLparser.ParseString(xmlversion + aXml, '', '', nil) as TDomDocument;
{$else}
          XMLDocComposition := XMLParser.Parse (TXmlInputSource.create(xmlVersion + Axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
          aNodeComposition := Tdomnode.create(nil);
          try
            // Nature element
            aNodeComposition := DocToNode(XMLdocComposition, sNatureElement);
            nature_element := StrToInt(NodeToAttributeValue(aNodeComposition, 'value'));
            // Analyse valeur
            aNodeComposition := DocToNode(XMLdocComposition, sAnalyseValeur);
            analyse_valeur := strtofloat(NodeToTextContent(aNodeComposition));
            // Analyse unite
            aNodeComposition := DocToNode(XMLdocComposition, sAnalyseUnite);
            analyse_unite := StrToInt(NodeToAttributeValue(aNodeComposition, 'value'));
          finally
            self.ajoute (nature_element, analyse_valeur, analyse_unite);
          end;
        end;
    finally
    end;
  finally
    XMLparser.free;
  end;
end;
{ fin Tcompositions }

{ début TAnalyses }
procedure TAnalyses.ajoute(aDateAnalyse : TDateTime; aTypeMethode : Integer; aMethodeAnalyse : Integer; aXmlComposition : string);
var
  a : TAnalyse;
begin

  // Ajout d'un resultat d'analyse dans une analyse
  a := TAnalyse.Create;
  a.DateAnalyse := aDateAnalyse;
  a.TypeMethode := aTypeMethode;
  a.MethodeAnalyse := aMethodeAnalyse;

  a.Compositions.LoadFromXml(aXmlComposition);

  add(a);

  // ajout composition sous-jacente ...

end;

procedure TAnalyses.LoadFromXml(aXml: string);
var
  XMLparser : TxmlToDomParser;

  XMLdocument : TDomDocument;
  XMLdocAnalyse : TDomDocument;

  aListe : TDomNodeList;
  aListeAnalyse : TDomNodeList;
  aNodeAnalyse : TDomNode;

  XMLdocComposition : TDomDocument;
  aListeComposition : TDomNodeList;
  aNodeComposition : TDomNode;

  I, J, K : Integer;

  MethodeAnalyse : integer;
  TypeMethode : integer;
  DateAnalyse : TDateTime;
  TypeElement : integer;
  AnalyseValeur : double;
  AnalyseUnite : integer;

  str : string;

  nature_element : integer;
  analyse_valeur : double;
  analyse_unite : integer;

  aXmlComposition : string;
begin
  // Parcours du Xml
  // Création des différentes analyses
  loaderror := '';
  try
    // parse xml
    XMLparser := TxmlToDomParser.Create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

      aListe := GetListeFromTagName(XMLdocument, sAnalyse);
      For I:= 0 to aListe.length-1 Do
         begin
           // Xml correspondant à 1 analyse ...
           aXml := _NodeToCodeContent(aListe.Item(i));
{$ifdef VER180}
           XMLDocAnalyse := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
           XMLdocAnalyse := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
           XMLDocAnalyse := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
           aListeAnalyse := TDomNodeList.create(nil);
           // aListeAnalyse := GetListeFromTagName(XMLdocument, sAnalyse);
           // Besoin création nouveau document ???
           aNodeAnalyse := Tdomnode.create(nil);
           try
             // Pour chaque Analyse on regarde la date et le type d'analyse ...
             try
               aNodeAnalyse := DocToNode(XMLdocAnalyse, sDateAnalyse);
               DateAnalyse := EncodeDate(StrToInt(NodeToAttributeValue(aNodeAnalyse, 'annee')), StrToInt(NodeToAttributeValue(aNodeAnalyse, 'mois')), StrToInt(NodeToAttributeValue(aNodeAnalyse, 'jour')));
             except
               on E: Exception do
                 loaderror := '<b>Erreur de chargement de la date d''analyse de l''analyse récente en P2O5</b>';
             end;
             try
               aNodeAnalyse := DocToNode(XMLdocAnalyse, sMethodeAnalyse);
               MethodeAnalyse := StrToInt(NodeToAttributeValue(aNodeAnalyse,'value'));
             except
               on E: Exception do
                 loaderror := '<b>Erreur de chargement de la methode d''analyse employée pour l''analyse récente en P2O5</b>';
             end;
             try
               aNodeAnalyse := DocToNode(XMLdocAnalyse, sTypeMethode);
               TypeMethode := StrToInt(NodeToAttributeValue(aNodeAnalyse,'value'));
             except
               on E: Exception do
                 loaderror := '<b>Erreur de chargement du type d''analyse employé pour l''analyse récente en P2O5 !</b>';
             end;

             // AnalyseValeur := strtofloat(NodeToTextContent(aNodeAnalyse));
           finally
             if ( (TypeMethode <> 0) and (MethodeAnalyse <> 0) ) then
               // Date et type
               aNodeAnalyse := DocToNode(XMLdocAnalyse, sCompositions);
               if (aNodeAnalyse <> nil) then
                 begin
                   aXmlComposition := _NodeToCodeContent(aNodeAnalyse);
                 end;

               // Test sur type et date + Chargement de l'analyse ...
               ajoute(DateAnalyse, TypeMethode, MethodeAnalyse, aXmlComposition);

               {
               // Ajoute Composition :
               // Composition optionnelle : test présence d'une Composition
                   // Chargement identique à la composition dans une analyse :
                   aListeComposition := GetListeFromTagName(XMLdocument, sComposition);
                   For K := 0 to aListeComposition.length-1 Do
                     begin
                       // Xml - 1 composition
                       aXml := _NodeToCodeContent(aListeComposition.Item(K));
                       XMLdocComposition := XMLparser.ParseString(xmlversion + aXml, '', '', nil) as TDomDocument;
                       aNodeComposition := Tdomnode.create(nil);
                       try
                         // Nature element
                         aNodeComposition := DocToNode(XMLdocComposition, sNatureElement);
                         nature_element := StrToInt(NodeToAttributeValue(aNodeComposition, 'value'));
                         // Analyse valeur
                         aNodeComposition := DocToNode(XMLdocComposition, sAnalyseValeur);
                         analyse_valeur := strtofloat(NodeToTextContent(aNodeComposition));
                         // Analyse unite
                         aNodeComposition := DocToNode(XMLdocComposition, sAnalyseUnite);
                         analyse_unite := StrToInt(NodeToAttributeValue(aNodeComposition, 'value'));
                       finally
                         // self.Compositions.ajoute(nature_element, analyse_valeur, analyse_unite);
                         // ajoute(nature_element, analyse_valeur, analyse_unite);

                         //  Test avec l'objet ...
                         // ajout d'une composition ?
                       end;
                     end;
                 end;
                 }
           end;
         end;
    finally
      // aListe.Free;
    end;
  finally
     XMLparser.Free;
  end;
end;

{ TAnalyse }

constructor TAnalyse.Create;
begin
  Compositions := TCompositions.Create;
end;

destructor TAnalyse.Destroy;
begin
  Compositions.free;
  inherited;
end;

{ TFertilisations }

constructor TFertilisations.create;
begin
  inherited create;
  // DestroyObjects := true;
  //Compositions := TCompositions.Create;
end;

destructor TFertilisations.destroy;
begin
  // Compositions.free;
  inherited;
end;

procedure TFertilisations.LoadFromXml(aXml: string);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodeList;

  XMLdocFertilisation : TDomDocument;
  aListeFertilisation : TDomNodeList;
  aNodeFertilisation : TDomNode;


  XMLdocComposition : TDomDocument;
  aListeComposition : TDomNodeList;
  aNodeComposition : TDomNode;
  aXmlComposition : string;


  I, J, K : Integer;
  TypeFertilisation : integer;
  NatureFertilisation : integer;

  DateApport : tdatetime;
  QuantiteApport : double;
  UniteApport : integer;
//  Composition : TAnalyses;

  str : string;

  nature_element : integer;
  analyse_valeur : double;
  analyse_unite : integer;

begin
  // Parcours du Xml
  // Création des différentes analyses
  try
    // parse xml
    XMLparser := TxmlToDomParser.Create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
      loaderror := '';
      //      aListe := TDomNodeList.create(nil);
      aListe := GetListeFromTagName(XMLdocument, sFertilisation);
      For I:= 0 to aListe.length-1 Do
         begin
           // Xml correspondant à 1 culture
           aXml := _NodeToCodeContent(aListe.Item(i));
{$ifdef VER180}
           XMLDocFertilisation := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
           XMLdocFertilisation := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
{$else}
           XMLDocFertilisation := XMLParser.Parse (TXmlInputSource.create(xmlVersion + axml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
           aListeFertilisation := TDomNodeList.create(nil);
           aListeFertilisation := GetListeFromTagName(XMLdocument, sFertilisation);
           aNodeFertilisation := Tdomnode.create(nil);
           try

             try
               aNodeFertilisation := DocToNode(XMLdocFertilisation, sTypeFertilisation);
               TypeFertilisation := StrToInt(NodeToAttributeValue(aNodeFertilisation,'value'));
             except
               on EConvertError do
                 loaderror := 'Type de la fertilisation Numero' +inttostr(I+1)+ ' non défini.';
             end;

             try
               aNodeFertilisation := DocToNode(XMLdocFertilisation, sNatureFertilisation);
               NatureFertilisation := StrToInt(NodeToAttributeValue(aNodeFertilisation,'value'));
             except
               on EConvertError do
                 loaderror := 'Nature de la fertilisation Numero' +inttostr(I+1)+ ' non défini.';
             end;

             try
               aNodeFertilisation := DocToNode(XMLdocFertilisation, sDateApport);
               if ( (StrToInt(NodeToAttributeValue(aNodeFertilisation,'annee')) = 0 ) OR (StrToInt(NodeToAttributeValue(aNodeFertilisation,'mois')) = 0 ) OR (StrToInt(NodeToAttributeValue(aNodeFertilisation,'jour'))= 0) ) then
                 loaderror := 'Date de la fertilisation Numero' +inttostr(I+1)+ ' non définie.'
               else
                 DateApport := EncodeDate(StrToInt(NodeToAttributeValue(aNodeFertilisation,'annee')),StrToInt(NodeToAttributeValue(aNodeFertilisation,'mois')),StrToInt(NodeToAttributeValue(aNodeFertilisation,'jour')));
             except
               on EConvertError do
                 loaderror := 'Date de la fertilisation Numero' +inttostr(I+1)+ ' non définie.';
             end;

             try
               aNodeFertilisation := DocToNode(XMLdocFertilisation, sQuantiteApport);
               QuantiteApport := strtofloat(NodeToTextContent(aNodeFertilisation));
             except
               on EConvertError do
                 loaderror := 'Quantité de l''apport de la fertilisation Numero' +inttostr(I+1)+ ' non défini.';
             end;

             try
               aNodeFertilisation := DocToNode(XMLdocFertilisation, sUniteApport);
               UniteApport := StrToInt(NodeToAttributeValue(aNodeFertilisation,'value'));
             except
               on EConvertError do
                 loaderror := 'Unité de l''apport de la fertilisation Numero' +inttostr(I+1)+ ' non défini.';
             end;

             // Composition optionnelle : test présence d'une Composition
             aXmlComposition := '';
             aNodeFertilisation := DocToNode(XMLdocFertilisation, sCompositions);
             if (aNodeFertilisation <> nil) then
               begin
                 // extraction du xml ...
                 aXmlComposition := _NodeToCodeContent(aNodeFertilisation);
                 {
                 // Chargement identique à la composition dans une analyse :
                 aListeComposition := GetListeFromTagName(XMLdocument, sComposition);
                 For K := 0 to aListeComposition.length-1 Do
                   begin
                     // Xml - 1 composition
                    aXml := _NodeToCodeContent(aListeComposition.Item(K));
                    XMLdocComposition := XMLparser.ParseString(xmlversion + aXml,'','',nil) as TDomDocument;
                    aNodeComposition := Tdomnode.create(nil);
                    try
                      // natureelement
                      aNodeComposition := DocToNode(XMLdocComposition, sNatureElement);
                      nature_element := StrToInt(NodeToAttributeValue(aNodeComposition,'value'));
                      // analysevaleur
                      aNodeComposition := DocToNode(XMLdocComposition, sAnalyseValeur);
                      analyse_valeur := strtofloat(NodeToTextContent(aNodeComposition));
                      // analyseunite
                      aNodeComposition := DocToNode(XMLdocComposition, sAnalyseUnite);
                      analyse_unite := StrToInt(NodeToAttributeValue(aNodeComposition,'value'));
                    finally
                      // self.Compositions.ajoute(nature_element, analyse_valeur, analyse_unite);
                    end;
                   end; }
               end;
           finally
             if (TypeFertilisation <> 0) then
               // création Fertilisation 
               ajoute(TypeFertilisation, NatureFertilisation, DateApport, UniteApport, QuantiteApport, aXmlComposition);
           end;
         end;
    finally
      // aListe.Free;
    end;
  finally
     XMLparser.Free;
  end;
end;

procedure TFertilisations.ajoute(aTypeFertilisation : Integer; aNatureFertilisation : integer; aDateApport : TDateTime; aUniteApport : Integer; aQuantiteApportee : Double; aXmlComposition : string);
var
  f : TFertilisation;
begin
// ajout d'une fertilisation
  f := TFertilisation.Create;
  f.TypeFertilisation := aTypeFertilisation;
  f.NatureFertilisation := aNatureFertilisation;
  f.DateApport := aDateApport;
  f.UniteApport := aUniteApport;
  f.QuantiteApportee := aQuantiteApportee;
  if (aXmlComposition <> '') then
    f.Compositions.LoadFromXml(aXmlComposition);
  add(f);
end;
{ fin TFertilisations }


{ debut TFertilisation }
function TFertilisation.GetAnneeCampagne: integer;
begin
  // A quelle campagne est associé cette fertilisation ?
  // Jan - Jt : n
  // Jt - Dec : n+1
  if ( (ExtractMonth(DateApport) >= 7) and  (ExtractMonth(DateApport) <= 12) )  then
    result := ExtractYear(DateApport) + 1
  else
    result := ExtractYear(DateApport);
end;

function TFertilisation.Apport ( aTypeConseil : integer ) : double;
var
  compositionP2O5 : double;
  i : integer;
  item : TComposition;
begin
      // - Fertilisation organique :
      // Dépend de la quantité apportée
      // et de la nature du fertilisant (via tab 7)

      // - Fertilisation minérale :
      // Dépend de la quantité apportée
      // et de la composition N/P/K (via tab 11)

      // - Fertilisation ecume :
      // Dépend de la quantité apportée
      // et de la nature du fertilisant (via tab 7)

      // Renvoi apport exprimé en Kg de P2O5 / ha ou en Kg de P2O5 / ha.

      if (TypeFertilisation = k_typefertilisation_minerale) then
        begin
          // Relation fonction de la composition N/P/K
          // Balayage de l'objet composition pour récupére la teneur en N, P, K
          for i := 0 to Compositions.Count-1 do
          begin
            item := Tcomposition(compositions.items[i]);
            with item do
             // si analyse en PK :
             if ( (item.TypeElement = k_typeelement_P) and (aTypeConseil = k_typeconseil_P2O5) )  then
               begin
                 // quantité engrais apporté t / ha
                 // composition  NPK exprimée en % kg P2O5 / t d'amendement
                 // >> resultat = kg P2O5 / ha
                 result := ( QuantiteApportee *  item.ValeurResultat / 100 );
               end
             else if ( (item.TypeElement = k_typeelement_K) and (aTypeConseil = k_typeconseil_K2O) ) then
               begin
                 // quantité engrais apporté t / ha
                 // composition  kg K2O / t
                 // >> resultat = kg K2O / ha
                 result := ( QuantiteApportee *  item.ValeurResultat / 100);
               end;
           end;
        end
      else
        // Organique
        // et Ecumes
        begin
          if (aTypeConseil = k_typeconseil_P2O5) then
            begin
              // autres fertilisations lecture de la composition dans la table :
              result := DbGet_Composition_P2O5(self.NatureFertilisation, K_valeur_vide);
            end
          else if ( (aTypeConseil = k_typeconseil_K2O) ) then
            begin
              // autres fertilisations lecture de la composition dans la table :
              result := DbGet_Composition_K2O(self.NatureFertilisation, K_valeur_vide);
            end
        end;
end;

constructor TFertilisation.create;
begin
  inherited create;
  // DestroyObjects := true;
  Compositions := TCompositions.Create;
end;

destructor TFertilisation.destroy;
begin
  Compositions.free;
  inherited;
end;

function TFertilisation.getFertilisationDescription: string;
var
  str : string;
begin
  //
  if ( self.TypeFertilisation = k_typefertilisation_minerale ) then
    begin
      str := 'Type de fertilisation : Fertilisation minérale';
    end
    else if ( self.TypeFertilisation = k_typefertilisation_organique ) then
      begin
        str := 'Type de fertilisation : Fertilisation organique';
        str := str + ' - Nature de la fertilisation :'+Dictionnaires.IdToLibelle (iddic[diDicAmendementORG], self.NatureFertilisation, AliasDatabaseName);
      end
      else if ( self.TypeFertilisation = k_typefertilisation_ecume ) then
        begin
          str := 'Type de fertilisation : Autres fertilisations';
          str := str + ' - Nature de la fertilisation :'+Dictionnaires.IdToLibelle (iddic[diDicAmendementCA], self.NatureFertilisation, AliasDatabaseName);
        end;
  str := str + ' - Quantité Apportée : ' +floattostr(QuantiteApportee) + ' - Date d''apport : ' +datetostr(self.DateApport);
  //
  result := str;
end;

{ Tcomposition }

function Tcomposition.getCompositionDescription: string;
begin
//
  result := 'Nature de l''élément :' +Dictionnaires.IdToLibelle (iddic[diDicElementFertilisant], self.fTypeElement, AliasDatabaseName) + ' Composition : ' +floattostr(self.ValeurResultat);
  // result := 'Nature élément :' +Dictionnaires.IdToLibelle (iddic[diDicElementFertilisant], self.fTypeElement, AliasDatabaseName) + ' Analyse unité : ' + Dictionnaires.IdToLibelle (iddic[diDicUniteMesure], self.fUniteResultat, AliasDatabaseName)+ ' Valeur : ' +floattostr(self.ValeurResultat);
  //   result := 'Nature élément :' +inttostr(self.fTypeElement)+ ' Analyseunité:' +inttostr(self.fUniteResultat)+ ' Analysevaleur:' +floattostr(self.ValeurResultat);
end;

procedure TFertilisation.ajouteComposition(aTypeAnalyse,
  aTypeElement: Integer; aDate: TDateTime; aValeurResultat: Double;
  aUniteResultat: Integer);
var
  objAnalyse : TAnalyse;
begin
  // ajout de la composition d'un element
  try
  {
    objAnalyse := TAnalyse.create;
    objAnalyse.TypeElement := aTypeElement;
    objAnalyse.ValeurResultat := aValeurResultat;
    objAnalyse.UniteResultat := aUniteResultat;
   }
    compositions.add(objAnalyse);
  finally
  end;
end;
{ Fin Fertilisation }


end.
