{ 13/11/2011 18:30:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ Chargement du XML de l'objet Fertibet et des objets Culture, Analyse, Fertilisation }
unit UObjFertibet;

interface

uses
  Windows, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, UPlageDates, ctnSystools, Collection,
{$ifdef HectorLib}
  LibDictionnary,
{$else}
  dictios,
{$endif}
  msxml, xmlTools, //version3
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
  XDOM_3_1,
{$else}
  dkadomCore,
{$endif}
{$endif}
  IdDictios,
  UObjFertibetAgroInput;

type
{Description de l'objet et de ses fonctionalités}
TobjFertibet = class(TObject)
  private
    { Déclarations privées }
    fVersion: integer;
    FAliasDatabaseName : string;
    FIpSite : string;
    FGraphWidth : Integer;
    FGraphHeight : Integer;
    FDecimalSeparator : char;
    FDestinationFormat : String;
    Function  GetCampagne : Integer;
    function getDateConseil: string;
    procedure setDateConseil(tStrDate: string);
  protected
    { Variables utilisée dans UobjFertibetCalculs }
    FCultures : TCultures;
    FAnalyses : TAnalyses;
    FFertilisations : TFertilisations;
    FDoseApportP2O5 : double;
    Fcodepostal : integer;
    FDateConseil : tdatetime;
    Fnomparcelle : string;

    FanneeN_1 : integer;
    FanneeN_2 : integer;
    FAnneeN: integer;

    // Bilan K2O
    FDoseApportMineralPreconiseK2O : double;
    FDoseApportK2O : double;
    FFertilisationOrganiqueK2O_AnneeN : double;
    FCoefK2O : double;
    FDevenirPrecedentK2O_Anne1 : boolean;
    FPasseFertilisationK2O : integer;
    FExigenceK2O : integer;
    FSSK2O : integer;
    FPFK2O : integer;
    FTrenforceK2O : double;
    FTimpasseK2O : double;

    FBilanK2O_Annees1et2 : double;
    FBilanK2O_Annee1 : double;
    FBilanK2O_Annee2 : double;

    FExportationK2O_AnneeN : double;
    FExportationK2O_Annee1 : double;
    FExportationK2O_Annee2 : double;

    FFertilisationK2O_Annee1 : double;
    FFertilisationK2O_minerale_Annee1 : double;
    FFertilisationK2O_organique_Annee1 : double;
    FFertilisationK2O_ecumes_Annee1 : double;

    FFertilisationK2O_Annee2 : double;
    FFertilisationK2O_minerale_Annee2 : double;
    FFertilisationK2O_organique_Annee2 : double;
    FFertilisationK2O_ecumes_Annee2 : double;

    //Bilan P2O5
    FDoseApportMineralPreconiseP2O5 : double;

    FFertilisationOrganiqueP2O5_AnneeN : double;

    FCoefP2O5 : double;
    FPasseFertilisationP2O5 : integer;
    FExigenceP2O5 : integer;
    FSSP2O5 : integer;
    FPFP2O5 : integer;

    FTypeSol : integer;
    FCaCo3 : integer;
    FArgile : integer;
    FSable : integer;

    FTrenforceP2O5 : double;
    FTimpasseP2O5 : double;

    FBilanP2O5_Annees1et2 : double;
    FBilanP2O5_Annee1 : double;
    FBilanP2O5_Annee2 : double;

    FExportationP2O5_AnneeN : double;
    FExportationP2O5_Annee1 : double;
    FExportationP2O5_Annee2 : double;

    FFertilisationP2O5_Annee1 : double;
    FFertilisationP2O5_organique_Annee1 : double;
    FFertilisationP2O5_ecumes_Annee1 : double;
    FFertilisationP2O5_minerale_Annee1 : double;

    FFertilisationP2O5_Annee2 : double;
    FFertilisationP2O5_organique_Annee2 : double;
    FFertilisationP2O5_ecumes_Annee2 : double;
    FFertilisationP2O5_minerale_Annee2 : double;

    // xml des paramètres de type collection :
    FxmlCultures : string;
    FxmlAnalyses : string;
    FxmlFertilisations : string;

    Fcomment : TStringList;

    // Variables remplies lors de l'analyse des paramètres ...
    FCultureAnneeN : integer;
    // FAnalyseRecente : double;
    FTeneurActuelleP2O5 : double;
    FTeneurActuelleK2O : double;
    FAnalyseRecenteMethodeAnalyse : integer;


		function getVersion: integer;

  public
    ChargementParametres : boolean;
    areParamsCorrect: boolean;  
    constructor Create;
    destructor Destroy;
    function LocalDecimalSeparator : char;
    procedure ClearDatas;
    property AliasDatabaseName : string read FAliasDatabaseName Write fAliasDatabaseName;
    property IpSite : string read FIpSite Write fIpSite;
    property DestinationFormat : String read FDestinationFormat write FDestinationFormat;
    property GraphWidth : Integer read FGraphWidth write FGraphWidth;
    property GraphHeight : Integer read FGraphHeight write FGraphHeight;
    property Comment : TStringList read FComment;
    property version: integer read fVersion write fVersion;
    property cultures: TCultures read FCultures write FCultures;
    { Déclarations publiques }

    // K2O
    property  DoseApportMineralPreconiseK2O : double read FDoseApportMineralPreconiseK2O;
    // P2O5
    // Variables de calcul intermédiaire
    // Niveau 1
    property  DoseApportMineralPreconiseP2O5 : double read FDoseApportMineralPreconiseP2O5;
    // Niveau 2
    property DoseApportP2O5 : double read FDoseApportP2O5;
    property FertilisationOrganiqueP2O5_AnneeN : double read FFertilisationOrganiqueP2O5_AnneeN;
    // Niveau 3
    property  CoefP2O5 : Double read FCoefP2O5;
    //property  Exportation_AnneeN : double read getExportationP2O5_AnneeN;
    // Niveau 4
    property  PasseFertilisationP2O5 : integer read FPasseFertilisationP2O5;
    property  ExigenceP2O5 : integer read FExigenceP2O5;
    property  SSP2O5 : integer read FSSP2O5;
    // Niveau 5
    property  PFP2O5 : integer read FPFP2O5;
    property  TypeSol : integer read FTypeSol;
    // --
    property  TrenforceP2O5 : double read FTrenforceP2O5;
    property  TimpasseP2O5 : double read FTimpasseP2O5;
    property  TeneurActuelleP2O5 : double read FTeneurActuelleP2O5;
    // Niveau 6
    property  BilanP2O5_Annees1et2 : double read FBilanP2O5_Annees1et2;
    // Niveau 7
    property  BilanP2O5_Annee1 : double read FBilanP2O5_Annee1;
    property  BilanP2O5_Annee2 : double read FBilanP2O5_Annee2;
    // niveau 8
    property  FertilisationP2O5_Annee1 : double read FFertilisationP2O5_Annee1;
    property  ExportationP2O5_Annee1 : double read FExportationP2O5_Annee1;
    property  FertilisationP2O5_Annee2 : double read FFertilisationP2O5_Annee2;
    property  ExportationP2O5_Annee2 : double read FExportationP2O5_Annee2;
    																							
    property  FertilisationK2O_Annee1 : double read FFertilisationK2O_Annee1;
    property  ExportationK2o_Annee1 : double read FExportationK2O_Annee1;
    property  FertilisationK2O_Annee2 : double read FFertilisationK2O_Annee2;
    property  ExportationK2O_Annee2 : double read FExportationK2O_Annee2;
    // niveau 9
    property  FertilisationP2O5_Minerale_Annee1 : double read FFertilisationP2O5_minerale_Annee1;
    property  FertilisationP2O5_Organique_Annee1 : double read FFertilisationP2O5_organique_Annee1;
    property  FertilisationP2O5_Ecumes_Annee1 : double read FFertilisationP2O5_ecumes_Annee1;
    property  FertilisationP2O5_Minerale_Annee2 : double read FFertilisationP2O5_minerale_Annee2;
    property  FertilisationP2O5_Organique_Annee2 : double read FFertilisationP2O5_organique_Annee2;
    property  FertilisationP2O5_Ecumes_Annee2 : double read FFertilisationP2O5_ecumes_Annee2;
    {determine la campagne pour laquelle le conseil se refere}

		function getCampagneConseil: integer;
    property dateConseil: string read getDateConseil write setDateConseil;
    Procedure LoadFromSoapString(const aXml : String);
    Function  SaveAsSoapString : String;
//    Procedure Clear;
    Procedure LoadParametreValidation;
    Procedure Params_to_comment;
    Function  StringListToStr(SL: TStringList) : String; // not usefull
    Function  CheckData : string;
    Function  CheckObjects : Boolean;
end;


{Contient les données }


implementation

uses
  comctrls, UObjFertibetConstantes, ctnconsts,
  (*
  xmltools,
{$ifdef VER180}
  XDOMCore,
{$else}
  XDOM_3_1,
{$endif}
*)
  XMLDataset, JvJCLUtils;

{ TobjFertibet }
constructor TobjFertibet.Create;
begin
  inherited Create;
  FGraphWidth := 400;
  FGraphHeight := 400;
  //  FPlageInterdictionIrrigation := TPlageDateCollection.Create;
  fDecimalSeparator := decimalSeparator;

  // Création objets privés
  FCultures := TCultures.Create();
  FAnalyses := TAnalyses.Create;
  FFertilisations := TFertilisations.Create;
  Fcomment := TStringList.Create;
end;

destructor TobjFertibet.Destroy;
begin
  // FPlageInterdictionIrrigation.Free;
  // Destruction objets privés
  FCultures.Free;
  FAnalyses.Free;
  FFertilisations.Free;
  Fcomment.Free;
  inherited Destroy;
end;

function TObjFertibet.getVersion: integer;
begin
  if fVersion = 0 then
  begin
    fVersion := K_VERSION2;
  end;
  result := fVersion;
end;

function TobjFertibet.LocalDecimalSeparator : char;
begin
  Result := fDecimalSeparator;
end;

procedure TobjFertibet.ClearDatas;
begin
  // nettoyage des variables
  Fcomment.Clear;
  FxmlCultures := '<cultures></cultures>';
  FxmlAnalyses := '<analyses></analyses>';
  FxmlFertilisations := '<fertilisations></fertilisations>';
  (*
	while FCultures.Count > 0 do
  begin
  	FCultures.FreeObject(FCultures.First);
  end;
  *)
  FCultures.Clear;
  Fcultures.LoadFromXml(FxmlCultures);

  (*
	while FAnalyses.Count > 0 do
  begin
  	FAnalyses.FreeObject(FAnalyses.First);
  end;
  *)
  FAnalyses.Clear;
  FAnalyses.LoadFromXml(FxmlAnalyses);

  (*
	while FFertilisations.Count > 0 do
  begin
  	FFertilisations.FreeObject(FFertilisations.First);
  end;
  *)
  FFertilisations.Clear;
  FFertilisations.LoadFromXml(FxmlFertilisations);
end;

Function TobjFertibet.GetCampagne : integer;
begin
  Result := 0;
  {
  if (FDateDebutBilan = 0) then
    Result := Year(FDateFinBilan)
  else
    if (Year(FDateDebutBilan) = Year(FDateFinBilan)) then
      begin
        Result := Year(FDateDebutBilan);
      end
    else
      if ( Year(FDateFinBilan) - Year(FDateDebutBilan) = 1) then
        begin
          // Bilan sur une campagne (1 année + qq mois)
          Result := Year( trunc((FDateFinBilan + FDateDebutBilan) /2) );
        end
      else
        begin
          // Bilan sur + eur mois
          // Pas d'années de campagne ...
        end;
}
end;
// public

{
procedure TobjFertibet.Clear;
begin
    FxmlCultures := '';
    FxmlAnalyses := '';
    FxmlFertilisations := '';
    Fcomment.Clear;
end;
}

procedure TobjFertibet.LoadFromSoapString(const aXml: String);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodelist;
  ch : string;
  chTypeSol : string;
begin
      //ClearDatas;
      Fcomment.Add('<' + sResultatchargementparametres + '>');
      ChargementParametres := true;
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
        ch := XmlTagToString (XMLdocument, stDecimalSeparator);
        if ch <> '' then
           fDecimalSeparator := ch[1];

        // ch := XmlTagToString (XMLdocument, sParcelleName);

        // Localisation géographique :
        try
          Fcodepostal := strtoint (XmlTagToAttributeValue (XMLdocument, sCodePostal, 'value'));
        except
          on E: Exception do
            begin
              fComment.add('<b>Problème lors du chargement du code postal !</b>');
              ChargementParametres := false;
              exit;
            end;
        end;

        // Nom parcelle :
        try
          Fnomparcelle := (XmlTagToString (XMLdocument, sNomParcelle));
        except
          // Optionnel
          fComment.add('<b>Problème lors du chargement du nom de la parcelle !</b>');
          Fnomparcelle := '';
        end;

        // Type de sol :
        try
          chTypeSol := XmlTagToAttributeValue (XMLdocument, stypesol, 'value');
          if (chTypeSol <> '') then
            FTypeSol :=  strtoint (chTypeSol)
          else
            begin
              // optionnelle ; le sol peut être définit par la composition
              //Comment.add('Nature du type de sol non definie');
              FTypeSol := 0;
            end;
        except
          // Optionnel
          fComment.add('<b>Problème lors du chargement du type de sol !</b>');
          FTypeSol := 0;
          ChargementParametres := false;
          exit;
        end;

        if (FTypeSol = 0) then
          begin
        // chargement obligatoire composition du sol
        // FCaCo3
        try
        FCaCo3 :=  strtoint (XmlTagToAttributeValue (XMLdocument, sCaCo3, 'value'));
        except
          // Optionnel
          fComment.add('<b>Problème lors du chargement de la composition du sol (CaCo3)</b>');
          FCaCo3 := 0;
          ChargementParametres := false;
          exit;
        end;

        // FArgile
        try
        FArgile :=  strtoint (XmlTagToAttributeValue (XMLdocument, sArgile, 'value'));
        except
          // Optionnel
          fComment.add('<b>Problème lors du chargement de la composition du sol (Argile)</b>');
          FArgile := 0;
          ChargementParametres := false;
          exit;
        end;

        // FSable
        try
        FSable :=  strtoint (XmlTagToAttributeValue (XMLdocument, sSable, 'value'));
        except
          // Optionnel
          fComment.add('<b>Problème lors du chargement de la composition du sol (Sable)</b>');
          FSable := 0;
          ChargementParametres := false;
          exit;
        end;

        end;

        // Date conseil :
        try
        FDateConseil := XmlTagToDate (XMLdocument, sDateConseil);
        FanneeN := GetCampagneConseil;
  			FanneeN_1 := FanneeN-1;
  			FanneeN_2 := FanneeN-2;
        except
          fComment.add('<b>Problème lors du chargement de la date du conseil !</b>');
          ChargementParametres := false;
          exit;
        end;

        // Cultures :
        try
        aListe := GetListeFromTagName(XMLdocument, sCultures);
        if (aListe = nil) then Exit;
        if (aListe.length > 0) then
          begin
            FxmlCultures := _ListToCodeContent(aListe);
            FCultures.LoadFromXml(FxmlCultures);
          end;
        finally
          if (FCultures.loaderror <> '') then
            begin
              fComment.add(FCultures.loaderror);
              ChargementParametres := false;
            end;
        end;

        if (ChargementParametres = false) then exit;

        // Analyses :
        try
          aListe := GetListeFromTagName(XMLdocument, sAnalyses);
          if (aListe = nil) then Exit;
          if (aListe.length > 0) then
          begin
            FAnalyses.loaderror := '';
            FxmlAnalyses := _ListToCodeContent(aListe);
            FAnalyses.LoadFromXml(FxmlAnalyses);
          end;
        finally
          if (FAnalyses.loaderror <> '') then
            begin
              fComment.add(FAnalyses.loaderror);
              // Comment.add('Problème lors du chargement de l''analyse récente en P2O5');
              ChargementParametres := false;
            end;
        end;

        if (ChargementParametres = false) then exit;

        // Fertilisations :
        try
        aListe := GetListeFromTagName(XMLdocument, sFertilisations);
        if (aListe = nil) then Exit;
        if (aListe.length > 0) then
          begin
              fXmlFertilisations := _ListToCodeContent(aListe);
            FFertilisations.LoadFromXml(FxmlFertilisations);
          end;
        finally
          if (FFertilisations.loaderror <> '') then
            begin
              fComment.add(FFertilisations.loaderror);
              ChargementParametres := false;
             end;
        end;

    finally
      if (ChargementParametres = false) then
        fcomment.Add('<b>Impossible de charger vos paramètres !</b>')
      else
        fcomment.Add('Chargement des paramètres réussi !' + '<br/>');
      fcomment.Add('</' + sResultatchargementparametres + '>');
      XMLParser.Free;
    end;
end;

function TObjFertibet.GetCampagneConseil: integer;
begin
  // A quelle Campagne appartient ce conseil ?
//  if ( (ExtractMonth(FDateConseil) >= 7) and (ExtractMonth(FDateConseil) <= 3) )  then
  // conseils de début d'année
  if ( (ExtractMonth(FDateConseil) >= 1) and (ExtractMonth(FDateConseil) <= 7) )  then
    result := ExtractYear(FDateConseil)
  else
  // conseils de fin d'année
  // apport pour la campagne suivante
    result := ExtractYear(FDateConseil) +1 ;
end;

function TObjFertibet.getDateConseil: string;
begin
  result := DateToStr(FDateConseil);
end;

procedure TObjFertibet.setDateConseil(tStrDate: string);
begin
	FDateConseil := StrToDate(tStrDate);
end;


function TobjFertibet.SaveAsSoapString: String;
var
  s : Tstringlist;
begin
    //  write object content into a xml scheme

    S := Tstringlist.Create;
    try
      S.Clear;
      S.Add('<' + SParamFertibet + '>');
      S.Add(TagStr(sDoseApportMineralPreconiseK2O , floatToStr(DoseApportMineralPreconiseK2O)));
      S.Add(TagStr(sDoseApportMineralPreconiseP2O5, floatToStr(DoseApportMineralPreconiseP2O5)));
      S.Add(TagStr(sDoseApportP2O5, floatToStr(DoseApportP2O5)));
      S.Add(TagStr(sFertilisationOrganiqueP2O5_AnneeN, floatToStr(FertilisationOrganiqueP2O5_AnneeN)));
      S.Add(TagStr(sCoefP2O5, floatToStr(CoefP2O5)));
      S.Add(TagStr(sPasseFertilisationP2O5, floatToStr(PasseFertilisationP2O5)));
      S.Add(TagStr(sExigenceP2O5, floatToStr(ExigenceP2O5)));
      S.Add(TagStr(sSSP2O5, floatToStr(SSP2O5)));
      S.Add(TagStr(sPFP2O5, floatToStr(PFP2O5)));
      S.Add(TagStr(sTrenforceP2O5, floatToStr(TrenforceP2O5)));
      S.Add(TagStr(sTimpasseP2O5, floatToStr(TimpasseP2O5)));
      S.Add(TagStr(sTeneurActuelleP2O5, floatToStr(TeneurActuelleP2O5)));
      S.Add(TagStr(sBilanP2O5_Annees1et2, floatToStr(BilanP2O5_Annees1et2)));
      S.Add(TagStr(sBilanP2O5_Annee1 , floatToStr(BilanP2O5_Annee1)));
      S.Add(TagStr(sBilanP2O5_Annee2 , floatToStr(BilanP2O5_Annee2)));
      S.Add(TagStr(sFertilisationP2O5_Annee1, floatToStr(FertilisationP2O5_Annee1)));
      S.Add(TagStr(sExportationP2O5_Annee1, floatToStr(ExportationP2O5_Annee1)));
      S.Add(TagStr(sFertilisationP2O5_Annee2, floatToStr(FertilisationP2O5_Annee2)));
      S.Add(TagStr(sExportationP2O5_Annee2, floatToStr(ExportationP2O5_Annee2)));
      S.Add(TagStr(sFertilisationP2O5_Minerale_Annee1, floatToStr(FertilisationP2O5_Minerale_Annee1)));
      S.Add(TagStr(sFertilisationP2O5_Organique_Annee1, floatToStr(FertilisationP2O5_Organique_Annee1)));
      S.Add(TagStr(sFertilisationP2O5_Ecumes_Annee1, floatToStr(FertilisationP2O5_Ecumes_Annee1)));
      S.Add(TagStr(sParcelleName, floatToStr(FertilisationP2O5_Ecumes_Annee1)));
      S.Add(TagStr(sFertilisationP2O5_Minerale_Annee2, floatToStr(FertilisationP2O5_Minerale_Annee2)));
      S.Add(TagStr(sFertilisationP2O5_Organique_Annee2, floatToStr(FertilisationP2O5_Organique_Annee2)));
      S.Add(TagStr(sFertilisationP2O5_Ecumes_Annee2, floatToStr(FertilisationP2O5_Ecumes_Annee2)));
      S.Add('</' + SParamFertibet + '>');
    finally
      result := S.Text;
    end;
end;

function TobjFertibet.StringListToStr(SL: TStringList) : String;
var
  I : Integer;
begin
   Result := '';
   For I:= 0 to SL.Count-1 do
   begin
      Result := Result + LeftStr (SL.Strings[I],Length(SL.Strings[I]));
   end;
end;

Function TobjFertibet.CheckData : string;
begin
  // check all properties of object
  // send error message as result
end;

Function TobjFertibet.CheckObjects : Boolean;
var
  Str1, Str2 : String;
begin
  // Check if we need to save files associates with objects :
  Result := False;
{
  ////// Object Irrigation //////
  // Post object to update Modified properties
  // for only "return" key pressed
  MadBH.MCtnIRR.Post;
  if (MadBH.MCtnIRR.OneModified) then
    begin
      // string to char
      Str1 := stSauveFichierBeg + MadBH.ObjBilanHydrique.TourDeauFilename + stSauveFichierEnd;
      Str2 := stApplication;
      if (MadBH.ObjBilanHydrique.TourDeauFilename <> '') then
        if (Application.MessageBox(Pchar(Str1),Pchar(Str2),MB_YESNO) = IDYES) then
          begin
            // Save this file
            Result := True;
            MadBH.ObjBilanHydrique.SaveDataToFileName(False, MadBH.MCtnIRR.AsXML, MadBH.ObjBilanHydrique.FTourDeauFilename);
            // Warning : doyouwanasavedata? - no filename defined
            // MadBH.ObjBilanHydrique.LoadDataFromFileName(False,Str);
          end
      else
        begin
          // No, I dont wana save
          // refresh grid from object
          Result := True;
        end
    end;  }
end;
procedure TobjFertibet.LoadParametreValidation;
begin
  // Affectation à l'objet des paramètres
  // de test ... 

  // Description de la situation :

  // Soit xml en dur ???
  // Soit instantiation à la volée ...

  Fnomparcelle := 'ParametreValidation1';

end;

{ TobjFertibet }



procedure TobjFertibet.Params_to_comment;
var
  i, j : integer;
  ctemp : TCulture;
  atemp : TAnalyse;
  compo_temp : TComposition;
  ftemp : TFertilisation;
begin
  // ---
  // Description des différentes variables
  // dans les commentaires :

  fcomment.Add('>> Début de la description des paramètres' );

  //  Description : Localisation géographique ...
  fcomment.Add('Code postal dont dépend la parcelle :' +IntToStr(Fcodepostal));

    //  Nom de la parcelle
  fcomment.Add('Nom de la parcelle :' +(Fnomparcelle));

  // Type de sol
  fcomment.Add('Type de sol :' + Dictionnaires.IdToLibelle (iddic[diDicTypeSol], TypeSol, AliasDatabaseName) );

    // recherche à partir d'un composition ...
  if (FTypeSol = 0) then
    begin
      // Définition du type de sol par sa composition
      fcomment.Add('Type de sol défini par sa composition : ');

      // a faire : vérifier la validité de la composition ...

      fcomment.Add('Composition Sable :' + inttostr(FSable) );
      fcomment.Add('Composition Argile :' + inttostr(FArgile) );
      fcomment.Add('Composition Caco3 :' + inttostr(FCaCo3) );
    end;
  
  // cultures
  if (fCultures.Count > 0) then
    begin
      try
        ctemp := Tculture.create;
        fcomment.Add('Cultures :');
        if (FCultures.Count = 1) then
          fcomment.Add( ' 1 culture saisie' )
        else
          fcomment.Add( inttostr(FCultures.Count) + ' cultures saisies' );

        for i:= 0 to FCultures.Count-1 do
          begin
            ctemp := FCultures.Items[i];
            fcomment.Add('Culture Numero '+inttostr(I+1));
            fcomment.Add('Nature :'+IntToStr(ctemp.Nature));
            // fcomment.Add('Annee :'+IntToStr(ctemp.AnneeCampagne));
            fcomment.Add('Valeur du rendement :'+FloatToStr(ctemp.ValeurRendement));
            //fcomment.Add('Uniterendement :'+IntToStr(ctemp.UniteRendement));
            if (ctemp.EnfouissementResidus) then
               fcomment.Add('Enfouissement des résidus : Oui')
            else
               fcomment.Add('Enfouissement des résidus : Non');
            fcomment.Add('Datede récolte :'+ DateToStr(ctemp.DateRecolte));
            fcomment.Add('Date d''implantation : '+DateToStr(ctemp.DateImplantation));
          end;
        finally
          ctemp.free;
        end;
    end
  else
    fcomment.Add('Pas de culture saisie ...');

  // analyses
  if (fAnalyses.Count > 0) then
    begin
      try
        atemp := TAnalyse.create;
        fcomment.Add('Analyses :');
        if (FAnalyses.Count = 1) then
          fcomment.Add( ' 1 analyse saisie' )
        else
          fcomment.Add( inttostr(FAnalyses.Count) + ' analyses saisies' );
        for i:= 0 to FAnalyses.Count-1 do
          begin
            atemp := FAnalyses.Items[i];
            // Description de l'analyse :
            fcomment.Add('Analyse numéro '+inttostr(I+1)+ ':');
            fcomment.Add('Type Methode :'+inttostr(atemp.TypeMethode));
            fcomment.Add('Methode Analyse :'+inttostr(atemp.MethodeAnalyse));
            fcomment.Add('Date Analyse :'+DateToStr(atemp.DateAnalyse));
            // Résultats d'analyse :
            fcomment.Add('Resultat de l''analyse :');
            for j:= 0 to atemp.Compositions.Count-1 do
              begin
                compo_temp := atemp.Compositions.Items[J];
                fcomment.Add('Composition élément numéro '+inttostr(J+1)+ ':');
                fcomment.Add('Type élément :'+inttostr(compo_temp.TypeElement));
                fcomment.Add('Valeur du résultat :'+floattostr(compo_temp.ValeurResultat));
                fcomment.Add('Unité du résultat :'+inttostr(compo_temp.UniteResultat));
              end;
          end;
        finally
          atemp.free;
        end;
    end
  else
    fcomment.Add('pas d''analyse saisie ...');

  // fertilisations
  if (fFertilisations.Count > 0) then
    begin
      try
        ftemp := TFertilisation.create;
        fcomment.Add('Analyses :');
        if (fFertilisations.Count = 1) then
          fcomment.Add( inttostr(fFertilisations.Count) + ' 1 fertilisation saisie' )
        else
          fcomment.Add( inttostr(fFertilisations.Count) + ' fertilisations saisies' );
        for i:= 0 to fFertilisations.Count-1 do
          begin
            ftemp := fFertilisations.Items[i];
            fcomment.Add('Fertilisation Numero '+inttostr(I+1));

            // Ids
            if ( ftemp.TypeFertilisation = k_typefertilisation_minerale ) then
              begin
                fcomment.Add('Type de fertilisation : Fertilisation minérale');
              end
            else if ( ftemp.TypeFertilisation = k_typefertilisation_organique ) then
              begin
                fcomment.Add('Type de fertilisation : Fertilisation organique');
                fcomment.Add('Fertilisation :'+Dictionnaires.IdToLibelle (iddic[diDicAmendementORG], ftemp.NatureFertilisation, AliasDatabaseName));
              end
            else if ( ftemp.TypeFertilisation = k_typefertilisation_ecume ) then
              begin
                fcomment.Add('Type de fertilisation : Autres fertilisations');
                fcomment.Add('Fertilisation :'+Dictionnaires.IdToLibelle (iddic[diDicAmendementMg], ftemp.NatureFertilisation, AliasDatabaseName));
              end;

            //

            // Description de l'apport :
            fcomment.Add('DateApport :'+DateToStr(ftemp.DateApport));
            fcomment.Add('Quantitée Apportée :'+floatToStr(ftemp.QuantiteApportee) );
            fcomment.Add('UniteApport :'+inttostr(ftemp.UniteApport));

            // composition de type analyse ... (balayage)
            fcomment.Add('Composition du fertilisant :');
            for j:= 0 to ftemp.Compositions.Count-1 do
              begin
                compo_temp := ftemp.Compositions.Items[J];
                fcomment.Add('Composition élément numéro '+inttostr(J+1)+ ':');
                fcomment.Add('Type élément :'+inttostr(compo_temp.TypeElement));
                fcomment.Add('Valeur du résultat :'+floattostr(compo_temp.ValeurResultat));
                fcomment.Add('Unité du résultat :'+inttostr(compo_temp.UniteResultat));
              end;

            // Variable calculées :
            fcomment.Add('Annee :'+IntToStr(ftemp.AnneeCampagne));
          end;
        finally
          ftemp.free;
        end;
    end
  else
    fcomment.Add('<b>pas de fertilisation saisie ...</b>');

  {
  // test type sol :
  fcomment.Add('1. test type sol : ' + tgettypesol(4, 5, 5)+ ' !');
  fcomment.Add('2. test type sol : ' + tgettypesol(4, 5, 25)+ ' !');
  fcomment.Add('3. test type sol : ' + tgettypesol(4, 5, 55)+ ' !');
  fcomment.Add('4 test type sol : ' + tgettypesol(4, 20, 5)+ ' !');
  fcomment.Add('5 test type sol : ' + tgettypesol(4, 20, 25)+ ' !');
  fcomment.Add('6 test type sol : ' + tgettypesol(4, 20, 55)+ ' !');
  fcomment.Add('7 test type sol : ' + tgettypesol(4, 30, 5)+ ' !');
  fcomment.Add('8 test type sol : ' + tgettypesol(4, 30, 30)+ ' !');
  fcomment.Add('9 test type sol : ' + tgettypesol(4, 30, 55)+ ' !');
  fcomment.Add('1 test type sol : ' + tgettypesol(10, 5, 5)+ ' !');
  fcomment.Add('2 test type sol : ' + tgettypesol(10, 20, 55)+ ' !');
  fcomment.Add('3 test type sol : ' + tgettypesol(10, 30, 105)+ ' !');
  fcomment.Add('4 test type sol : ' + tgettypesol(25, 5, 5)+ ' !');
  fcomment.Add('5 test type sol : ' + tgettypesol(25, 20, 5)+ ' !');
  fcomment.Add('6 test type sol : ' + tgettypesol(25, 30, 5)+ ' !');
  fcomment.Add('7 test type sol : ' + tgettypesol(55, 30, 5)+ ' !');
  fcomment.Add('test type sol : ' + tgettypesol(50, 14, 81)+ ' !');
  }

  //  Description : Date conseil ...
  fcomment.Add('Date à la quelle est établie le conseil :'+DateToStr(FDateConseil));
  fcomment.Add('>> Fin de la description des paramètres' );

end;

end.
