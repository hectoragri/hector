{ 24/03/2016 23:20:02 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/03/2016 23:36:08 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/07/2011 20:07:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 28/06/2010 22:53:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/06/2010 23:44:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.168)  }
{ 23/06/2010 22:17:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.2.155)  }
{ 23/06/2010 21:35:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.2.155)  }
{ 22/06/2010 22:09:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.1.136)  }
{ 26/04/2010 22:43:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/02/2006 17:17:10 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 03/02/2006 15:09:20 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 30/05/2005 14:40:16 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 23/05/2005 17:52:22 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2003 17:32:05 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 10/06/2003 11:00:16 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 09/05/2003 11:15:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 09/05/2003 10:23:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 09/05/2003 10:21:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit constantesEF;

interface
  Function ResourceStringToIDconst(str:string):integer;
  Function IDconstToResourceString(IdConst:integer):string;

  // Constantes Previbet
  function k1_Croissance (aVersion : integer) : string;
  function k3_Croissance (aVersion : integer): string;
  function k_StressHydrique_plancher (aVersion : integer) : double;
  function k_Stresshydrique_seuil (aVersion : integer) : double;
  function k_StressThermique_Plancher (aVersion : integer) : double;
  function k_Stressthermique_Seuil (aVersion : integer) : double;
  function k_Stressthermique_Coef (aVersion : integer) : double;
  function k_RapportRURFU (aVersion : integer) : double;
  function k_seuilTemperature (aVersion : integer) : double;
  function k0_a_integralelaitoms (aVersion : integer) : double;
  function k0_b_integralelaitoms (aVersion : integer) : double;
  function k_croissance_racinaire (aVersion : integer) : double;


resourcestring

///////// DETAIL /////////
// Chaines du menu
  stParametres = 'Mes parcelles';
  stParametreModele = 'Paramètres du modèle';
   stParametreFileName = 'Fichier de sauvegarde';
   stParametreDate = 'Date du bilan';
   stParametreSol = 'Sol';
   stParametrePlante = 'Plante';
  stSourcesDonnees = 'Source des données';
   stSourceStationMeteo = 'Station météorologique personnelle' ;
   stSourcePrecipitation = 'Source des données de pécipitation';
   stSourceEvapotranspiration = 'Sources des données d''évapotranspiration';
  stModulesSaisie = 'Mes relevés météo';
   stModulesSaisieToursdeau = 'Relevé de mes tours d''eau';
   stModulesSaisiePrecipitation = 'Relevé de précipitations';
   stModulesSaisieEvapotranspiration = 'Relevé de l''évapotranspiration';
  stEditionGraphique = 'Mes bilans hydriques';
  stEditionPrevisionRendement = 'Mes simulations de croissance';
  //stApropos = 'Version du logiciel';
  stInfoAgriculteur = 'Mes coordonnées';
  stConfiguration = 'Configuration Internet'; 
  stContactItb = 'Contacter l''ITB';
  stRssBrowser = 'Fil d''infos RSS';
  stQuitter = 'Quitter';

// label panel control
  stDateBilan = 'Date bilan';
  stGraphique = 'Graphique';
  stSol = 'Sol';
  stPlante = 'Plante';
  stStationMeteo = 'Station météo personnelle';
  stSaisieTourdeau = 'Tour d''eau';
  stSaisiePrecipitation = 'Précipitation';
  stSaisieETP = 'Evapotranspiration';

// Libelle column grid
  stPrecipitationMM = 'Précipitation (mm)';
  stEvapotranspirationMM = 'Evapotranspiration (mm)';
  stToursDeauMM = 'Tours d''eau (mm)';

// Dialog box text
  stSaveFile = 'Enregistrement du fichier';

// file filter
  stIrrigationFilter = 'Fichiers Irrigation (*.xml)|*.XML';

///////// BROWSE /////////
// Labels Browse
  stInformation = '';

////// OBJECT BILAN ////
// state message
 stObjOk = 'Bilan hydrique complet !';
 stBilanFilename = 'Donnée manquante : Nom du fichier de stockage du bilan ';
 stDateDebutBilan = 'Donnée manquante : Date de début de bilan';
 stDateFinBilan = 'Donnée manquante : Date de fin de bilan';
 stDateDebutBilanAffichage = 'Donnée manquante : Date de début d''affichage du bilan';
 stDateFinBilanAffichage = 'Donnée manquante : Date de fin d''affichage du bilan';
 stTourdeauAutoQuantite = 'Donnée manquante : Quantité d''eau apportée à chaque tours d''eau';
 stRU = 'Donnée manquante : Réserve utile du sol en eau';
 stBetteraveleveeDate = 'Donnée manquante : Date de levée';
 stBetteraveSemiDate = 'Donnée manquante : Date de semis des betteraves';
 stBetteraveCouvertureDate = 'Donnée manquante : Date du stade couverture du sol';
 stTourDeauFilename = 'Donnée manquante : Nom du fichier de stockage des tours d''eau';
 stPrecipitationFilename = 'Donnée manquante : Nom du fichier de stockage des valeurs de précipitation';
 stPrecipitationReleve = 'Donnée manquante : Nom du relevé des données de précipitation';
 stPrecipitationIDStation = 'Donnée manquante : Station météo pour les données de précipitation';
 stETPIDStation = 'Donnée manquante : Station météo pour les données d''évapotranspiration';
 stETPReleve = 'Donnée manquante : Nom du relevé des données d''évapotranspiration';
 //stETPIDStation  = 'Donnée manquante : Station météo pour les données d''évapotranspiration';
 stDateFinBilanSUPDateDebutBilan  = 'Données incohérentes : La date de fin de bilan est antérieure à la date de début de bilan';

// divers
 stApplication = 'Bilan Hydrique';
 
 stSauveFichierBeg = 'Le fichier : ';
 stSauveFichierEnd = ' a été modifié. Voulez-vous enregistrer les modifications?';

 /////// Assistant Irribet ///////



// --------

 stConseilIntro = 'Cet assistant vous aide à créer votre premier bilan hydrique.' + chr(13)+ chr(13)
 + 'Pour utiliser cet assistant, appuyez sur le bouton "Suite".' + chr(13)
 + 'Pour quitter l''assistant, et utiliser directement le programme appuyez sur le bouton "Abandon".' + chr(13);

 stQuestionMail = 'Veuillez saisir vos coordonnées ci-dessous...';

 stConseilMail = 'La saisie d''une adresse de courrier électronique valide est nécessaire pour utiliser la rubrique "Contacter l''ITB",' +chr(13)
 + 'toutes les autres informations sont facultatives.' +chr(13);

 stConseilMailAssistant = 'Les champs nom et E-mail sont obligatoires, les autres champs sont optionnels.' + chr(13)+ chr(13)
+ 'Ces informations sont utiles lorsque vous souhaitez nous envoyer un mail (Rubrique : "Communiquer avec l''ITB").' +chr(13);

 stQuestionParcelle ='Veuillez définir le nom de votre parcelle';

 stConseilParcelle = 'Chaque parcelle regroupe les informations relatives à une situation donnée afin de calculer un bilan hydrique.' +chr(13)
 + 'Votre bilan hydrique à la parcelle sera caratérisé par des paramètres définissant le sol, le climat, la culture et votre gestion de l''irrigation.' + chr(13)
// + 'Pour chaque parcelle vous devez définir les paramètres suivants :' + chr(13)
// + '- Réserve utile en eau du sol,' + chr(13)
// + '- Stade de développement de la culture,' + chr(13)
// + '- Informations climatiques.' + chr(13)
 + 'Vous pouvez suivre en parallèle autant de parcelles que vous le souhaitez.'+chr(13)
// vous pouvez découper une parcelle de grande taille en sous parcelles en sous parcelles...
 + 'Les informations de climat peuvent-être partagées entre parcelles.';

 stConseilTitreParametrage = 'Paramétrage de la parcelle : ';
 stConseilTitreDateAffichage = 'Dates d''affichage du bilan.';
 stConseilTitreRU = 'Définition de la réserve utile en eau du sol.';
 stConseilTitreBetterave = 'Définition des stades de développement de la betterave.';
 stConseilTitreStation = 'Définition des données climatiques.';

 stQuestionRU = 'Veuillez saisir la réserve utile de votre sol en eau (mm).';

 stConseilRU = 'La " Réserve Utile " (RU) correspond au volume d''eau, potentiellement restituable à la culture, que le sol est susceptible de contenir. Elle est exprimée en mm.' +chr(13)
 + 'Elle est établie sur la base des propriétés texturales et structurales du sol, pondérées par sa profondeur.' +chr(13)
 + 'La " Réserve Utile " est le paramètre le plus important du bilan hydrique : mal l''évaluer, c''est réaliser un bilan hydrique faux.' +chr(13)
 + 'Quelques ordres de grandeur :' +chr(13)
 + ' - Pour des sols du Loiret / Ile de France (à l''exception des sols sableux) chaque centimètre de sol apporte entre 1.65 et 1.75 mm de réserve utile,' +chr(13)
 + ' - En Côte d''Or, 1 cm de sol apporte entre 1.6 et 1.9 mm de RU.' +chr(13)
 + '   (Ces chiffres sont à multiplier par la profondeur d''exploration racinaire)' +chr(13)
 + 'Si vous avez des difficultés à estimer la RU, demandez conseil auprès de vos ingénieurs régionaux.' +chr(13);

 stQuestionStadeBetterave = 'Veuillez saisir les dates correspondant aux stades de développement de vos betteraves';

 stConseilStadeBetterave = 'Laisser la valeur "Stade non défini" pour les stade pas encore atteints en supprimant les valeur proposées par défaut.' + chr(13)
 +' Si une date de semis et une date de couverture sont saisies, vous devez saisir une date de levée.' + chr(13)
 + 'Votre parcelle est au stade couverture du sol lorsque 80 % des betteraves couvrent le sol.' +chr(13);

 stQuestionStationReference = 'Veuillez sélectionner, dans les listes déroulantes ci-dessous,  le nom des stations météorologiques dont les données de pluviométrie et d''évapotranspiration seront utilisées.';

 stConseilStationdeReference = 'Les stations météorologiques de référence servent à initier le bilan hydrique, c''est à dire, à connaître le niveau des réserves en eau en début de bilan.'+chr(13)
 + 'En l''absence de relevé, ce sont leur données qui sont utilisées pour calculer le bilan hydrique.'+chr(13)
 + 'Pour l''évapotranspiration, des données régionales sont suffisantes.'+chr(13)
 + 'Pour les précipitations, il faut utiliser des données locales. S''il existe une station de référence proche de votre parcelle, utilisez la. Sinon, il est préférable d''éditer vous même un relevé de précipitation.'+chr(13)
 + '(Rubrique "Mes relevés météo").'+chr(13);

 stConseilSourcedonnee = 'trois sources de données sont possibles :'+chr(13)
 + '- Utilisation des données provenant uniquement de la station de référence,'+chr(13)
 + '- Utilisation des données provenant uniquement d''un relevé,'+chr(13)
 + '- Utilisation des données de la sation de référence, puis des données d''un relevé à partir d''une date que vous définissez.'+chr(13);

 stToursDeau = 'Pour ajouter un tours d''eau appuyez sur la touche "Flèche vers le bas" ou utilisez le bouton "+" situé au dessus de la grille de saisie,' +chr(13)
   + 'Pour supprimer un tours d''eau, utilisez le bouton "-" qui supprime la ligne courante' +chr(13)
   + 'Pour supprimer plusieurs un tours d''eau simultanément : ' +chr(13)
   + '  - Sélection des lignes : Touche "Control" enfoncée, cliquez sur les lignes à sélectionner avec la souris,' +chr(13)
   + '  - Suppression des lignes : Touche "Control" enfoncée, appuyez sur la touche "Suppression",' +chr(13)
   + '  - Confirmation de la suppression : Sélectionnez "Oui" dans la boite de dialogue.';

 stConseilFelicitation = 'Félicitation, l''assistant a toutes les informations nécessaires pour créer votre premier bilan hydrique !' +chr(13)+chr(13)
 + 'Pour utiliser Irribet, sans prendre en compte le travail de l''assistant, appuyez sur le bouton "Abandon".'+chr(13)
 + 'Pour créer le bilan hydrique, appuyez sur le bouton "Valider". Pour visualiser le résultat de votre travail, rendez-vous dans la rubrique "Edition du graphique",'+chr(13)
 + ' puis appuyez sur le bouton "Affichez le bilan".'+chr(13)
 + 'Vous pourrez consulter ce bilan tout au long de la campagne, en saisissant vos tours d''eau.';

stNomParcelleImpossible = 'Une parcelle portant le même nom existe déjà, veuillez saisir un autre nom ...';

 // fin assistant irribet

 stAjoutParcelle = 'Ajouter une parcelle';
 stAjoutRelevePluvio = 'Ajouter un relevé de pluviométrie';
 stAjoutReleveEvapo = 'Ajouter un relevé d''évapotranspiration';

const
 clVertDEau = $00CCFFCC;    ///RGB
 clJaunePaille = $00CCFFFF;
 clBrunClair = $0099CCCC;
 clVertFonce = $00336600;   //rvb  336600
 clGrisSouris = $00C8D0D4;

const
// Irribet
//ID items du menu
  ctInfoAgriculteur = 100;
  // Irrigation
  ctParametres = 1100;
   ctParametreFileName = 1110;
   ctParametreDate = 1120;
   ctParametreSol = 1130;
   ctParametrePlante = 1140;
  ctSourcesDonnees = 1200;
   ctSourceStationMeteo =  1201;
   ctSourcePrecipitation = 1202;
   ctSourceEvapotranspiration = 1203;
  ctModulesSaisie = 1300;
   ctModulesSaisieToursdeau = 1301;
   ctModulesSaisiePrecipitation = 1302;
   ctModulesSaisieEvapotranspiration = 1303;
  ctEditionGraphique = 1400;
  ctEditionCroissance = 1450;
  ctConfiguration = 1500;
  ctParametreModele = 1600;
  ctRssBrowser = 1700;
// Contact
  ctContactItb = 9000;
  ctQuitter = 999;

// NodeType
  ctParcelle = 2100;
  ctReleveEvapo = 2200;
  ctRelevePluvio = 2300;

// Action type
  stActionAjout = 100;
  stActionSuppression = 200;
  stActionCorrection = 300;

const
// Detail Active
 dtDetBilan = 100;
 dtFileManager = 200;

// ID Panels of DetBilan
 pnFilename = 0;
// pnDateBilan = 1;
// pnSol = 2;
// pnPlante = 3;
// pnStation = 1;
// pnTourdeau = 2;

 pnPrecipitation = 1;
 pnEtp = 2;
 pnGraphique = 5;

 pnContactItb = 6;
 pnConfiguration = 7;
 pnParametreModele = 8;
 pnRssBrowser = 9;
 pnGraphiqueCroissance = 10;
 pnNoChange = 999;

 // ID Page Active
 paInfoAgriculteur = 1000;
 paIrrigation = 2000;
 paGraphiqueBilan = 3000;
 paGraphiqueCroissance = 4000;
 paConfiguration = 8000;
 paParametreModele = 8500;
 paContactITB = 9000;
 paRssBrowser = 1700;
 paNoChange = 9999;

const
// Images listes
// Main
  ilMan = 2;
  ilBeet = 4;
  ilRain = 9;
  ilCalendar = 30;
  ilFileMgrClosed = 27;
  ilFileMgrOpen = 28;
  ilPen = 31;
  ilSun = 32;
  ilDrop = 29;
  ilgraph = 33;
  ilExit = 8;
  ilIndex = 6;
  ilQmark = 34;
  ilFile = 35;
  ilInfo = 37;
  ilMail = 38;
  ilEngrenage = 39;
  ilTriangle = 40;
  ilPlus = 41;
//Det

//Browse

const
 // id stade betteraves
 idltStadeSemis = 0;
 idltStadeLevee = 1500147;
 idltStadeCouverture = 1503648;
 idltStadeSenescence = 1512955;
 idltStaderecolte = 1512956;

const
// SOAP tags
 sBetteraveCouvertureDate = 'plantedatecouverture';
 sBetteraveCouvertureSeuil = 'planteseuilcouverture';
 sBetteraveCouvertureStadeAuto = 'plantestadecouvertureautomatique';
 sBetteraveSemisDate = 'plantedatesemis';
 sBetteraveLeveeDate = 'plantedatelevee';
 sBetteraveLeveeseuil = 'planteseuillevee';
 sBetteraveLeveeStadeAuto = 'plantestadeleveeautomatique';
 sBetteraveSenescenceDate = 'plantedatesenescence';
 sBetteraveRecolteDate = 'plantedaterecolte';
 sBilanHydrique = 'bilanhydrique';
 sBilanCroissance = 'previbet1';
 sBilanFilename = 'bilanfilename';
 sCouvertureDuSol = 'couverturedusol';
 sDateDebutBilan = 'datedebutbilan';
 sEauDebutBilan = 'eaudebutbilan';
 sDateFinBilan = 'datefinbilan';
 sDateDebutSimulation = 'datedebutsimulation';
 sDateFinSimulation = 'datefinsimulation';
 sJourDebutSimulation = 'jourdebutsimulation';
 sDateDebutIrrigation = 'datedebutirrigation';
 sDateFinIrrigation = 'datefinirrigation';
 sDateDebutAffichage = 'datedebutaffichage';
 sDateFinAffichage = 'datefinaffichage';
 sDateCourante = 'datecourante';
 sDestinationFormat = 'destinationformat';
   sDestFormClientLeger = 'clientleger';  // Irribet v 110a et antérieur
   sDestFormClientSoap = 'clientsoap';
   sDestFormClientLegerWeb = 'web';  // Graphiques web
   sDestFormClientLegerIrribetV110a = 'irribet110a';
 sEvapoAuto = 'evapoauto';
 sEvapoFilename = 'evapofilename';
 sEvapoReleve = 'evaporeleve';
 sEvapoIDStation = 'evapoidstation';
 sEvapoReleveEtStation = 'evaporeleveetstation';
 sEvapoDateDebutReleve = 'evapodatedebutreleve';
 sEvapoSeuilMaxi = 'evaposeuilmaxi';
 sEvapoSeuilMini = 'evaposeuilmini';
 sFalse = 'false';
 sParcelleName = 'parcellename';
 sCodeInsee = 'codeinsee';
 sCommune = 'commune';
 sSucrerie = 'sucrerie';
 sLatitude = 'latitude';
 sLongitude = 'longitude';
 sZoom = 'zoom';
 sPluvioAuto = 'precipitationauto';
 sPluvioFilename = 'precipitationfilename';
 sPluvioReleve = 'precipitationreleve';
 sPluvioIDStation = 'pluvioidstation';
 sPluvioReleveEtStation = 'precipitationreleveetstation';
 sPluvioDateDebutReleve = 'precipitationdatedebutreleve';
 sPluvioRelevePonctuelEtStation = 'precipitationreleveponctueletstation';
 sPluvioSeuilMaxi = 'pluvioseuilmaxi';
 sPluvioSeuilMini = 'pluvioseuilmini';
 sRU = 'ru';
 sRapportRURS = 'rapportrurs';
 sRapportRURFU = 'rapportrurfu';
 sRUSurface = 'rusurface';
 sTextureSol = 'texturesol';
 sSystemeDexploitation = 'systemedexploitation';
 sTourDeauAuto = 'tourdeauauto';
 sIrrigationAuto = 'irrigationauto';
 sTourdeauAutoQuantite = 'tourdeauautoquantite';
 sTourDeauFilename = 'tourdeaufilename';
 sTrue = 'true';
 sGraph = 'graph';
 sSol = 'sol';
 sPlante = 'plante';
 sClimat = 'climat';
 sPluvio = 'pluvio';
 sEvapo = 'evapo';
 sTourdeau = 'tourdeau';
 sConduiteAgriculteur = 'conduiteagriculteur';
 sParamBilanHydrique = 'parambilanhydrique';
 sIrrigation = 'irrigation';
 sInternal = 'internal';
 sTourdeauDatas = 'tourdeaudatas';
 sTourdeauData = 'tourdeaudata';
 sPlancherStressHydrique = 'plancherstresshydrique';
 sSeuilStressHydrique = 'seuilstresshydrique';
 sPlancherStressThermique = 'plancherstressthermique';
 sSeuilStressThermique = 'seuilstressthermique';
 sCoefStressThermique = 'coefstressthermique';
 sParametresModeles = 'parametresmodeles';
 skcmodele ='kcmodele';
 sIDBetteraveVariete = 'varietebetterave';
 sVersionPrevibet ='versionprevibet';
 sVersionIrribet ='versionirribet';

 sAnneeEncours = 'anneeencours';
 sGraphWidth = 'graphwidth';
 sgraphHeight = 'graphheight';
 sGraphePrevision = 'grapheprevision';
 sCommentairePrevision = 'commentaireprevision';

 sTypeResultat ='typeresultat';
 sSimulation ='simulation';
 sPrevision ='prevision';
 sRecolte ='recolte';
// sRendTerre ='rendterre';
 sUseModelCroissance = 'usemodelcroissance';
 sModeleCroissance = 'modelecroissance';
 sCroissanceK1 = 'croissancek1';
 sCroissanceK3 = 'croissancek3';
 sMatiereSecheCouverture = 'matieresechecouverture';
 sMSRI = 'msri';
 sMSRIData = 'msridata';
 sMSRIDate = 'msridate';
 sMSRIUnite = 'msriunite';
 sIntegraleLaiData = 'integralelaidata';
 sCalculStresshydrique = 'stresshydrique';
 sLaiToMsK0 = 'laitomsk0';
 sValeurLai1 ='valeurlai1';
 sDateLai1 ='datelai1';
 sValeurLai2 ='valeurlai2';
 sDateLai2 ='datelai2';
 sValeurLai3 ='valeurlai3';
 sDateLai3 ='datelai3';
 sValeurLai4 ='valeurlai4';
 sDateLai4 ='datelai4';

 SItems = 'items';
 SItem  = 'item';
 StempItem = 'tempitem';
 stempTag = 'temptag';
 Stitle = 'title';
 SID = 'id';
 sMCtnIRR = 'MCtnIRR';
 sMCtnPluvio = 'MCtnPluvio';
 sMCtnEvapo = 'MCtnEvapo';
 sSelected = 'selected';
 sPlageDateDebut = 'PlageDateDebut';
 sPlageDateFin = 'PlageDateFin';
 sPlageDate = 'PlageDate';
 sPlageDateInterdictionIrrigation = 'PlageDateInterdictionIrrigation';

// Soap attributs
 sValue = 'value';
 sDefaultFileContent = '<items></items>';
 sXmlContent = 'XmlContent';

// Soap Value
 sDFDefault = 'dfdefault';
 sDFSiteInternetITB = 'siteinternetitb';
 sDFClientLeger = 'clientleger';

// HTML tags for Browse
 sErrorMessageBeg = '<HTML><HEAD></HEAD><BODY bgcolor="yellow">';
 sInfoMessageBeg = '<HTML><HEAD></HEAD><BODY bgcolor="green">';
 sErrorMessageEnd = '</BODY></HTML>';

type
  tTypeResultat = (trSimulation,trPrevision,trRecolte);

function strToTypeResultat (value : string) : tTypeResultat;

implementation

uses
  sysUtils,ctnsystools;


function strToTypeResultat (value : string) : tTypeResultat;
begin
  case StringIndex(ReplaceAccentStr(value),[sSimulation,sPrevision,sRecolte]) of
    0 : Result := trSimulation;
    1 : Result := trPrevision;
    2 : Result := trRecolte;
  else
    Result := trPrevision;
  end;
end;

// Constantes Previbet
function k1_Croissance (aVersion : integer) : string;
//2009  k1_croissance = '0.0127'; //'0.0115870923364332';
//2010  k1_Croissance = '0.011955134'; //'0.0127'; //'0.0115870923364332';
begin
  case aversion of
   1 :result := '0.0127';
   2 : result := '0.011955134';
   3 : result := '0.0176';
   else
   result := '0.011955134';
  end;
end;
function k3_Croissance (aVersion : integer): string;
//2009  k3_Croissance = '1.69'; //'1.48023163409383';
//2010  k3_Croissance = '1.681006894';//'1.69'; //'1.48023163409383';
begin
  case aversion of
   1 :result := '1.69';
   2 : result := '1.681006894';
   3 : result := '1';
   else
   result := '1.681006894';
  end;
end;
function k_StressHydrique_Plancher (aVersion : integer) : double;
//2009  k_PlancherStressHydrique = 0.523; // 0.521570658663543;   //k2
//2010  k_PlancherStressHydrique = 0.622522456; //0.523; // 0.521570658663543;   //k2
begin
  case aversion of
   1 :result := 0.523;
   2 : result := 0.622522456;
   3 : result := 0.59;
   else
   result := 0.622522456;
  end;
end;
function k_Stresshydrique_seuil (aVersion : integer) : double;
//2009  k_SeuilStresshydrique =0.33;
//2010  k_SeuilStresshydrique =0.33;
begin
  case aversion of
   1 :result := 0.333;
   2 : result := 0.333;
   3 : result := 0.333;
   else
    result := 0.333;
  end;
end;

function k_StressThermique_Plancher (aVersion : integer) : double;
begin
  case aversion of
   1 :result := 50;
   2 : result := 50;
   3 : result := 50;
   else
   result := 50;
  end;
end;
function k_Stressthermique_Seuil (aVersion : integer) : double;
begin
  case aversion of
   1 :result := 27.5;
   2 : result := 27.5;
   3 : result := 27.5;
   else
   result := 27.5;
  end;
end;
function k_Stressthermique_Coef (aVersion : integer) : double;
begin
  case aversion of
   1 :result := 1;
   2 : result := 1;
   3 : result := 1;
   else
   result := 1;
  end;
end;

function k_RapportRURFU (aVersion : integer) : double;
//2009  k_RapportRURS = 0.666666666667;
//2010  k_RapportRURS = 0.666666666667;
begin
  case aversion of
   1 :result := 0.666666666667;
   2 : result := 0.666666666667;
   else
    result := 0.666666666667;
  end;
end;
function k_seuilTemperature (aVersion : integer) : double;
//2009  k_seuilTemperature = 30;
//2010  k_seuilTemperature = 30;
begin
  case aversion of
   1 :result := 30;
   2 : result := 30;
   else
    result := 30;
  end;
end;
function k0_a_integralelaitoms (aVersion : integer) : double;
//2010  k0_a_integralelaitoms = 0.000082;
begin
  case aversion of
   1 :result := 0.000082;
   2 : result := 0.000082;
 else
   result := 0.000082;
end;
end;
function k0_b_integralelaitoms (aVersion : integer) : double;
//2010  k0_b_integralelaitoms = -0.2006;
begin
  case aversion of
   1 :result := -0.2006;
   2 : result := -0.2006;
   else
    result := -0.2006;
  end;
end;

function k_croissance_racinaire (aVersion : integer) : double;
begin
  Result := 1;  //cm
end;

  Function ResourceStringToIDconst(str:string):integer;
  Begin
   result := 0;
   // Info Agri
   If (str=stInfoAgriculteur) then
      Result := ctInfoAgriculteur
   // Irrigation
   else If (str=stParametres) then
      Result :=  ctParametres
   else if (str=stParametreFileName) then
      Result := ctParametreFileName
   else if (str=stParametreDate) then
      Result := ctParametreDate
   else if (str=stParametreSol) then
      Result := ctParametreSol
   else if (str=stParametrePlante) then
      Result := ctParametrePlante
   else if (str=stSourcesDonnees) then
      Result := ctSourcesDonnees
   else if (str=stSourceStationMeteo) then
      Result := ctSourceStationMeteo
   else if (str=stSourcePrecipitation) then
      Result := ctSourcePrecipitation
   else if (str=stSourceEvapotranspiration) then
      Result := ctSourceEvapotranspiration
   else if (str=stModulesSaisie) then
      Result := ctModulesSaisie
   else if (str=stModulesSaisieToursdeau) then
      Result := ctModulesSaisieToursdeau
   else if (str=stModulesSaisiePrecipitation) then
      Result := ctModulesSaisiePrecipitation
   else if (str=stModulesSaisieEvapotranspiration) then
      Result := ctModulesSaisieEvapotranspiration
   else if (str=stEditionGraphique) then
      Result := ctEditionGraphique
   else if (str=stEditionPrevisionRendement) then
      Result := ctEditionCroissance
   // Configuration
   else if (str=stconfiguration) then
      Result := ctConfiguration
   // Parametre Modele
   else if (str=stParametreModele) then
      Result := ctParametreModele
   // Contact ITB
   else if (str=stContactItb) then
      Result := ctContactItb
   // click sur le browse RSS
   else if (str = stRssBrowser) then
      Result := ctRssBrowser
   // Quit
   else if (str=stQuitter) then
      Result := ctQuitter
  End;

  Function IDconstToResourceString(IdConst:integer):string;
  begin
   Case IdConst of
     // Page Info agri
     ctInfoAgriculteur :
       Result := stInfoAgriculteur;
     // Page irrigation
     ctParametres :
       Result := stParametres ;
     ctParametreFileName :
       Result := stParametreFileName;
     ctParametreDate :
       Result := stParametreDate;
     ctParametreSol :
       Result := stParametreSol;
     ctParametrePlante :
       Result := stParametrePlante;
     ctSourcesDonnees :
       Result := stSourcesDonnees;
     ctSourceStationMeteo :
       Result := stSourceStationMeteo;
     ctSourcePrecipitation :
       Result := stSourcePrecipitation;
     ctSourceEvapotranspiration :
       Result := stSourceEvapotranspiration ;
     ctModulesSaisie :
       Result := stModulesSaisie;
     ctModulesSaisieToursdeau :
       Result := stModulesSaisieToursdeau;
     ctModulesSaisiePrecipitation :
       Result := stModulesSaisiePrecipitation ;
     ctModulesSaisieEvapotranspiration :
       Result := stModulesSaisieEvapotranspiration;
     ctEditionGraphique :
       Result := stEditionGraphique;
     ctEditionCroissance :
       Result := stEditionPrevisionRendement;
     // Page Contact ITB
     ctContactItb :
       Result := stContactItb;
     ctRssBrowser :
       Result := stRssBrowser;
     // Quit
     ctQuitter :
       Result := stQuitter;
   end;
  End;
end.  


