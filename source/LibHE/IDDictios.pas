{$INCLUDE Directives.pas}
{   PROJET : PHOTO
    Unité Dictios.pas
    Mise à jour le 10/06/1998
    Copyright (c) 89,18 Hervé Escriou  Ver 6.0}

Unit IDDictios;

interface

uses
   Classes;

type
   dicIdType =(diDicVide,
{$ifndef Phototheque}
           diDicTypeAmendement,
           diDicAmendementCA,
           diDicAmendementORG,
           diDicEngraisChimique,
           diDicElementFertilisant,
           diDicAmendementMg,
           diDicEngraisOligo,
           diDicDelegation,
           diDicDispositif    ,
           diDicHumidite      ,
           diDicHygrometrie   ,
           diDicListeAnnee    ,   //7
{$endif}
           diDicListeMois     ,
{$ifndef Phototheque}
           diDicModeReception ,
           diDicModeRecolte   ,
           diDicNebulosite    ,
           diDicOrdreNumerotation,
{$endif}
           diDicCulture          ,
{$ifndef Phototheque}
           diDicRubrique         ,
{$endif}
           diDicStadeBetterave   ,
{$ifndef Phototheque}
           diDicStationMeteo     ,
           diDicTestStatistique  ,
           diDicTitreCivilite    ,
           diDicTypeDonneesMeteo  ,
           diDicTypeTraitement   ,
           diDicTexture          ,
           diDicTypeSol          ,
           diDicEtatSurface      ,
           diDicEtatProfil       ,
           diDicVent             ,
           diDicUniteMesure      ,   //27
           diDicTypeAnalyseSol   ,     //28
           diDicLocalisationMesure,
{$endif}
           diDicOrganesVegetaux,
{$ifndef Phototheque}
           diDicProprietaireMesure,
           diDicTypeInformation,
           diDicObtenteur         ,
           diDicDistributeur      ,
           diDicSpecificationCTPS     ,
           diDicPloidie           ,
           diDicTypeOperation              ,
           diDicTypeDepense                ,
{$endif}
           diDicAdventices                 ,
           diDicInsectesRavageurs          ,
           diDicMaladiesPathogenes         ,
           diDicAccidentsVegetation        ,
           diDicTypeEnnemi                 ,
					 diDicStadesEnnemi               ,
           diDicNatureIntervention         ,

//           diDicOutilsIrrigation           ,
           diDicTypeTravailSol             ,
           diDicOutilsTravailSol           ,
           diDicMesureAdventice            ,
{$ifndef Phototheque}
           diDicTopologieParcelle          ,
           diDicOrientation                ,  //
           diDicPenteParcelle              ,
           diDicTypeFacteurControle        ,
           diDicLaboratoire             ,
{$endif}
           diDicOutilsFertilisation        ,
           diDicOutilsRecolte              ,
           diDicOutilsSemisBetterave       ,
           diDicOutilsPhytosanitaire       ,
{$ifndef Phototheque}
           diDicOrigineMateriel              ,
           diDicMarqueTracteur             ,
           diDicTypeTracteurFIAT           ,
           diDicTypeTracteurJOHNDEERE      ,
           diDicTypeTracteurMASSEY         ,
           diDicTypeTracteurRENAULT        ,
           diDicTypeTracteurCASE           ,
           diDicTypeTracteurDEUTZ          ,
           diDicTypeTracteurFORD           ,
           diDicTypeTracteurIH             ,
           diDicTypeTracteur               ,
           diDicTypeInterculture           ,
           diDicTypeDestructionInter       ,
           diDicTypeNiveauFacteur          ,
           diDicProduitPhyto               ,
           diDicProduitHerbicide           ,
           diDicProduitInsecticide         ,
           diDicProduitFongicide           ,
           diDicProduitInsFongicide        ,
           diDicProduitInsHerbicide        ,
           diDicProduitNematicide          ,
           diDicProduitMolluscicide        ,
           diDicProduitAdjuvant            ,
           diDicProduitMouillant           ,
           diDicProduitBiostimulant        ,
           diDicTypeEnrobage               ,
           diDicProcedeEnrobage            ,
           diDicEnrobeur                ,
           diDicProcedeActivation       ,
           diDicCouleur                ,
           diDicOutilsMicrogranulateur,
           diDicUsageExperimentateur,
           diDicTypeEssai,
           diDicIrrigTypeEquipement,  // 297
           diDicIrrigOrganisation,
           diDicIrrigOrigineEau,
           diDicIrrigDeclenchement,
           diDicSocietePhyto,
           diDicConditionnement,
{$endif}
           diDicVarietes,
{$ifndef Phototheque}
           diDicTypeEtiquette,
           diDicFormatEtiquette,
           diDicProduitNettoyant,
{$endif}
           diDicOuiNonParfois,
{$ifndef Phototheque}
           diDicTypeCalculMesure,
           diDicTypeTransfoMath,
           diDicTypeSaisieDonnee,
           diDicInfoExploitation,
           diDicTypeStationMeteo,
           diDicGestionnaireStationMeteo,
           diDicIrrigTypePompe,
           diDicTypeElevage,
           diDicIrrigControleApport,
           diDicTypeCalculFormule,
           diDicCampagnes,   // 321
           diDicTypeReceptionEssai,
           diDicListeVarieteITB,
           diDicUnitePoidsVolume, //324
           diDicTypeFormulationPhyto,
           diDicMatiereActive,
           diDicFamilleMatiereActivePhyto,
           diDicUtilisationProduitPhyto,
{$endif}
           diDicStadesDicot,
           diDicStadesGraminee,
{$ifndef Phototheque}

(*
           diDicPhotoThemePrincipal,
           diDicPhotoSousTheme1,
           diDicPhotoSousTheme2,
           diDicPhotoSousTheme3,
*)
           diDicPublicationType,
           diDicPublicationGroupe,
           diDicPublicationRubrique,
{$endif}
           diDicTypeImage,
{$ifndef Phototheque}
           diDicTypeDocumentWebtheque,
{$endif}

           //ajout dico Adventices
           //regroupement principaux
           diDicADVGroupes,
           diDicADVDIcot,
           diDicADVMono,
           diDicADVPterido,
           //Familles botaniques
           // - dicot
           diDicADVFAmAmarante,
           diDicADVFAmApiace,
           diDicADVFAmAster,
           diDicADVFAmBorag,
           diDicADVFAmBrassi,
           diDicADVFAmCampa,
           diDicADVFAmCaryo,
           diDicADVFAmCheno,
           diDicADVFAmConvol,
           diDicADVFAmEupho,
           diDicADVFAmFaba,
           diDicADVFAmGeran,
           diDicADVFAmLamia,
           diDicADVFAmMalva,
           diDicADVFAmOnagra,
           diDicADVFAmPapav,
           diDicADVFAmPhytol,
           diDicADVFAmPolygal,
           diDicADVFAmPrimul,
           diDicADVFAmRanuncu,
           diDicADVFAmResed,
           diDicADVFAmRosa,
           diDicADVFAmRubia,
           diDicADVFAmScrophu,
           diDicADVFAmSolan,
           diDicADVFAmValeria,
           diDicADVFAmVerben,
           diDicADVFAmViola,
           // - mono
           diDicADVFAmJonca,
           diDicADVFAmPoacee,
           // - ptéridophyte
           diDicADVFAmEquis,

           //Les Genres
           //pour les dicot
           //de la fam ama
           diDicADVGenreAmaranthus,
           //fam apia
           diDicADVGenreAethusa,
           diDicADVGenreAmmi,
           diDicADVGenreAnthris,
           diDicADVGenreBifora,
           diDicADVGenreCAuca,
           diDicADVGenreDAucus,
           diDicADVGenreFoenic,
           diDicADVGenrePastina,
           diDicADVGenreScandix,
           diDicADVGenreToridy,
           diDicADVGenreTorilis,
           //fam aster
           diDicADVGenreAchill,
           diDicADVGenreAmbrosi,
           diDicADVGenreAnthem,
           diDicADVGenreArtemis,
           diDicADVGenreBidens,
           diDicADVGenreCentaure,
           diDicADVGenreChamae,
           diDicADVGenreChrysan,
           diDicADVGenreCirsium,
           diDicADVGenreConiza,
           diDicADVGenreCrepis,
           diDicADVGenreGalac,
           diDicADVGenreGalin,
           diDicADVGenreLactuca,
           diDicADVGenreLapsana,
           diDicADVGenreMatrica,
           diDicADVGenrePicris,
           diDicADVGenreSenecio,
           diDicADVGenreSonchus,
           diDicADVGenreTussilago,
           diDicADVGenreXanthium,
           //fam borag
           diDicADVGenreAnchus,
           diDicADVGenreBugloss,
           diDicADVGenreMyosotis,
           //fam brassica
           diDicADVGenreArabido,
           diDicADVGenreBarbarea,
           diDicADVGenreBrassica,
           diDicADVGenreCAlepina,
           diDicADVGenreCapsella,
           diDicADVGenreCArdamine,
           diDicADVGenreCardaria,
           diDicADVGenreCoronopus,
           diDicADVGenreDiplota,
           diDicADVGenreLepidium,
           diDicADVGenreMyagrum,
           diDicADVGenreRApha,
           diDicADVGenreRapistr,
           diDicADVGenreSinapis,
           diDicADVGenreSysib,
           diDicADVGenreThali,
           // fam campa
           diDicADVGenreLegousia,
           //fam caryo
           diDicADVGenreArenar,
           diDicADVGenreCeras,
           diDicADVGenreScleran,
           diDicADVGenreSilene,
           diDicADVGenreSpergula,
           diDicADVGenreStellaria,
           //fam cheno
           diDicADVGenreAtrip,
           diDicADVGenreCheno,
           //fam convolvu
           diDicADVGenreCalyste,
           diDicADVGenreConvolvu,
           //fam euphor
           diDicADVGenreEuphorbia,
           diDicADVGenreMercurialis,
           //fam fabaceae
           diDicADVGenreLathyrus,
           diDicADVGenreVicia,
           //fam gerania
           diDicADVGenreErodium,
           diDicADVGenreGeranium,
           //fam lamiacee
           diDicADVGenreGaleo,
           diDicADVGenreLamium,
           diDicADVGenreMentha,
           diDicADVGenreStachys,
           //fam malva
           diDicADVGenreAbutilon,
           diDicADVGenremalva,
           //fam onagracee
           diDicADVGenreEpilobium,
           //fam papaveracee
           diDicADVGenreFumaria,
           diDicADVGenrePapaver,
           //fam phytolacca
           diDicADVGenrePhytolacca,
           //fam planta
           diDicADVGenrePlantago,
           //fam polygonacee
           diDicADVGenreFallopia,
           diDicADVGenrePolygonum,
           diDicADVGenreRumex,
           //fam primula
           diDicADVGenreAnagalis,
           //fam ranunculus
           diDicADVGenreAdonis,
           diDicADVGenreRAnunculus,
           //fam Resedaceae
           diDicADVGenreReseda,
           //fam Rosaceae
           diDicADVGenreAphanes,
           diDicADVGenrePotentilla,
           //fam Rubiaceae
           diDicADVGenregalium,
           diDicADVGenreSherardie,
           //fam veronica
           diDicADVGenreChaenorr,
           diDicADVGenreKickxia,
           diDicADVGenreMisopates,
           diDicADVGenreVeronica,
           //fam Solana
           diDicADVGenreDatura,
           diDicADVGenreSolanum,
           //fam valeriana,
           diDicADVGenreValerianella,
           //fam verbena
           diDicADVGenreVerbena,
           //fam viola
           diDicADVGenreViola,
           //mono
           //fam Juncace
           diDicADVGenreJuncus,
           //fam poa
           diDicADVGenreAgro,
           diDicADVGenreAloper,
           diDicADVGenreApera,
           diDicADVGenrerrhena,
           diDicADVGenreAvena,
           diDicADVGenreBriza,
           diDicADVGenreBromus,
           diDicADVGenreCynodon,
           diDicADVGenreDigitaria,
           diDicADVGenreEquinocloa,
           diDicADVGenreElytri,
           diDicADVGenreHolcus,
           diDicADVGenreLolium,
           diDicADVGenrePanicum,
           diDicADVGenrePaspalum,
           diDicADVGenrePhalaris,
           diDicADVGenrepoa,
           diDicADVGenreSetaria,
           diDicADVGenreSorghum,
           diDicADVGenreVulpia,

           //Pterido
           diDicADVGenreEquisetum,
           //fin adventices
           diDicAlignement,
           diDicInternetTemplate,

{$ifndef Phototheque}
           diDicTribu,
{$endif}

           diDicUtilisateurWebtheque,
{$ifndef Phototheque}
           diDicNiveauDesherbage,
{$endif}
           diDicGroupeDossierWebtheque,
           diDicAuteursPhototheque,
{$ifndef Phototheque}
           diDicAuteursWebtheque,
           diDicModerateursWebtheque,

           diDicTypeDesherbageHerbicide,  //900
           diDicTribuGram,
           diDicTribuPre,
           diDicTribuNonSelectif,

           diDicNomVariableHector,
{$endif}
           diDicFieldType, //920
           diDicDictionnaireApplication,  //919
           diDicResamplingFilter,   //921
           diDiclangue,             //939
           diDicITBServicesEvapo,   //942
           diDicITBServicesPluvio,   //941
           diDicPhytoStatutDepot,
           diDicPriorite,
           diDicAuteursPhoto,      // ?? non utilisé ?   Photo
           diDicOutilsTousSemis,
           diDicFaibleMoyenEleve,
           diDicVarieteInterculture,
           diDicTypeAnalyseDispositif,
           diDicTypeAnalyseRegroupement,
           diDicFiltreSQL,
           diDicTypeDonneeHector,
           diDicVarietesCommerciales,
           diDicTypeAcces,
           diDicSucrerie,
           diDicAuxiliaires,
           diDicPf,
           diDicPfItb,
           diDicOpCmp,
           diDicExigenceCt,
           diDicClasseTeneurSol, // FERTIBET: classe du sol

           diDicInternetUserAgent,
           diDicCovariables,
					 diDicTypeBuse,
					 diDicMaterielArracheuseAligneuse,  //type materiel arracheuse aligneuse
           diDicMaterielAutomotrice,
           diDicIntegrale,
           diDicArracheuseChargeuse,
           diDicBenne,
           diDicDébardeuse,

           diDicVigiSelAccidentsVegetation,  // selection adventices
           diDicVigiSelAdventices,
           diDicVigiSelAuxiliaires,  // Auxiliaires
           diDicVigiSelEnnemisEtAux,
           diDicVigiSelParasitesPlante, // Parasites plante
           diDicVigiSelMaladies,
           diDicVigiSelUniteEnnemis,
           diDicVigiSelUniteProduits,

           diDicConditionsRecherche,
           diDicTypeEchelleDegat, //11049 liste de échelles possible de dégat

           diDicLocalisationIntervention,//11050
           diDicGuidageTravail,  //11051

           didicOptionMachine, //11052
           diDicTypeOptionMachine,  //11056 options machine

           diDicTypeEngin, //11053
           diDicMarqueOutil,//11054
					 diDicModeleOutil,//11055

           diDicFertilisationTypeCalcul,//11057,  // didicFertilisationTypeCalcul

           didicTraitementSemences,  //255
           diDicAvancementFormulaire, //11064
           diDicVigiProduitAdjuvant,

           diDicITBServicesStationFrequentiel,

           diDicOptionMachineAchatPrix,           //91934660
           diDicOptionMachineCaracteristiques,    //91934661
           diDicOptionMachineTypeDeGuidage,       //91934662
           diDicOptionMachineTypeDeMachine,       //91934663
           diDicOptionMachineTypeDeTraction,      //91934664
           diDicOptionMachineTypeDOutils,         //91936515

           diDicVarieteAssociations,              //91935991
           diDicVarieteAvoineDePrintemps,         //91935992
           diDicVarieteAvoineRude,                //91935993
           diDicVarieteCameline,                  //91935994
           diDicVarieteFenugrec,                  //91935995
           diDicVarieteFeveroleDePrintemps,       //91935996
           diDicVarieteGesce,                     //91935997
           diDicVarieteLentilleFourragere,        //91935998
           diDicVarieteMoha,                      //91935999
           diDicVarieteMoutardeBlancheJaune,      //91936000
           diDicVarieteMoutardeBrune,             //91935903
           diDicVarieteNyger,                     //91936001
           diDicVarietePhacelie,                  //91936002
           diDicVarietePoisPrintemps,             //91936003
           diDicVarieteRadisChinois,              //91936005
           diDicVarieteRadisFourrager,            //91936004
           diDicVarieteSeigleMulticaule,          //91936006
           diDicVarieteTrefleAlexandrie,          //91936007
           diDicVarieteTrefleIncarnat,            //91936008
           diDicVarieteTreflePerse,               //91936009
           diDicVarieteVesceCommune,              //91936010
           diDicVarieteVesceHiver,                //91936011
           diDicVarieteVesceDePrintemps,          //91936012
           diDicVarieteVescePourpre,              //91936013
           diDicVarieteVesceVelue,                //91936014

           diDicRecolteChantierZoneStockage,      //11058
           diDicConservationTypeBachage,          //11059
           diDicTraitementModeDeclenchements,     //11060
					 diDicListeDepartements,                //572
					 diDicListeRegions,                     //11016
           diDicListePRA,                         //11063

					 //CODE SEB #1581
					 diDicListeUtilisateursHector,           //11061
					 diDicGroupeITB,												 //11062
					 diDicListeVisibiliteBase,                //11065
					 diDicGroupeAdministrateurSAS, 					//11066
					 diDicGroupeITBParis, 									//11067
					 diDicGroupeITBSudParis, 								//11066
  				 //FIN CODE SEB #1581

           diDicOptionMachine936994,
           diDicOptionMachine936995,
           diDicOptionMachine936515,
           diDicOptionMachine934660,
           diDicOptionMachine934661,
           diDicOptionMachine934662,
           diDicOptionMachine934663,
           diDicOptionMachine934664,
           diDicOptionMachine937088,
           diDicOptionMachine937089,
           diDicOptionMachine937090,
           diDicOptionMachine937091,
           diDicOptionMachine937092,
           diDicOptionMachine937093,

           diDicTypeOutilRecoltePerfbett, //91937166

           diDicSiteOptionsReferences, //1171
           diDicSiteSourceReferences, //1172
           diDicSiteUniteOption,  // 1173
					 diDicDictioCategorieElement,//1174

					 diDicReliquatModeRaisonnement,//11072
					 diDicSilosChoixCreation,//11073

					 diDicInformationProtocole,//11075
           diDicTypeQualiteDonnee, // 11076

           diDicSelectionProduitHerbicide, //937762

           diDicSiteTypezone, //1175
           diDicGeographiePays, //1176

           diDicGeographieRegionsSucrieres,  //1177

           diDicGeographieCommune, //1178
           diDicGeographieCanton,  //1179
           diDicSiteRedressement, //1180
           diDicSiteTypeCalcul, //1181

           diDicSubItems, //1182
           diDicUniteMesureRendement, //11077
           diDicTravailSolBinage,//1183
           diDicSourceDonneesMeteo, //1184
					 diDicGroupeITBAisne, 								//11078
					 diDicGroupeTEREOS, 								//11079

					 diDicAnalyseSolPhysique, 	 						//1185
					 diDicAnalyseSolChimique, 	 						//1186
					 diDicAnalyseSolBioAgresseur,						//1187
           diDicTypeDonneesMeteoNASA,             //1188
           diDicTypeDonneeCalculMeteo,            //1189

           diDicRubriqueAnalytique         ,      //1190

					 diDicGroupeCRISTAL, 								// 11080
					 diDicGroupeSLS, 								// 11081
					 diDicGroupeAdministrateurTEREOS, 					//11082
					 diDicGroupeAdministrateurCRISTAL, 					// 11083
					 diDicGroupeAdministrateurSLS, 					// 11084

           diDicTypeDesherbage,                  //11085
           diDicTypeDesherbageChimique,           //11086
           diDicTypeDesherbageMecanique,          //11087
					 diDicFin);

