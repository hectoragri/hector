{ 03/02/2017 21:01:22 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 23/09/2016 23:00:52 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/05/2016 18:58:58 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 29/02/2016 15:38:22 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 02/03/2015 23:05:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.50)  }
{ 17/02/2015 23:26:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.54)  }
{ 18/01/2015 18:35:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.26)  }
{ 12/11/2014 23:11:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.30)  }
{ 03/03/2014 20:40:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/02/2014 21:54:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2013 21:52:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/06/2012 22:15:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/05/2012 19:53:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 13/06/2010 20:43:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 01/03/2010 23:05:00 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.12)  }
{ 20/12/2009 23:04:27 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 28/09/2006 18:38:19 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 28/02/2006 11:02:49 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2005 17:14:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 29/04/2005 12:00:05 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/02/2005 15:05:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 27/10/2004 15:39:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 13/08/2003 16:43:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}

unit UExpertBIB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ExpertManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  StdCtrls, Grids, dbgridsVert, dbGridVertPlus, DBCtrls, DictiosCtrls, Mask,
  CtnHecCar50Lib, CtnHecAdr50Lib, CtnHecExp50Lib, CtnHecIar50Lib,
  CtnHecPar50lib, CtnHecBib50Lib, CtnHecIpr50Lib, HeCtn, CtnHecToc50Lib, Db,
  ObjetsBlocDefEssai,UMadTemp, IniManager, CtnDbCtrls, Vcl.DBGrids,
  JvExDBGrids, JvDBGrid, dbGridPlus;

type
  TExpertBIB = class(TAexpert)
    ExpertManager1: TExpertManager;
    TSChoixProtocole: TTabSheet;
    TSParametresEssai: TTabSheet;
    TSComplement: TTabSheet;
    Entree: TRadioGroup;
    PnCheckBoxToc: TPanel;
    RealiserPermutation: TCheckBox;
    CreerDapresProtocole: TCheckBox;
    PermutationNonSouhaitee: TDBCheckBox;
    Panel6: TPanel;
    Label5: TLabel;
    PnCopyFromEssai: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    BoxCopyEss: TDBLookupComboBox;
    Permute: TCheckBox;
    GrCAR: TDBControlGridVert;
    Panel5: TPanel;
    Label8: TLabel;
    GridEXP: TDBControlGridVert;
    Etape: TLabel;
    sTOC: TDataSource;
    SetTOC: TCtnDataSet;
    TOC: TCtnHECTOC50;
    IPR: TCtnHECIPR50;
    SetIPR: TCtnDataSet;
    sIPR: TDataSource;
    lIAR: TCtnObjectList;
    PAR: TCtnHECPAR50;
    IAR: TCtnHECIAR50;
    EXP: TCtnHECEXP50;
    ADR: TCtnHECADR50;
    CAR: TCtnHECCAR50;
    SetCAR: TCtnDataSet;
    sCAR: TDataSource;
    grCodeEssaiSourse: TDBControlGridVert;
		BIB: TCtnHECBIB50;
    SetBIB: TCtnDataSet;
    sBIB: TDataSource;
    GridTOC_Detail: TDBControlGridVert;
    GridTOC_Param: TDBControlGrid;
    Panel4: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    IncCodeImplantation: TCheckBox;
    chkCopieExperimentateur: TCheckBox;
		procedure FormCreate(Sender: TObject);
		procedure GridTOCCloseUp(Sender: TObject; FieldName: String);
		procedure RealiserPermutationClick(Sender: TObject);
		procedure btn_nesteMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
		procedure btn_okClick(Sender: TObject);
		procedure GridEXPCloseUp(Sender: TObject; FieldName: String);
		procedure ExpertManager1LastPage(Sender: TObject);
		procedure ExpertManager1Change(Sender: TObject);
    procedure ExpertManager1Next(Sender: TObject);
		procedure ExpertManager1BeforeNext(Sender: TObject);
		procedure CodeEssaiCloseUp(Sender: TObject; FieldName: string);
    procedure GridTOC_DetailCloseUp(Sender: TObject; FieldName: string);
    procedure chkCopieExperimentateurClick(Sender: TObject);
    procedure GrCARCloseUp(Sender: TObject; FieldName: string);
	private
    { Déclarations privées }
		MADTemp : TMADTemp;
    FEssaiDetecte,FAccepteTocNonPublies:BOOLEAN;
    fLocalIdentobjEx : AnsiString;
    fLocalIdentobjParc : ansistring;
    fLocalParcelle : ansistring;
		function VerificationForNext : Boolean;
		procedure ClearAndInitializeObjects;
		procedure EnleveDispositifExistant;
		function ChercheNouveauCode (aEssai : TCtnHecbib50) : boolean;
	public
    { Déclarations publiques }
  end;


