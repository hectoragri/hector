{ Définition de liens symboliques pour représenter les données de la base }
unit UObjFertibetConstantes;

interface

const
  k_typefertilisation_minerale = 100;
  k_typefertilisation_organique = 200;
  k_typefertilisation_ecume = 300;
  k_typeelement_N = 4800815;
  k_typeelement_P = 4800816;
  k_typeelement_K = 4800817;

  k_unite_rendement_qtx_ha = 2724504;
  k_unite_rendement_t_ha   = 2700265;
  k_unite_rendement_kg_ha   = 2700268;

  // cultures
  K_CHOUX=1305266;
  K_AVOINE=1301323;
  K_BETTERAVE_SUCRIERE=1300029;
  K_BETTERAVE_FOURRAGERE=1300103;
  K_BETTERAVE_ROUGE=1300104;
  K_BLE_HIVER=1300021;
  K_BLE_PRINTEMPS=1300025;
  K_BLE_DUR=1300107;
  K_CAROTTE=1301024;
  K_CEREALE=1301322;
  K_CHANVRE=1301221;
  K_COLZA_HIVER=1300001;
  K_COLZA_PRINTEMPS=1300004;
  K_ENDIVES=1301324;
  K_ESCOURGEON=1300022;
  K_FETUQUE=1300035;
  K_FEVEROLE=1300034;
  K_HARICOTS=1300121;
  K_JACHERE=1300039;
  K_JACHERE_CRUCIFERES=1301179;
  K_JACHERE_GRAMINEES=1301180;
  K_JACHERE_LEGUMINEUSES=1301181;
  K_JACHERE_SPONTANEE=1301182;
  K_LIN_FIBRE=1300005;
  K_LUZERNE=1300033;
  K_MAIS_GRAIN=1300028;
  K_MAIS_ENSILAGE=1300111;
  K_MOUTARDE=1300007;
  K_OIGNON=1300120;
  K_ORGE_HIVER=1300023;
  K_ORGE_PRINTEMPS=1300024;
  K_POIS_CONSERVE=1300122;
  K_POIS_PROTEAGINEUX=1300032;
  K_PRAIRIE_NATURELLE=1300038;
  K_RAY_GRASS=1300037;
  K_RICIN=1300006;
  K_SEIGLE=1300026;
  K_SOJA=1300003;
  K_SORGHO=1300031;
  K_TOURNESOL=1300002;
  K_TREFLE=1300036;
  K_TRITICALE=1300027;
  K_VESCE=1301325;
  K_VIGNE=1300040;
  K_PdT_FECULE=1303403;
  K_PdT_CONSOMMATION=1303404;
  K_FRAISIER=1303405;
  K_POMMIERS=1303406;
  K_TOUTES_CULTURES=1304189;
  K_BANANIER=1312330;
  K_DACTYLE=1323159;
  K_PAVOT_OEILLETTE=1324166;
  K_LIN_OLEAGINEUX=1324513;
  K_TABAC=1324514;
  K_EPINARD=1324515;
  K_AIL=1324518;

  // Type de conseils P2O5 / K2O :
  k_typeconseil_P2O5 = 100;
  k_typeconseil_K2O  = 200;

  k_TypeMethode_P2O5     = 2800334;   // Dic 28
  k_TypeMethode_K2O      = 2800286;   // Dic 28
  k_MethodeAnalyse_Olsen = 2800285;	// P2O5 OLSEN
  k_MethodeAnalyse_JoretHebert = 2800284;	// P2O5 JORET-HEBERT
  k_MethodeAnalyse_Dyer  = 2800283;	// P2O5 DYER
  k_MethodeAnalyse_K2O   = 2800286;	// K2O ECHANGEABLE


  K_NbjoursAnalyseSol = 1825; // 365 *5 = 5 ans exprimés en jours
  K_AliasDatabaseName = 'hector';
  K_valeur_vide = -999;

  K_seuilB1_P2O5 = -15;
  K_seuilB2_P2O5 = 0;
  K_seuilB3_P2O5 = 40;
  K_seuilB4_P2O5 = 100;

  K_seuilB1_K2O = -15;
  K_seuilB2_K2O = 0;
  K_seuilB3_K2O = 60;
  K_seuilB4_K2O = 100;

  K_PF1 = 110114601;
  K_PF2 = 110114602;
  K_PF3 = 110114603;
  K_PF4 = 110114604;
  K_PF5 = 110114605;

  // v3
  K_PF6 = 1100925568;
  K_PF7 = 1100925569;
  //

  K_ExigenceCulture_eleve = 110074574;
  K_ExigenceCulture_moyen = 110074573;
  K_ExigenceCulture_faible = 110074572;

  K_Class_TIA	= 110094582;
  K_Class_TIB	= 110094583;
  K_Class_TIC	= 110094584;
  K_Class_TIR	= 110094612;
  K_Class_TRA	= 110094585;
  K_Class_TRB	= 110094586;
  K_Class_TRC	= 110094587;

  K_DevRes_Incorpore = 110104590;
  K_DevRes_Exporte   = 110104591;

  K_Passefert_fav = 110084577;
  K_Passefert_moy = 110084578;
  K_Passefert_def = 110084579;

	K_VERSION2 = 1102125570;
	K_VERSION3 = 1102125571;