const
  IdDic : array [diDicVide..diDicFin] of longint =(
   0,
{$ifndef Phototheque}
   301,
	 1,
   2,
   26,
   48,
	 50,
	 55,
   3,
   4,
   5,
   6,
   7,
   8,
{$endif}
   9,
{$ifndef Phototheque}
   10,
   11,
	 12,  //Stades des Ennemis
	 13,
{$endif}
   14,
{$ifndef Phototheque}
   15,
{$endif}
   17,
{$ifndef Phototheque}
   18,
   20,
   21,
   24,
   19,
   23,
   288,
   289,
   25,
   27,   // unité mesure
   28,   // type analyse de sol
   29,
{$endif}
   30,
   31,
   32,
   33,
   34,
   35,
   36,
   37,
   38,
   39,
   49,
   280,
   281,
   40,   // type ennemi
   16,
   41,
//   42,
   56,
   43,
   44,
   45,
   286,
   287,
   46,
   47,
   51,
   52,
   53,
   54,
	 290, //diDicOrigineMateriel
	 57,
   58,
   59,
   60,
   61,
   62,
	 63,
   64,
   65,
   66,
   67,
   68,
   69,
   24,
   257,
   256,
   258,
   259,
   265,
   266,
   261,
   262,
   263,
   284,
   292,
   293,
   294,
   295,
   296,
   291,
   282,
   285,
   297,  //            diDicIrrigTypeEquipement,  // 297
   298,
   299,
   300,
   302,
   303,
   306,
   307,
   308,
   309,
   310,
   311,
   312,
   313,
   314,
   315,
   316,
   317,
   318,
   319,
   320,
   321,
   322,
   323,
   324,
   325,
   326,
   327,
   254,
   328,
   329,
(*
   330,
   331,
   332,
   333,
*)
   334,
   335,
   336,
   337,
   338,
   //debut numero dico adventice
   343,
   340,
   466,
   467,

   //debut num dico famille
   401,
   402,
   403,
   404,
   405,
   406,
   407,
   408,
   409,
   410,
   411,
   412,
   413,
   414,
   415,
   416,
   417,
   418,
   419,
   420,
   421,
   422,
   423,
   424,
   425,
   426,
   427,
   428,

   470,
   468,

   567,
   //debut num dico genre
   //ama
   465,
   //apia
   432,
   430,
   472,
   473,
   474,
   431,
   475,
   536,
   433,
   476,
   477,
   //aster
   434,
   478,
   435,
   479,
   437,
   480,
   436,
   481,
   438,
   482,
   483,
   484,
   439,
   485,
   525,
   440,
   540,
   441,
   550,
   555,
   563,
   //bora
   490,
   500,
   533,
   //brassi
   493,
   497,
   444,
   501,
   442,
   504,
   505,
   509,
   513,
   564,
   532,
   445,
   565,
   443,
   549,
   554,
   //campa
   526,
   //caryo
   494,
   506,
   566,
   548,
   552,
   446,
   //chen
   447,
   448,
   //convol
   502,
   508,
   //eu
   449,
   450,
   //fa
   451,
   560,
   //ger
   452,
   453,
   //lam
   455,
   456,
   530,
   454,
   //malv
   457,
   529,
   //
   516,
   //pap
   458,
   459,
   //phyt
   539,
   //pla
   541,
   //polyg
   519,
   460,
   461,
   //ana
   462,
   //ran
   486,
   544,
   //resed
   545,
   //rosa
   492,
   543,
   //rubia
   463,
   547,
   //vero424
   507,
   524,
   531,
   559,
   //sola
   511,
   464,
   //vale
   557,
   //verb
   558,
   //viola
   561,

   //mono
   //junca
   523,
   //poa
   487,
   488,
   491,
   495,
   496,
   498,
   499,
   510,
   512,
   514,
   515,
   522,
   527,
   534,
   535,
   538,
   542,
   546,
   551,
   562,
   //ptérido
   517,
   //fin des id adv
   568,

   569,

{$ifndef Phototheque}
   570,
{$endif}

   573,
{$ifndef Phototheque}
   878,
{$endif}

   880,
   885,
   886,
   899,

{$ifndef Phototheque}
   900,     //diDicTypeDesherbageHerbicide
   902,
   903,
   904,

   906,
{$endif}

   920,
   919,  // Dictionnaires application
   921,
   939,  //diDicLangue
   942,  // ITBServices_Evapo
   941,  // ITBServices_Pluvio
   10955,// Statut des dépôts de mélanges
   10967,
   885,  // Auteur Phot@thèque et Hector
   10968,
   10972,
   10973,
   10974,
   10975,
   10976,
   10977,
   10978,  //diDicVarietesCommerciales
   10979,
   10981,
   11020,
   11006, // FERTIBET: passe de fertilisation
   11009, // FERTIBET: code passé de fertilisation ITB
   11046, // opérateurs de comparaison
   11005, // FERTIBET: exigence des cultures
   11007, // FERTIBET: classe du sol
   11021,
   11047,
   91928952, //Outils Type Buse
	 91928258, //recolte type materiel arracheuse aligneuse
   91928256, //recolte automotrice
   91928255, //recolte integrale
   91928257, //recolte arracheuse chargeuse
   91928259, //recolte benne
   91928260, //recole debardeuse

   91925683, // vigi selection accidents végétation
   91925358, // vigi selection adventices
   91925684, // vigi selection auxiliaires et parasites  : auxiliaire
   91925681, // vigi type ennemi pour selection ennemis et auxiliaires
   91925682, // vigi selection insectes et ravageurs  : parasite plante
   91925409, // vigi selection maladies / pathogènes
   91925677, // vigi selection selection unite ennemis
   91925679, // vigi selection produit

   11048,  // Condtions de recherche et, ou, sauf
   11049,  //diDicTypeEchelleDegat

   11050,   // localisation des intervention travail du sol
   11051, // type de guidage travail du sol
   11052,  // Options des machines

	 11056, //diDicTypeOptionMachine
	 11053, //diDicTypeMachine
	 11054, //diDicMarqueMachine
   11055, //diDicModeleOutil
   11057,  // didicFertilisationTypeCalcul

   255,  //diDicTraitementSemences
   11064,//didicAvancement formulaire - administrateur Questor

   91934629, //diDicVigiProduitAdjuvant

   91934630, //diDicITBServicesStationFrequentiel

   91934660, //diDicOptionMachineAchatPrix
   91934661, //diDicOptionMachineCaracteristiques
   91934662, //diDicOptionMachineTypeDeGuidage
   91934663, //diDicOptionMachineTypeDeMachine
   91934664, //diDicOptionMachineTypeDeTraction
   91936515, //diDicOptionMachineTypeDOutils

   91935991,     //diDicVarieteAssociations
   91935992,     //diDicVarieteAvoineDePrintemps
   91935993,     //diDicVarieteAvoineRude
   91935994,     //diDicVarieteCameline
   91935995,     //diDicVarieteFenugrec
   91935996,     //diDicVarieteFeveroleDePrintemps
   91935997,     //diDicVarieteGesce
   91935998,     //diDicVarieteLentilleFourragere
   91935999,     //diDicVarieteMoha
   91936000,     //diDicVarieteMoutardeBlancheJaune
   91935903,     //diDicVarieteMoutardeBrune
   91936001,     //diDicVarieteNyger
   91936002,     //diDicVarietePhacelie
   91936003,     //diDicVarietePoisPrintemps
   91936005,     //diDicVarieteRadisChinois
   91936004,     //diDicVarieteRadisFourrager
   91936006,     //diDicVarieteSeigleMulticaule
   91936007,     //diDicVarieteTrefleAlexandrie
   91936008,     //diDicVarieteTrefleIncarnat
   91936009,     //diDicVarieteTreflePerse
   91936010,     //diDicVarieteVesceCommune
   91936011,     //diDicVarieteVesceHiver
   91936012,     //diDicVarieteVesceDePrintemps
   91936013,     //diDicVarieteVescePourpre
   91936014,     //diDicVarieteVesceVelue

   11058,        //diDicRecolteChantierZoneStockage
   11059,        //diDicConservationTypeBachage
   11060,         //diDicTraitementModeDeclenchements
   572,           //diDicListeDepartements
   11016,         //diDicListeRegions
	 11063,         //diDicListePRA

	 11061,				 //diDicListeUtilisateursHector,
	 11062,				 //diDicGroupeITB,
	 11065,				 //diDicListeVisibiliteBase,
	 11066,				 //diDicGroupeAdministrateurSAS,
	 11067,				 //diDicGroupeITBParis,
	 11068,				 //diDicGroupeITBSudParis,

   // Option machine
           936994,
           936995,
           936515,
           934660,
           934661,
           934662,
           934663,
           934664,
           937088,
           937089,
           937090,
           937091,
           937092,
           937093,

           91937166, //Perfbet
           1171, // site options département
           1172, // site source références
           1173, //diDicSiteUniteOption,
					 1174, //diDicDictioCategorieElement

	 11072,//diDicReliquatModeRaisonnement
	 11073,//diDicSilosChoixCreation
	 11075,// diDicInformationProtocole,//11075
   11076, // diDicTypeQualiteDonnee
   937762, //diDicSelectionProduitHerbicide

   1175,//        diDicSiteTypezone, //1175
   1176, //        diDicGeographiePays,

   1177, //        diDicGeographieRegionsSucrieres

   1178, //        diDicGeographieCommune,
   1179, //        diDicGeographieCanton,
   1180, //        diDicSiteRedressement, //1180
   1181, //        diDicSiteTypeCalcul, //1181
   1182,//         diDicGenericSQL, //1182
   11077,//        diDicUniteMesureRendement, //11077
   1183,//        diDicTravailSolBinage,//1183
   1184,//        diDicSourceDonneesMeteo, //1184
	 11078,//				 diDicGroupeITBAisne, 								//11078
	 11079,//				 diDicGroupeTEREOS, 								//11079

	 1185,//				 diDicAnalyseSolPhysique, 	 						//1185
	 1186,//				 diDicAnalyseSolChimique, 	 						//1186
	 1187,//				 diDicAnalyseSolBioAgresseur,						//1187
   1188,//        diDicTypeDonneesMeteoNASA,             //1188
   1189,//        diDicTypeDonneeCalculMeteo,            //1189
   1190, //diDicRubriqueAnalytique         ,      //1190

	 11080,//				 diDicGroupeCRISTAL, 								// 11080
	 11081, //				 diDicGroupeSLS, 								// 11081
	 11082,//				 diDicGroupeAdministrateurTEREOS, 					//11082
	 11083,//				 diDicGroupeAdministrateurCRISTAL, 					// 11083
	 11084,//				 diDicGroupeAdministrateurSLS, 					// 11084

   11085,//        diDicTypeDesherbage,                  //11085
   11086,//        diDicTypeDesherbageChimique,           //11086
   11087,//        diDicTypeDesherbageMecanique,          //11087

   574 //vide
	);