implementation

uses
  CtnSysTools,Constantes,IdDictios,Dictios,UMAD,UMadLogin,uMadLoginHector,
  CtnDBTools,UmessagesDialogs, UMADLookup;

const
	{* Valeurs des Options du TRadioGroup "Entree" pour Case Of *}
	CopierDepuisTOC = 0;
	CopierDepuisBIB = 1;
	CreerManuellement = 2;
	{* Ordre dans l'enchaînement des pages gérer par ExpertManager, A ajouter au cas par cas *}
	Option1 : array[0..3] of integer=(1,2,4,3);
	Option2 : array[0..3] of integer=(1,3,2,4);
	{* Etat du bouton "suite" en entrant sur la page, A ajouter au cas par cas *}
	Val_TFTF : array [0..3] of Boolean=(true,false,true,false);


{$R *.DFM}

procedure TExpertBIB.FormCreate(Sender: TObject);
begin
  inherited;
  ExpertManager1.SetDefilement(Option1);
	ExpertManager1.SetValidations(Val_TFTF);

	ClearAndInitializeObjects;

	if ((MadLogin as TMadLoginHector).IsDelegation) and
			((not (MadLogin as TMadLoginHector).isAdministrateur) and
			(not (MadLogin as TMadLoginHector).isAdministrateurSAS)) then
				SetBIB.FieldByName('CodeRegion').ReadOnly := True
	    else
				SetBIB.FieldByName('CodeRegion').ReadOnly := False;

	MadLookup.TOCLkp.ParamByName('CleAnneeFin').AsInteger := -(StrToInt(YearToString(Now))-2);
	MadLookup.TOCLkp.ParamByName('CleAnneeDebut').AsInteger := -(StrToInt(YearToString(Now))+2);

end;


procedure TExpertBIB.ClearAndInitializeObjects;
begin
	{* Vide les objects *}
	EXP.ClearAllContent;
	TOC.ClearContent;
	IPR.ClearContent;
	BIB.ClearContent;
	CAR.ClearContent;
	{* Valeurs par défaut *}
	BIB.Annee := YearToString(Now);
	BIB.CodeRegion := (MadLogin as TMadLoginHector).Coderegion;
	BIB.IdAuteur := MADLogin.IdUtilisateur;
	BIB.CleAnnee:=-StrToInt(Bib.Annee);
	BIB.CodeImplantation := 'A';
	CAR.IdTypeAnalyse := idAnalyseAvecAjustement;
	BIB.IdTypeAcces := idTypeAccesGroupe;
end;


procedure TExpertBIB.btn_nesteMouseDown(Sender: TObject;  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

	Procedure SetOptionsAffichageGenerale;
	begin
	 Case Entree.ItemIndex OF
		 CopierDepuisTOC:
			begin
				ExpertManager1.SetDefilement(Option1);
				ExpertManager1.SetValidations(Val_TFTF);
				GridTOC_Param.ReadOnly := False;
				GridTOC_Param.Color := clWhite;
				GridTOC_Param.Cursor := crDefault;
				PnCheckBoxToc.Visible := True;
				PnCopyFromEssai.Visible := False;
				GrCAR.readOnly := True;
				Grcar.Color := ClGray;
				GrCar.Cursor := CrNo;
				TOC.ClearAllContent;
				SetBIB.FieldByName('CodeProtocole').ReadOnly := True;
			end;
		 CopierDepuisBIB:
			begin
				ExpertManager1.SetDefilement(Option2);
				ExpertManager1.SetValidations(Val_TFTF);
				GridTOC_Param.ReadOnly := True;
				GridTOC_Param.Color := ClGray;
				GridTOC_Param.Cursor := CrNo;
				PnCheckBoxToc.Visible := False;
				PnCopyFromEssai.Visible := True;
				GrCar.readOnly := True;
				GrCar.Color := ClGray;
				GrCar.Cursor := CrNo;
				SetBIB.FieldByName('CodeProtocole').ReadOnly := True;
			end;
		 CreerManuellement:
			begin
				ExpertManager1.SetDefilement(Option1);
				ExpertManager1.SetValidations(Val_TFTF);
				GridTOC_Param.ReadOnly := True;
				GridTOC_Param.Color := ClGray;
				GridTOC_Param.Cursor := CrNo;
				PnCheckBoxToc.Visible := False;
				PnCopyFromEssai.Visible := False;
				GrCAR.ReadOnly := False;
				GrCar.Color := Clwhite;
				GrCar.Cursor := Crdefault;
				SetBIB.FieldByName('CodeProtocole').ReadOnly := False;
			end;
	 end;
	end;

begin
		if PC.ActivePage = TSParametres then
		 begin
				SetOptionsAffichageGenerale;
				ClearAndInitializeObjects;
		 end;
end;


procedure TExpertBIB.GridTOCCloseUp(Sender: TObject; FieldName: String);
begin
	inherited;
	if Sender is TDblookUpProtocole Then
	 begin
		 //TOC.IdentObj := (sender as TDblookUpProtocole).keyvalue;
			 //La valeur de BIB.IdentobjToc est mise à jour par le lookup de la grille
		 TOC.IdentObj := BIB.IdentObjToc;
		 TOC.Load;
		 if TOC.IdentObj='' then  exit;
		 if TOC.LoadResult=true then
			begin
				CAR.IdentObj := TOC.IdentObj;
				CAR.Load;
				if not CAR.LoadResult then
				 begin
					 ShowMessage(Format(SProtocoleSansCAR,[TOC.IdentObj]));
					 CAR.ClearContent;
				 end;
				BIB.IdentObjToc := TOC.IdentObj;
				BIB.CodeProtocole := TOC.CodeProtocole;
				BIB.IdRubrique := TOC.IdRubrique;
				BIB.Rubrique := TOC.Rubrique;
				BIB.TypeEssai := TOC.TypeEssai;
       	BIB.IdTypeAcces := TOC.idTypeAcces;

				BIB.TypeExperimentation := TOC.TypeExperimentation;
				RealiserPermutation.Enabled := not TOC.Permutation;
				RealiserPermutation.Checked := not TOC.Permutation;
				if not RealiserPermutation.Enabled then
					RealiserPermutation.Checked := False;
			end;
	 end
	else
	 if Sender is TdbLookUpImplantation then
		begin
			if BIB.IdentObjToc = '' Then exit;
			IPR.IdentObjToc := BIB.IdentObjToc;
			IPR.IdentObj := (Sender as TdbLookUpImplantation).KeyValue;
			IPR.Load;

			if IPR.IdentObj <> '' Then
			 begin
				 RealiserPermutation.Checked := not IPR.Permutation;
				 BIB.CodeImplantation := IPR.CodeImplantation;
				 BIB.Valide := False;
				 BIB.IdRubrique := TOC.IdRubrique;
				 BIB.Rubrique := TOC.Rubrique;
       	 BIB.IdTypeAcces := TOC.idTypeAcces;
			 end;
		end;
	VerificationForNext;
end;


function TExpertBIB.VerificationForNext : Boolean;
begin
	if (BIB.Annee <> '') and
		 (BIB.CodeProtocole <> '') and
		 (BIB.CodeRegion <> '') Then
		 begin
			 Btn_Neste.Enabled := True;
			 Btn_OK.Enabled := False;
		 end
	else
			 Btn_neste.enabled:=False;
end;


procedure TExpertBIB.CodeEssaiCloseUp(Sender: TObject; FieldName: string);

	procedure CopyEssai;
	var
		BIBlocal : TCtnHecBIB50Local ;

	begin
		CAR.Load;

		MADTemp.LcEss.IdentObj := CAR.IdentObj;
		MadTemp.Lcess.Load; //Regarde si on a bien un dispositif
		Btn_Neste.Enabled := MadTemp.Lcess.DispositifExiste(False);
		if not MadTemp.LCess.DispositifExiste (false) then
		   begin  //Cas où le disp. est ABSENT ds l'Essai-Source
				 MessageDlg(MadTemp.LCess.identObj+SbadChoiceExpertBIB,MtInformation,[MbOk],0);
			   CAR.ClearContent;
				 MadTemp.LCEss.ClearAllContent;
				 exit;//on sort
		   end;

		BIBlocal := TCtnHecBIB50Local.CreateWithdataSet(self);
		try
      BIBLocal.IdentObj := MadTemp.LCess.IdentObj;
		  BIBLocal.Load;
      fLocalIdentobjEx := BIBLocal.IdentobjEx;
      fLocalIdentobjParc := BIBLocal.IdentobjParc;
      fLocalParcelle := BIBLocal.Parcelle;

		  BIB.CopyContentFrom (BibLocal);//Copie de la fiche essai-source ds l'essai-cible
		  BIB.IdentObj := '';
		  BIB.IdRecord := 0;
		  BIB.Annee := FormatDatetime('yyyy',NOW);
		  BIB.CodeRegion := (MadLogin as TMadLoginHector).Coderegion;
		  BIB.IdAuteur := MADLogin.IdUtilisateur;
		  BIB.CleAnnee:=-StrToInt(Bib.Annee);
		  BIB.CodeImplantation := 'A';
      if not chkCopieExperimentateur.Checked then
         begin
           BIB.IdentObjEx := '';
           BIB.IdentobjParc := '';
           BIB.Parcelle := 'Essai';
         end;
    finally
		  BIBLocal.Free;
    end;
	end;

begin
	if AnsiCompareText(fieldname,'IdentObj') = 0 then
		 begin
			 CopyEssai;
		 end;
end;


procedure TExpertBIB.GridTOC_DetailCloseUp(Sender: TObject; FieldName: string);
var
  aDS : TDataSet;
  s : string;

begin
	inherited;
  if UpperCase(FieldName)='CODEREGION' then
     begin
       aDS := GridTOC_Detail.DataSource.DataSet;
       if aDS.State in [dsInsert,dsEdit] then
          ads.Post;

       s := aDS.FieldByName('coderegion').AsString;
       if Length(s) > 1 then
          aDS.FieldByName('coderegion').AsString := Dictionnaires.LibelleToLibelleReduit(IdDic[diDicDelegation] ,s,'');

     end;

	case Entree.ItemIndex of
	 CreerManuellement :
	  begin
			VerificationForNext;
    end;
	end;

end;


procedure TExpertBIB.GrCARCloseUp(Sender: TObject; FieldName: string);
var
  aDS : TDataSet;

begin
  inherited;
  if AnsiSameText (FieldName,'nbFactsControle') then
     begin
       aDS := grCar.DataSource.DataSet;
       if aDS.State in [dsInsert,dsEdit] then
          ads.Post;

       Car.ValideIdDispositif;
     end;
end;

procedure TExpertBIB.GridEXPCloseUp(Sender: TObject; FieldName: String);
begin
	if (sender is TDBLookupExperimentateur) then
	 begin
		 EXP.Active := True;
		 EXP.ClearContent;
		 EXP.IdentObj := BIB.IdentObjex;
		 EXP.LOAD;
		 {* Transfert des paramètres pour ExpertPAR via UhMain *}
		 MAD.IAR.IdentObj := BIB.IdentObjEx;
		 MAD.IAR.NumParcelle := 0;
		 MAD.EXP.IdentObj := EXP.IdentObj;
		 MAD.EXP.IdUsage  := EXP.IdUsage;
		 MAD.ADR.Commune :=  ADR.Commune;
		 MAD.ADR.CodeInsee := ADR.CodeInsee;
		 BIB.Parcelle :=  'Essai';
		 BIB.LieuEssai := ADR.Commune;
	 end;
	if (sender is TDBLookupParcelle) then
	 begin
		 BIB.IdentObjParc := (sender as TDBLookupParcelle).LkupDataset.FieldByName('IdentObjPar').AsAnsiString;
	 end;
end;


procedure TExpertBIB.RealiserPermutationClick(Sender: TObject);
begin
	inherited;
	if not CreerDapresProtocole.Checked Then
		 RealiserPermutation.checked:=false;
end;


function TExpertBIB.ChercheNouveauCode(aEssai: TCtnHecbib50) : boolean;
var
 a : char;
 i : integer;

begin
  i := 0;
  Result := false;
  aEssai.IdentObj := '';
  if Length(aEssai.coderegion) > 1 then
     aEssai.coderegion := Dictionnaires.LibelleToLibelleReduit(IdDic[diDicDelegation] ,aEssai.coderegion,'');

    while aEssai.IdentObj = '' do
		begin
			aEssai.IdentObj := Copy(YearToString (Date),3,2)+aEssai.Codeprotocole+aEssai.CodeImplantation+aEssai.Coderegion+'#';
			if (length (aEssai.Identobj)<>8) then
         aEssai.IdentObj := '';
{$ifdef UseFIBFibPlus}
    if MADLookup.GetBIBExistForIdentobj (aEssai.IdentObj) then
{$endif}
       begin
         aEssai.IdentObj := '';

         if aEssai.CodeImplantation <> '' then
            A := aEssai.CodeImplantation [1]
          else
            A := 'A';
         A := Char(Chr(Ord(A)+1));
         aEssai.CodeImplantation := A;
       end;
      inc(i);
      // Permet de creer 100 implantations
			if i > 100 then exit;
    end;
  Result := true;
end;


procedure TExpertBIB.chkCopieExperimentateurClick(Sender: TObject);
begin
  inherited;
  if not chkCopieExperimentateur.Checked then
      begin
         BIB.IdentObjEx := '';
         BIB.IdentobjParc := '';
         BIB.Parcelle := 'Essai';
      end
    else
      begin
         BIB.IdentObjEx := fLocalIdentobjEx;
         BIB.IdentobjParc := fLocalIdentobjParc;
         BIB.Parcelle := fLocalParcelle;
      end;
end;

procedure TExpertBIB.btn_okClick(Sender: TObject);
var
	EssaiSource : TctnDefEssai;  //annexe pour tester présence disp. à copier après
	CopieCodeBIB,CopieCodeIPR : string;
  oldCursor : TCursor;

begin
 //	if (BIB.IdentObj=IPR.IdentObj) and (BIB.IdentObj<>'') then      //si IPR (implantation prévue) ne change pas le code prévu
 //	 BIB.IdentObj := copy(BIB.IdentObj,1,7) + '#'
 //	else
	 if IncCodeImplantation.Checked then
		 ChercheNouveauCode(bib)
	 else
		 BIB.IdentObj := Copy(YearToString (Date),3,2)+BIB.Codeprotocole+BIB.CodeImplantation+BIB.Coderegion+'#';

	BIB.CleAnnee := -StrToInt(BIB.Annee);

	if BIB.Parcelle = 'Essai' Then
		 begin
       BIB.Parcelle :='Essai '+copy (BIB.IdentObj,3,5);
       BIB.identobjParc := bib.identobj;
     end;

	if Entree.ItemIndex = CopierDepuisTOC then
     begin
			 BIB.IdProtocole := TOC.IdRecord;
       BIB.IdRubrique := TOC.IdRubrique;
			 BIB.Rubrique := TOC.Rubrique;
       BIB.IdTypeAcces := TOC.idTypeAcces;
		 end;
	BIB.Cloture := false;
 //**************************************************************************
//                          PARTIE I : SAUVE LA FICHE
//**************************************************************************
	 FEssaiDetecte := Mad.BBIB.Locate ('IdentObj',Bib.identObj,[]);
	 if FessaiDetecte then
	 begin
		 if messageDlg('L''essai : '+ BIB.IdentObj  +' existe déjà et va être RE-créer. ' + SFollowAction,mtConfirmation,[mbYes,MbNo],0)= mrNo then
			exit;
	 end
	else
	 begin
     if messageDlg('L''essai : '+ BIB.IdentObj  +' va être créer. ' + SFollowAction,mtConfirmation,[mbYes,MbNo],0)= mrNo then
		  exit;
   end;

	if not FessaiDetecte then      //si la FICHE n'existe pas
	 begin                                                      	//on la crée
		 BIB.Store;
		 MAD.BIB.IdentObj := BIB.IdentObj;
		 TransactionActive(MAD.BBIB.Transaction);
		 MAD.BBIB.Insert;
		 BIB.TransferToDataset(MAD.BBIB);
		 MAD.BIB.Load;
		 MadLookup.Refresh('bib');
	 end;                                                         //sinon on la laisse inchangée


	 //********************************************************************
   //           PARTIE II : SAUVE DISPOSITIF SI EXISTE
   //********************************************************************

	case Entree.ItemIndex of
	CreerManuellement:
		begin //Création manuelle : on ne recopie QUE CAR
			with CAR do //vérifie validité paramètres entrés manuellement
       if (Lignes * Colonnes * Repetitions * FacteursControles <> 0) then
          begin
            if FEssaiDetecte then
							 EnleveDispositifExistant; //L'objet ESS émet un Popup
						CAR.IdentObj:=BIB.IdentObj;
						CAR.Store;
					end;
			Close;
			Exit;
		end;

  CopierDepuisTOC:
		begin //Créer depuis IPR ou TOC
			if not CreerDapresProtocole.Checked then
				 begin //On veut juste CAR
					 with CAR do //vérifie validité paramètres entrés manuellement
            if (Lignes * Colonnes * Repetitions * FacteursControles <> 0) then
               begin
                 if FEssaiDetecte then
										EnleveDispositifExistant; //L'objet ESS émet un Popup
								 CAR.IdentObj := BIB.IdentObj;
								 CAR.Store;
               end;
            MAD.BBIB.locate('identObj',BIB.IdentObj,[]);
            Close;
            exit;
         end;
      //Copie effective du protocole
			EssaiSource := TCtnDefEssai.create(Self);
			if IPR.IdentObj <> '' then
				 begin
					 CopieCodeIPR := IPR.IdentObj;
					 EssaiSource.IdentObj := CopieCodeIPR;
           EssaiSource.Load;
         end;
      if not EssaiSource.DispositifExiste(False) then
         begin //pas de dispositif ds IPR=>On se reporte sur TOC
           EssaiSource.ClearAllContent;
           EssaiSource.Identobj:=TOC.IdentObj; //Code protocole
           EssaiSource.Load;
           if not EssaiSource.DispositifExiste(False) then
              begin //Pas de dispositif non plus dans TOC
                ShowMessage(SGenereFicheSeule);
                EssaiSource.free;
                Essaisource := nil;
                MAD.BBIB.locate('identObj',BIB.IdentObj,[]);
                close;
                Exit;
              end
            else
              CopieCodeIpr:=TOC.IdentObj;
         end;
      EssaiSource.free;
      EssaiSource := nil;
			//MAD.ESS=Dispositif attribué à l'essai que l'on est en train de créer
      MAD.Ess.IdentObj := BIB.IdentObj; //essai-Cible (Ctnobjet BIB sur la fiche)
			MAD.ESS.RecopieDispositif (CopieCodeIpr,RealiserPermutation.checked,TMadloginHector(MadLogin).sauveDetailDispositif); //direct à partir d'un code
      MAD.ESS.StoreAll (TMadloginHector(MadLogin).sauveDetailDispositif,false);//sauve TOUT ds la base
			MAD.BBIB.locate('identObj',BIB.IdentObj,[]); //Reloade le mad.ESS
      Close; //fini
    end;

  CopierDepuisBIB:
    begin //Copie Depuis un autre essai
			if (Trim(CAR.Identobj)<>'') then
         begin
					 CopieCodeBIB := Car.IdentObj;
           Mad.Ess.IdentObj := BIB.IdentObj;
					 Mad.Ess.RecopieDispositif (CopieCodeBIB,Permute.checked,TMadloginHector(MadLogin).sauveDetailDispositif); //direct à partir d'un code
					 oldCursor := Screen.Cursor;
					 Screen.Cursor := crHourglass;
           try
					   MAD.Ess.StoreAll (TMadloginHector(MadLogin).sauveDetailDispositif,false);//sauve TOUT ds la base
           finally
             Screen.Cursor:=oldCursor;
           end;
					 Close; //fini
         end
       else
         Close;  //ne fait rien si CAR pas valable
    end;//
  end;//Fin du Case..OF
end;

procedure TExpertBIB.EnleveDispositifExistant;
begin
	MAD.Ess.IdentObj := BIB.IdentObj;
	MAD.Ess.Suppress;
	MAD.Ess.IdentObj := BIB.IdentObj;
end;


procedure TExpertBIB.ExpertManager1LastPage(Sender: TObject);
begin
  inherited;
	Btn_OK.Enabled := True;
	Btn_Neste.Enabled := False;
end;


procedure TExpertBIB.ExpertManager1Change(Sender: TObject);
begin
	inherited;
  if ExpertManaGer1.Etape <>0 then
	Etape.Caption:='Etape '+IntTostr (ExpertManager1.Etape)+ '/3' else
	Etape.Caption:='Départ';
	if Expertmanager1.PageControl.ActivePage.Pageindex <> 2 then EXIT;
end;


procedure TExpertBIB.ExpertManager1Next(Sender: TObject);
begin
  inherited;
	if PC.ActivePage = TSParametresEssai then
     begin
			 MADTemp.BIBTmp.Active := False;
			 MADTemp.BIBTmp.SelectSQL.Text := Mad.BBIB.SelectSQL.Text;
			 MADTemp.BIBTmp.Active := TRUE;
		 end;
	Update;
end;


procedure TExpertBIB.ExpertManager1BeforeNext(Sender: TObject);
begin
  inherited;
	if (ExpertManager1.PageControl.ActivePage = TSParametres) and
     (not Assigned (MADTemp)) then
     begin
       MADTemp := TMADTemp.Create(self);
			 BoxCopyEss.ListSource := MADTemp.SBIBTemp;
     end;
end;

end.