// Début Fertibet tags

// Tags entrée
 sCultures = 'cultures';
 sCulture = 'culture';

 sNature = 'nature';
 sRendementValeur = 'rendementvaleur';
 sUniteRendement = 'rendementunite';
 sEnfouissementResidus = 'enfouissementresidus';
 sDateRecolte = 'daterecolte';
 sDateImplantation = 'dateimplantation';

 sAnalyses = 'analyses';
 sAnalyse = 'analyse';
 sTypeMethode = 'typemethode';
 sMethodeAnalyse = 'methodeanalyse';
 sDateAnalyse = 'dateanalyse';
 sNatureElement = 'natureelement';
 sAnalyseValeur = 'analysevaleur';
 sAnalyseUnite = 'analyseunite';

 sFertilisations = 'fertilisations';
 sFertilisation = 'fertilisation';
 sTypeFertilisation = 'typefertilisation';
 sNatureFertilisation = 'naturefertilisation';
 sDateApport = 'dateapport';
 sQuantiteApport = 'quantiteapport';
 sUniteApport = 'uniteapport';

 sComposition = 'composition';
 sCompositions = 'compositions';

 sDateConseil ='dateconseil';
 sCodePostal = 'codepostal';
 sNomParcelle = 'nomparcelle';
 sTypeSol = 'typesol';

 sCaCo3 = 'solcaco3';
 sArgile = 'solargile';
 sSable = 'solsable';

// Tags sortie
 sParamFertibet = 'paramfertibet';
 sDoseApportMineralPreconiseK2O = 'DoseApportMineralPreconiseK2O';
 sDoseApportMineralPreconiseP2O5 = 'DoseApportMineralPreconiseP2O5';
 sDoseApportP2O5 = 'DoseApportP2O5';
 sDoseApportK2O = 'DoseApportK2O';
 sFertilisationOrganiqueP2O5_AnneeN = 'FertilisationOrganiqueP2O5_AnneeN';
 sCoefP2O5 = 'CoefP2O5';
 sCoefK2O = 'CoefK2O';
 sPasseFertilisationP2O5 = 'PasseFertilisationP2O5';
 sPasseFertilisationK2O = 'PasseFertilisationK2O';
 sExigenceP2O5 = 'ExigenceP2O5';
 sExigenceK2O = 'ExigenceK2O';
 sSSP2O5 = 'SSP2O5';
 sSSK2O = 'SSK2O';
 sPFP2O5 = 'PFP2O5';
 sPFK2O = 'PFK2O';
 sTrenforceP2O5 = 'TrenforceP2O5';
 sTimpasseP2O5 = 'TimpasseP2O5';
 sTeneurActuelleP2O5 = 'TeneurActuelleP2O5';
 sBilanP2O5_Annees1et2 = 'BilanP2O5_Annees1et2';
 sBilanP2O5_Annee1 = 'BilanP2O5_Annee1';
 sBilanP2O5_Annee2 = 'BilanP2O5_Annee2';
 sFertilisationP2O5_Annee1 = 'FertilisationP2O5_Annee1';
 sExportationP2O5_Annee1 = 'ExportationP2O5_Annee1';
 sFertilisationP2O5_Annee2 = 'FertilisationP2O5_Annee2';
 sExportationP2O5_Annee2 = 'ExportationP2O5_Annee2';
 sFertilisationK2O_Annee1 = 'FertilisationK2O_Annee1';
 sExportationK2O_Annee1 = 'ExportationK2O_Annee1';
 sFertilisationK2O_Annee2 = 'FertilisationK2O_Annee2';
 sExportationK2O_Annee2 = 'ExportationK2O_Annee2';

 sFertilisationP2O5_Minerale_Annee1 = 'FertilisationP2O5_Minerale_Annee1';
 sFertilisationP2O5_Organique_Annee1 = 'FertilisationP2O5_Organique_Annee1';
 sFertilisationP2O5_Ecumes_Annee1 = 'FertilisationP2O5_Ecumes_Annee1';
 sFertilisationP2O5_Minerale_Annee2 = 'FertilisationP2O5_Minerale_Annee2';
 sFertilisationP2O5_Organique_Annee2 = 'FertilisationP2O5_Organique_Annee2';
 sFertilisationP2O5_Ecumes_Annee2 = 'FertilisationP2O5_Ecumes_Annee2';
 sCampagneConseil = 'CampagneConseil';
 sResultatchargementparametres = 'load';
 sResultattestparametres = 'resultattestparametres';
 sResultatdescriptionparametres = 'resultatdescriptionparametres';
 sResultatconseils = 'resultatconseils';
 sResultatcalculs = 'resultatcalculs';
 sDetailscalculs = 'detailscalculs';

 sVersionFertibet ='versionfertibet';
 sParcelleName = 'parcellename';
 // Fin fertibet tags
   
implementation

end.