const
  NewID = 100000;

function GetdicIDType (dic : longint) : dicIDType;
function LibelleTypeDictio (value:dicIDType) : string;
function ClassementOrdreDictio (dic : longint) : boolean;
//function DictioLectureSeule : array of Integer;
function IdElementFix (aTypeDico : integer) : boolean;

implementation

uses
{$ifndef design}
//  SetString,
{$endif}
  system.sysutils,
  system.TypInfo;

function ClassementOrdreDictio (dic : longint) : boolean;
begin
  Result := false;
  case GetdicIDType(dic) of
{$ifndef Phototheque}
    diDicHumidite,
    diDicHygrometrie,
    diDicListeAnnee,
{$endif}
    diDicListeMois,
{$ifndef Phototheque}
    diDicNebulosite,
    diDicStadeBetterave,
    diDicOrganesVegetaux,
    diDicCampagnes,
{$endif}
    diDicOuiNonParfois,
    diDicStadesDicot,
    diDicStadesGraminee,
    diDicFaibleMoyenEleve,
{$ifndef Phototheque}
    diDicPublicationRubrique,
{$endif}
    diDicStadesEnnemi,
    diDicResamplingFilter :
      Result := true;
  end;
end;

function IdElementFix (aTypeDico : integer) : boolean;
begin
  case GetdicIDType(aTypeDico) of
    diDicListeAnnee,
    diDicAuteursPhoto,
    diDicListeUtilisateursHector,
    diDicAuteursPhototheque,
    diDicAuteursWebtheque,
    diDicModerateursWebtheque,
    diDicLangue,
    diDicGeographiePays : Result:= true;
   else
    Result := false;
  end;
