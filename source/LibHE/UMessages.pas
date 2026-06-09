{ 02/07/2015 23:12:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 24/05/2015 19:19:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 24/05/2015 11:30:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 03/06/2014 13:44:51 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 16/03/2014 19:39:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/02/2014 21:31:38 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/02/2014 10:51:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/08/2013 21:51:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 25/07/2013 22:56:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.20)  }
{ 11/05/2012 18:30:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/05/2012 22:51:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/11/2010 19:20:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:44:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/07/2005 10:11:28 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 15/09/2004 15:40:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 14/09/2004 18:34:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 16/06/2003 13:07:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 16/06/2003 13:05:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/04/2003 16:35:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/04/2002 18:04:53 (GMT+2:00) > [escriou on DELLXPS450_HE] checked in   }
{ 22/04/2002 18:01:01 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
{ 07/02/2002 18:14:33 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 07/02/2002 18:14:00 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{ 07/02/2002 17:52:31 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 07/02/2002 17:52:06 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit UMessages;

interface

uses Messages;

type
   TBaseDeDonnees = (BaseBIB,BaseTOC,BaseREG,BaseEXP,BaseADR,BaseTOB,
                     BaseESS,BaseTPR,BaseMAT,BaseLOTS);

const
   {Divers}
   WM_WIZZARDCOLOR=WM_USER+99;
   {vers MAIN}
   WM_DECOLLE = WM_USER+100;
   WM_UPDATETREEVIEW=WM_USER+101;
   WM_SHOWEXPERT=WM_USER+200;
   WM_SHOWSEEKDLG=WM_USER+201;
   WM_SHOWQUERYDLG=WM_USER+202;
   WM_SHOWSUPPRESS=WM_USER+203;
   WM_CHANGERTYPE=WM_USER+206;
   WM_RETOURRECEP=WM_USER+207;
   WM_AJOUTEPAGE=WM_USER+208;
   WM_RETIREPAGE=WM_USER+209;
    {Vers autres forms}
   WM_TOBRFORM=WM_USER+300;
   WM_TODETFORM=WM_USER+310;
   WM_TOEXPERT=WM_USER+320;
   WM_DEMARRE=WM_USER+360;
   WM_DISABLETOOLBAR=WM_USER+370;
   {DetTOC et DetIPR}
   WM_VIDEBLOCDEFESSAI=WM_USER+330;
   WM_LOADLOCALBLOCDEFESSAI=WM_USER+340;
   WM_INITSAISIEDISPOSITIF=WM_USER+350;
   WM_VALIDE=WM_USER+381; //valider ou annuler
   {pour fen modales}
   WM_SETARRANGEMENT=WM_USER+400;
   WM_SETTEXTE=WM_USER+403;
   WM_DETAIL=WM_USER+404;
   WM_BROWSE=WM_USER+405;
   WM_SHOWEDITEURMODAL=WM_USER+406;

   {fens alternes}
   WM_SHOWDETPAR=WM_USER+500;
   WM_SHOWINFOFORM=WM_USER+501;
   WM_SHOWDETLOC=WM_USER+502;
   WM_SHOWDETTOC=WM_USER+503;
   WM_SHOWDETIPR=WM_USER+504;
   WM_SETLECTURESEULE=WM_USER+505;
   WM_STOREINFO=WM_USER+506;
   WM_RESETINFO=WM_USER+507;
   WM_SHOWDETBIB = Wm_User+508;
   WM_SHOWDETReg = Wm_User+511;
   WM_SHOWEDITEUR =wm_user+509;
   WM_SHOWQUICKREPORT=WM_USER+510;
   {Pour le MAD}
  {StatusBar}
   WM_MessageTravail =wm_user+518;
   WM_MessageProgressbar =wm_user+519;
   WM_MessageTransfertbar =wm_user+520;

//   WM_EnterControl = Wm_User+521;

   {Semoirs}
   WM_DO = Wm_User+525;
   WM_OpenDataset=Wm_User+526;
   WM_CloseObsForm = Wm_User+527;
   WM_CloseSaisieObsForm = Wm_User+528;
   WM_CloseSaisieForm = Wm_User+529;
   WM_CloseFormuleForm = Wm_User+530;
  {Dernier utilisé 531}

   WM_TOMainFORM=WM_USER+550;
   WM_WaitDataset=WM_USER+560;
   wm_ActiveSynchronisation=WM_USER+570;
   wm_ActiveScriptUpdate=WM_USER+571;
   wm_SetReadOnly=WM_USER+572;

const   //pour les fenetres
   DetTOCActualiseCAR:Longint=11;
   {affichage d'un expert Ex:expert}
   ExPertAdr=1;
   ExpertBIB=2;
   ExpertDON=3;
   ExpertEXP=4;
   ExpertIPR=5;
   ExpertLOC=6;
   ExpertPAR=7;
   ExpertREG=8;
   ExpertTOB=9;
   ExpertTOC=10;
   ExpertSTAT=11;
   ExpertRAPP=12;
   ExpertETI = 13;
   ExpertTEO = 14;
   ExpertSTM = 15;
   ExpertLOT = 16;
   ExpertTPR = 17;
   ExpertENG = 18;
   ExpertMAT = 19;
   ExpertTOB_PUB = 20;
   ExpertDESH = 21;
   ExpertMEL = 22;
   ExpertAnalyseREG = 23;
   ExpertREGSYN = 24;
   ExpertINSMEL = 25;
   ExpertCAR = 26;
   ExpertDictionnaire = 27;
   ExpertGrilleVisite=28;
   ExpertCommune=29;
   ExpertDic = 30;
   ExpertOutil=31;
   ExpertUtilisateur=32;
   ExpertReference=33;

   wpShowRapportBIB = 1;
	 wpShowRapportIND = 2;
	 wpShowRapportINDDetail = 3;
	 wpShowRapportTOB = 3;
	 wpShowRapportPAR = 4;
	 wpShowRapportEXP = 5;
	 wpShowRapportADR = 6;
	 wpShowRapportOUT = 7;
	 wpShowRapportENG = 8;

   wpdesactive = 0;
   wpActive = 1;
   wpShow = 2;
   wpRefresDetail = -1;

   {messages pour MAIN associés à WM_UPDATETREEVIEW}
   WpUpdateNodeBIB=90;
   WpUpdateNodeEXP=19;
   WpUpdateNodePAR=92;
   WpUpdateNodeTOB=93;
   WpUpdateNodeREG=94;
   WpUpdateNodeADR=95;
   WpUpdateNodeTOC=96;
   WpUpdateNodeTEO=97;
   WpUpdateNodeLOT=98;
   WpUpdateNodeSTM=99;
   WpUpdateNodeTPR=910;
   WpUpdateNodeENR=911;
   WpUpdateNodeMAT=912;
   WpUpdateNodeTOBPUB=913;
   wpTreeViewChange =914;
   WpUpdateNodeDesh=915;
   WpUpdateNodeMEL=916;
   WpUpdateNodeSyntheseREG=917;
   WpUpdateNodeOutils=918;
   // irribet
   WpUpdateNodeParcelle=18;
   WpUpdateNodePluvio=19;
   WpUpdateNodeEvapo=20;
   wpInitPArcelleTreeview = 21;
   // Hector
   WpHideProtocole = 21;
   WpShowProtocole = 22;
   WpReinitProtocole = 23;
   WpRefreshProtocole = 36;

   WpHideRapport = 24;
   WpShowRapport = 25;
   WpRefreshRapport = 38;
   WpReinitRapport = 26;
   WpHideRapportReg = 27;
   WpShowRapportReg = 28;
   WpReinitRapportReg = 29;

   WpHideInformations = 30;
   WpShowInformations = 31;
   WpReinitInformations = 32;
   WpRefreshInformations = 37;

   WpHideInformationsExploitation = 33;
   WpShowInformationsExploitation = 34;
   WpReinitInformationsExploitation = 35;
   WpRefreshInformationsExploitation = 44;

   WpHideInformationsProtocole = 58;
   WpShowInformationsProtocole = 59;
   WpReinitInformationsProtocole = 60;
   WpRefreshInformationsProtocole = 61;

   WpHideInformationsParcelle = 40;
   WpShowInformationsParcelle = 41;
   WpReinitInformationsParcelle = 42;
   WpRefreshInformationsParcelle = 43;

   WpSauveRapport = 36;
   WpChargeEssaisProtocole = 50;
   WpStoreInformations = 51;
   WploadInformations = 52;
   WpGetNodeInformations = 53;

   WpGetNextNodeInformations = 54;
   WpGetNextNodeInformationsParcelle = 55;
   WpGetNextNodeInformationsExploitation = 56;
   WpGetNextNodeInformationsProtocole = 57;

   {Messages pour DetTOC associés au WParam de WM_TODETFORM}
   WpReadWrite=110;
   WpLectureseule=111;
   WpAssigneTable = 1001; //Lparam=Longint('TOC' ou 'BIB' ou 'IPR')=>Met le Maître.
   WpChargeBlocDefEssai=101; //Lparam='Table'=>Charger l'objet en cours de 'Table'
   WpVideBlocDefEssai=102;//LParam=TOC ou IPR selon fenêtre visée
   WpChargeBlocDefAvecCode=103;//Lparam=CodEssai ou CodeTOc etc =>Charge un code
   WpFormatFenetreIPR=104; // Indiquer le format à prendre à Fenêtre-enfant
   WpDetruitDispositif=105;
   WpActualiseCAR=211;//Met à jour CAR de l'extérieur;
   WpActualisePAR=212;//Met à jour PAR de l'extérieur;
   WpActualiseBrowse=213;//Met à jour PAR de l'extérieur;
   WpChercheEnregistrement=217;
   WpSauveParamApplication = 220;
   wpShowingExpert = 230;
   wpShowedExpert = 231;
   WpAfterScrollDIC=232;
   WpBeforeScrollDIC=233;

   //REGrpts
   WpIDEAfterScroll=14; //Mad=>DetREG quand on scrolle dans IDE
   WpChargeReg=15;//DetREG=>Main
   WpCreateNewReg=16;//BrREG=>Main : Faire un Expert simple
   WpAjouteProtocoleReg=17;//DetReg=>Main
   WpRefreshPlanner=18;
   WpInsertPlanner=19;
   WpScrollPlanner=20;
   WpRefreshDetTOB_PUB=21;
   WpDetruirePhoto=22;
   WpChangeClePhoto=23;
   WpChangePublicationPhoto=24;
   WpRefreshPlanchePhoto=25;
   WpGetTVDataPhoto=26;
   WpCopyPhotoToAlbum=27;
   WpActivePlanchePhoto=28;
   WpChangeAutorisationPhoto=29;
   wpActivePlanchePhotoSearch=30;
   wpSetAlbumCourant=31;
   wpActiveProprietes=32;
   wpChangeDossierAlbum=33;
   WpAfterScrollTOB_GRAPUB=34;
   WpBeforeScrollTOB_GRAPUB=35;
   WpAfterScrollTOB_VARPUB=36;
   WpBeforeScrollTOB_VARPUB=37;
   WpAfterScrollUTI=38;
   WpBeforeScrollUTI=39;
   wpGotoNodePhoto=40;
   WpCopierVers=41;
   WpDeplacerVers=42;
   //AgriTox
   wpRefreshDetail=999;  //ajt 12.03.2012

   // Betsy - Base desherbage...
   wpBeforeScrollDeshIBU = 43;
   WpLoadPlanchePhoto=44;
   wpAddImagePlanchePhoto=45;
   wpRefreshSelectedImagePlanchePhoto = 46;
   wpActiveHistoryList = 47;
   WpRefreshTreeNodePhoto=48;
   wpChangeOrdrePlanchePhoto = 49;

   // Client Bilan hydrique
   WpShowMesCoordonnees = 100;
   WpShowMainDetail = 500;  // Affichage du MainDetail
   WpShowDetailPanel = 501; // Affichage du MainDetail en affichant le panel
     LpShowDetailPanel1=1;
     LpShowDetailPanel2=2;
   WpShowItbContact = 900;
   WpConfigChanged = 920;
   WpMainDetailPanelChanged = 600;  // Activ panel changed
     LpMainDetailPanelChanged0=0;
     LpMainDetailPanelChanged1=1;
     LpMainDetailPanelChanged2=2;
     LpMainDetailPanelChanged3=3;
     LpMainDetailPanelChanged4=4;
     LpMainDetailPanelChanged5=5;
     LpMainDetailPanelChanged6=6;
   WpShowBrowseInfo = 700;
   WpMainPageChanged = 800;  // ActivePage changed
     LpMainPageChanged0=0;
     LpMainPageChanged1=1;
     LpMainPageChanged2=2;
   WpChangeAccesRestreintPhoto = 44;

   WpValidate=1000; //ok
   WpCancel=2000;  // cancel pour simuler un click validations
   wpEdit = 3000; //edit

   WpCacheCommandes=380;
   WpMontreCommandes=390;
   WpSetTitle=430;
   WpOnChangeInfo=400; //Quand on Scrolle ds LOC
   WpShowInfoPlus=410;//Demande a detLoc affichage éditeur info
   WpHideinfoPlus=420;//Le contraire
	 WpZoom=421;
	 WpconnectDatasource =422;

   //Cloturage essais
   WpCLOTURE=401;
   WpNOCLOTURE=402;
   WpENCOURS = 403;

   //Météo
   WpdrawGraph=500;
   WpFillGrid=501;


   {Espacement semoir pour Wparams}
   WpChangeEnDiff=1;
   WpChangeEnMoyMob=2;
   WpChangeEnDCR=3;
   WpTriCroiss=4;
   WpTriDecroiss=5;
   WpDoMemo=6;
   WpDoXY=7;
   WpDochart=8;
   WpChargeMOIR=9;
   WpSTOREMOIR=10;
   wpDetruitRecepOIR=11;
   WpctrlKeydown=112;
   WpctrlKeyUp=113;
   WpaltKeydown=114;
   WpaltKeyUp=115;
   WpPastePlanche=116;
   WpCutPlanche=117;
   WpCopyPlanche=118;

   LpUne=1;
   LpTout=2;

   //Messages passant par Lparam
   LpEnableToolbtns=0;
   LpDisableToolbtns=1;

   Browse=1;
   Receptacle=4;
   Detail=0;
   TabSheet=5;
   fenetre=7;
   Modal=6;//Longint(Handle) obligatoire ds ce cas

implementation

end.

