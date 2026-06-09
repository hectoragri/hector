{ 11/07/2010 23:31:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/08/2007 18:37:43 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit UMessagesDialogs;

interface
//       MessageErreur (LoadResString(@ids_10185));
    ResourceString
        sNon_Utilisateur = ' %s : Vous n''êtes pas un utilisateur autorisé !';
        //PopUp fenêtres
         SVoirTexte=' Retour à la base Protocoles : Les changements dans les Implantations vont être enregistrés.';
         SBoutonNO=' Annuler toutes les modifications?';//fiche ancêtre ADetSimple
         SPermuteBtn=' ATTENTION : Opération impliquant un REMPLACEMENT IRREVERSIBLE du plan actuel. Effectuer?';
         SEffacerImplantation='Supprimer l''implantation pointée dans la liste?';
         SPerteNiveaux='ATTENTION : Destruction possible de niveaux! Continuer?';
         SPerteDonnees='ATTENTION : Destruction possible de données! Continuer?';
         SIPRestVIDE='Pas d''implantation prévue pour l''instant.';
         SNiveauxPasPrets='Impossible : Définir d''abord des niveaux de facteur.';
         SReadOnlyfactInter='Impossible : Ceci est un facteur d''intéraction, il ne peut être modifié directement.' ;
         SLocPasPret='Le champ "Localisation souhaitée" doit être renseigné.';
         SDispCorrect='OK : Après vérification, ce DISPOSITIF est CORRECT';
         SDispPasCorrect='ATTENTION : Après vérification, ce DISPOSITIF est INCORRECT';
         SSuppressrecord='Supprimer l''enregistrement courant ';
         StooManyPages='ATTENTION : Trop de pages ouvertes.';
         SCancel='Tout annuler et abandonner?';
         SPasDeDonnees='Action impossible : Pas de données.';
         SOterrMesure='Retirer la mesure sélectionnée dans la liste?';
         SSaveChanges='Voulez-Vous sauvegarder les changements?';
         SChangeNameNiv='Modifier des noms des niveaux ';
         SCodeTOBdejaPris='Veuillez choisir un autre code car celui-ci référence déjà une variété.';
         SNomTOBExisteDeja='Erreur possible : Le NOM de votre variété existe déjà dans HECTOR. Affecter quand même? ';
         SBadChoiceExpertBIB=' est une fiche seule : Pas de dispositif. Copie impossible.';
         SMustUseProtocole='Choix interdit : Le code %s est réservé aux essais COPIES DU PROTOCOLE : %s Retour au choix des Options?';
				 SFollowAction=' Continuer quand même?';
         SGenereFicheSeule='Le DISPOSITIF du protocole choisi n''est pas défini. Seule la fiche du nouvel essai est générée.';
         SDetruireEssaiexistant=' Continuer et détruire le dispositif existant?';
        //Autres
          //Caption des InfoForms
          SDescriptionMes='Description des mesures';
          SdescriptionObj='Description des objets';
          SObsgenerales='Observations générales';
          SInfosRecolte='Informations récolte';
          SAucuneInfo='Pas d''information sélectionnée';
          SValidez='Valider d''abord les changements';

          // caption du Modaleditor
          SRedacToc=' Rédaction protocole ';
          SRedacTOB=' Commentaires sur la variété : ';

          //Labels RecepDON et annexes
          SNoData='Aucune donnée disponible';
          Scumul=' Cumul des parcelles ESSAI : ';
          SCumulDlg='Calcul de la somme des parcelles';
          SCumulMoyDLG='Calcul de la moyenne des parcelles';
          SunitSaisie='Unité saisie : ';
          //labels DetTOC
          SidentImpl='Identification Implantation';
          SImplantation=' Implantation ';
          SInvalidParcelle=' Parcelle invalidée non prise en compte';
          STOCIndefine=' Protocole : NON DEFINI ';
          STOCDefine=' Protocole : DEFINI ';
          SDispIndefine='  Dispositif : NON DEFINI';
          STypeDispIndefine='  Type dispositif : NON DEFINI';
          SDispDefine='  Dispositif : DEFINI';
          SDispVoirprotocole=' Dispositif : Voir Protocole ';
          SModifNiv=' Modifier Niveau : Nom Variété ';//label fen modale  annexe
          SCopieTOCImpossible=' Copie à partir du protocole Impossible : Pas de dispositif.';

          //Objets appartenant à DetTOC
            SDefNameFact1='FACTEUR_1';
            SDefNameFact2='FACTEUR_2';
            SDefNameFac='FACTEUR_';

          //RecepDON
            SDefinirDonnees=' Action impossible : Vous n''avez défini aucune donnée.';
            SSelectionnerDonnees=' Action impossible : Vous n''avez choisi aucune donnée.';
         //ExpertBIB
            SCreeDisManu='Paramètres généraux du dispositif : Entrée Manuelle.';
            SCreeDisDepuisAutreEssai='Copie du dispositif complet : Choix de l''essai-source.';
            SFicheExisteDeja='Remarque : Une fiche d''essai codée : %s existe déjà. Choisir un autre code ?';
						SProtocoleSansCAR='Remarque : Le protocole choisi : %s n''a pas de dispositif.';
         //BrBIB
            SCloture='ATTENTION! Clôture définitive de : %s  . %s Cette opération peut être longue et ne pourra %s être annulée que par un administrateur. %s Continuer ?';
            SDecloture='ATTENTION! Réversion de la clôture en principe définitive de : %s. %S Cette opération peut être longue. Continuer ?';
            SErreurCloture='ATTENTION! Impossible de clôturer l''essai : %s.';
            SRefusDecloture='ATTENTION! Réversion de la clôture de : %s impossible .%S Cette opération n''est possible que pour un administrateur.';
            SSupprimerFicheEssai=' Le DISPOSITIF de %s est effacé. Détruire aussi sa FICHE dans la base ?';
            SSuppressDispEssai=' Détruire le dispositif de : %s ?';
            SSuppressFicheSeule='Détruire la FICHE de : %s ?';
            SEssaiIntrouvable='Pas d''essai comportant " %s " dans la base de données.';
						SEssaiCloture='Cet Essai est Clôturé : Toutes modifications désormais interdites.';
						SEssaiExistenceInformation='ATTENTION! Il y a des informations référencés pour cette essai.'+#13#10+'Action refusée.';
         //BrEXP
						SExistenceExploitation='ATTENTION! Il y a une EXPLOITATION référencée pour cette adresse. Action refusée.';
				 //BrEXP
						SExistenceEssais='ATTENTION! Il y a des ESSAIS référencés pour cette exploitation. Action refusée.';
						SExistenceInformation='ATTENTION! Il y a des Informations référencés pour cette exploitation. Action refusée.';
				 //BrPAR
						SExistencePAREssais='ATTENTION! Il y a des ESSAIS référencés pour cette parcelle. Action refusée.';
						SExistencePARInformation='ATTENTION! Il y a des Informations référencés pour cette parcelle. Action refusée.';
				 //BrTOC
             SEssaisReference='ATTENTION! Il y a des ESSAIS référencés avec ce protocole. Action refusée.';
         //ExpertTOC
             STOCExisteDeja='ATTENTION! : Un protocole : %s existe déjà. Veuillez choisir un autre code.';
         //DetREG
             SEnleverItem=' Supprimer l''essai %s du regroupement?';
             SAjoutrefuse='Ajout impossible : %s est un essai déjà inclus dans ce regroupement.';
         //ExpertREG
             Spasdessai='Aucun Essai avec le protocole :%s pour l''année :%s dans la base...';
             //Spasdessai='Le protocole :%s pour l''année :%s n''existe pas actuellement dans la base...';
         //Partie METEO
             SCannotQuery='Requête impossible : Renseignez les champs "Année", "Mois" et "Station"';

        //HINTS
             //RecepDON
                  SH_BasculeOri='Basculer l''orientation de la grille de %s vert %s';
                  SH_GD='Gauhe à droite';
                  SH_BT='Haut en bas';

	ids_Title='Hector Windows';
        ids_Delegation = 'Délégation ';

        ids_LowMemory='Mémoire insuffisante pour le moment !';
        ids_ErrCalc   = 'Erreur de calcul dans ';
        ids_ErrTropDonManq   = 'Trop de données manquantes dans ';
        ids_ErrCalcDonManq   = 'Calcul de données manquantes impossible dans ';
        ids_ErrCalcVar   = 'Erreur de calcul de variance dans ';
        ids_ITB               = 'Institut technique de la betterave ';
        ids_NombreRepetition = 'Il n''y a pas assez de répétition à dépouiller';
        ids_NombreNiveau     = 'Il n''y a pas assez de niveau de facteur à dépouiller';
        ids_ErrTropDeDonnees = 'Trop de données créées !';
        ids_ErrCalcVariance  = 'Impossible de calculer la variance résiduelle !';
        ids_ErrAjoutDonnee   = 'Impossible d''ajouter une donnée à la liste !';
        ids_ErrCorresRegroup   = 'La correspondance de regroupement des niveaux n''est pas valide. Vérifier les niveaux de facteurs.';
        ids_ChargeDonnees  = 'Chargement des données';
        ids_CorrigeDonnees = 'Corrections des données';
        ids_TransformeDonnees = 'Transformation des données';
        ids_CalcDonManq       = 'Recherche et estimation des données manquantes';
        ids_CalcAnova         = 'Analyse de variance et calcul des moyennes';
        ids_CalcPuissance     = 'Calcul de la puissance des facteurs';
        ids_EditionResultat   = 'Edition des résultats';

        ids_ErrChargeEssai   = 'Impossible de charger l''essai en cours !';

        ids_ImportePhoto = 'Vous n''avez pas créer de description !';
        ids_ExportePhoto = 'Il n''y a pas d''image à exporter !';

//  IdSansCalcul         = @ids_10001;
//  IdSansCorrection     = @ids_10002;
//  IdCorrectionSurface  = @ids_10003;
//  IdCorrectionLongueur = @ids_10004;
//  IdCorrectionGraine   = @ids_10005;
//  IdHa                 = @ids_10006;
//  IdDam                = @ids_10007;
//  IdPc                 = @ids_10008;
//  IdFormule            = @ids_10009;

	ids_SansCalcul='Pas de calcul au chargement.';
	ids_SansCorrection='Pas de calcul de correction';
	ids_CorrectionSurface='Calcul de correction tenant compte de la surface de la parcelle.';
	ids_CorrectionLongueur='Calcul de correction tenant compte de la longueur de la parcelle et du nombre de rangs.';
	ids_CorrectionGraine='Calcul de correction tenant compte du nombre thèorique de graines semées dans la parcelle.';
	ids_Ha='Résultat exprimé par ha.';
	ids_Dam='Résultat exprimé par dam.';
	ids_Pc='Résultat exprimé en %.';
	ids_Formule='-----      Formule de calcul      -----';
	ids_10010='((Var1 * Coefficient Calcul) - (Var2 - Var3)) * (Var4 / 100)';
	ids_10011='(Var1 * Coefficient Calcul) * (Var2 / 100)';
	ids_10012='((Var1 * Coefficient Calcul) - (Var2 - Var3)) * (RichessPaiement (Var4))';
	ids_10013='(Var1 * Coefficient Calcul) * (RichessePaiement (Var2))';
	ids_10014='Var1 - Var2 + Var3';
	ids_10015='Var1 - Var2';
	ids_10016='(100 * (Var1 - Var2)) / (Var2 + Var3)';
	ids_10017='(100 * (Var1 - Var2)) / Var3';
	ids_10018='(100 * (Var1 - Var2)) / Var2';
	ids_10019='100 * (Var3 - Var1 + Var2) / (2 * Var3)';
	ids_10020='(Var1 - (Var2 - Var3)) * Coefficient Calcul';
	ids_10021='(Var1 - (Var2 - Var3)) * Coefficient Calcul';
	ids_10022='Var1 * Coeficient Calcul';
	ids_10023='Var1 * (Var2 / 100) * (Var3 / 100)';
	ids_10024='Var1 * (Var2 / 100) * Var3 * Var4';
        ids_10025='Var2 - Var3';
	ids_10026='(Var2 - Var3) / Var1';
	ids_10027='100 * (0.14*(Var2+Var3) + 0.25*Var4 + 3.3*Var5 + 0.30)/Var1';
	ids_10028='SmSurPol (Var1,Var2,Var3,Var4,Var5)';
	ids_10029='100 * (0.14*(Var2+Var3) + 0.25*Var4 + 0.50)/Var1';
	ids_10030='SmSurPol (Var1,Var2,Var3,Var4)';
	ids_10031='Var1';
	ids_10032='(100 * Var1) / Var2';
	ids_10033='(Var1 - (Var2 + Var3)) / (Var2 + Var3)';
	ids_10034='(Var1 - Var2) / Var2';
	ids_10035='Var1 - (Var2 + Var3)';
	ids_10036='Var1 - Var2';
	ids_10037='Var1 * (10000 / Surface parcelle)';
	ids_10038='Si la surface de comptage des montées est diffèrente de celle de la population';
	ids_10039='la population est ramenée à la surface de comptage des montées.';

	ids_10048='Pas de facteurs décrits !';
	ids_10049='Essai bloc : nombre de facteurs <> 1 !';
	ids_10050='Pas de niveau de facteur !';
	ids_10085='Pas de répétions utiles !';
	ids_10051='Essai bloc : erreur de disposition des niveaux %s dans la répétition %s';
	ids_10052= 'Carré latin : nombre de facteurs incompatible !';
	ids_10053='Carré latin : nombre de lignes <> nombre de colonnes !';
	ids_10054= 'Carré latin : nombre de répétitions <> nombre de niveaux !';
	ids_10055= 'Les répétitions doivent être horizontales !';
	ids_10056= 'Carré latin : erreur de disposition des niveaux dans la ligne';
	ids_10057= 'Carré latin : erreur de disposition des niveaux dans la colonne';
	ids_10058= 'Essai factoriel : un seul facteur décrit !';
	ids_10059= 'Essai factoriel : erreur de disposition des niveaux dans la répétition';
	ids_10060= 'Facteur interaction non valide !';
	ids_10061= 'Pas de niveau de facteur interaction !';
	ids_10062= 'Essai factoriel : erreur de disposition des niveaux dans la répétition';
	ids_10063= 'Essai randomisation totale : nombre de facteurs <> 1 !';
	ids_10064= 'Essai randomisation totale : erreur de disposition des niveaux dans la répétition';
	ids_10065= 'Tirage de la disposition de l''essai';
	ids_10066= 'Attention le tirage détruit le dispositif existant !';
	ids_10067= 'Permuter le dispositif de l''essai';
	ids_10068= 'Attention la permutation détruit le dispositif existant !';
	ids_10069= 'Détruire le dispositif et les données de l''essai';
	ids_10070= 'Initialisation de la base de données';
	ids_10071= 'Chargement paramètres de lancement...';
	ids_10072= 'Chargement description base de donnée...';
	ids_10073= 'Impossible de lancer l''application !';
	ids_10074= 'Initialisation base de donnée échouée !';
	ids_10075= 'Identification utilisateur...';
	ids_10076= 'Initialisation terminée.';
	ids_10077= 'Désolé, vous n''êtes pas un utilisateur enregistré !';
	ids_10078= 'Impossible d''utiliser l''application';
	ids_10079= 'Liste niveau différente essai';
	ids_10080= 'Liste Donnée différente essai';
	ids_10081= 'Liste code niveau  incomplète';
	ids_10082= 'Le dispositif n''est pas complètement décrit';
	ids_10083= 'Impossible d''analyser les données. ';
	ids_10084= 'Le dispositif n''est pas complétement décrit.';

        ids_10185= 'Paramètres essai source inexistants ! ';
        ids_10086= 'Copie impossible : Paramètres essai source inexistants ! ';
        ids_10087= 'Copie impossible : L''essai cible n''est pas décrit. Entrez d''abord ses paramètres !';
        ids_10088= 'Copie refusée : Nombre de facteurs incorrect ou différent d''un essai à l''autre !';
        ids_10089= 'Nombre de parcelles différent d''un essai à l''autre !';
        ids_10090= 'Nombre de répétitions différent d''un essai à l''autre !';
        ids_10091= 'Nombre de facteurs différent d''un essai à l''autre !';
        ids_10092= 'L''essai cible n''est pas décrit. Entrez d''abord les paramètres !';
        ids_10093= 'Nombre de niveaux de facteurs différent d''un essai à l''autre !';

        ids_10094= 'Impossible de générer un dispositif avec contraintes !';
        ids_10095= 'Le nombre de parcelles (lignes et colonnes) n''est pas suffisant pour contenir tous les niveaux, facteurs et répétitions déclarés !';

implementation

end.