end;

(*
function DictioLectureSeule : array of Integer;
begin
Result := [idDic[diDicVarietes],
                                      idDic[diDicProduitHerbicide],
                                      idDic[diDicProduitInsecticide],
                                      idDic[diDicProduitFongicide],
                                      idDic[diDicProduitInsFongicide],
                                      idDic[diDicProduitInsHerbicide],
                                      idDic[diDicProduitNematicide],
                                      idDic[diDicProduitMolluscicide],
                                      iddic[diDicProduitAdjuvant],
                                      iddic[diDicProduitMouillant],
                                      idDic[diDicProduitBiostimulant],
                                      idDic[diDicMatiereActive],
                                      idDic[diDicEngraisChimique],
                                      idDic[diDicEngraisOligo],
                                      idDic[diDicAmendementCA],
                                      idDic[diDicAmendementORG],
                                      idDic[diDicAmendementMG],
                                      idDic[diDicUtilisateurWebtheque],
                                      idDic[diDicNiveauDesherbage],
                                      idDic[diDicGroupeDossierWebtheque],
                                      idDic[diDicAuteursPhototheque],
                                      idDic[diDicAuteursWebtheque],
                                      idDic[diDicModerateursWebtheque],
                                      idDic[diDicAuteursHector],
                                      idDic[diDicListeUtilisateursHector]
                                      ];
end;
*)

function GetdicIDType (dic : longint) : dicIDType;
var
  i : dicIDType;

begin
  for i := diDicVide to diDicFin do
    if idDic [i] = dic then
       begin
         Result := i;
         exit;
       end;

  if ((dic - 91900000) > 1) and ((dic-91900000)<100000) then
     begin
       result := diDicDictionnaireApplication;
       exit;
     end;
  Result := diDicVide;
end;

function OrdToString(Info: PTypeInfo; Value: Integer): string;
resourcestring
  sCvtError = 'OrdToString: type kind must be ordinal, not %s';

const
  AsciiChars = [32..127]; // printable ASCII characters
begin
  case Info.Kind of
  // In D5, the Value must fit in an Integer, for tkInt64 is not
  // likely to occur. A future version of Delphi might define
  // Int64 so it fits in an Integer, so for future expansion,
  // handle the case of tkInt64.
  tkInteger, tkInt64:
    Result := IntToStr(Value);
  tkChar, tkWChar:
    if Value in AsciiChars then
      Result := '''' + Chr(Value) + ''''
    else
      Result := Format('#%d', [Value]);
  tkEnumeration:
    Result := GetEnumName(Info, Value);
  else
    raise EConvertError.CreateFmt(sCvtError, [GetEnumName(TypeInfo(TTypeKind), Ord(Info.Kind))]);
  end;
end;

function LibelleTypeDictio (value:dicIDType) : string;
begin
  Result := OrdToString (TypeInfo(DicIdType), ord(value));
end;

end.

