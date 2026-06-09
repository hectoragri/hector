{ 15/03/2004 18:24:51 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in   }
unit uExpertMelange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard,
  ExtCtrls, CtnHecPro50Lib, HeCtn, DB, Grids, dbgridsVert, dbGridVertPlus,
  StdCtrls, DragDropListBox, DictiosCtrls, ExpertManager, Mask, JvToolEdit,
  DBCtnFilenameEdit, JvRichEdit, JvDialogs, JvProgressBar, FIBDatabase,
//  FIBTables,
  FIBDataSet, JvCheckBox, JvGroupBox, JvLabel, JvExComCtrls,
  JvExStdCtrls, JvExControls, JvComponent, Informations;

type
  TExpertMelange = class(TAexpert)
    GR: TDBControlGridVert;
    MEL: TCtnMelanges_phyto;
    setMEL: TCtnDataSet;
    SMEL: TDataSource;
    CtnListPRO: TCtnObjectList;
    PRO: TCtnHECPRO50;
    SetPRO: TCtnDataSet;
    SPRO: TDataSource;
    TS_ChoixProduit: TTabSheet;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    BtnRightOne: TSpeedButton;
    btnRightAll: TSpeedButton;
    BtnLeftAll: TSpeedButton;
    BtnLeftOne: TSpeedButton;
    lbSelection: TDragDropListBox;
    PanelSource: TPanel;
    dicSource: TDicListBox;
    edtDicApplication: TDicComboBox;
    TS_MenuPrincipal: TTabSheet;
    ExpertManager1: TExpertManager;
    Etape: TLabel;
    Panel7: TPanel;
    Entree: TRadioGroup;
    TS_SelectionFichier: TTabSheet;
    TS_Validation: TTabSheet;
    TS_SimulationImportation: TTabSheet;
    Label2: TLabel;
    Button2: TButton;
    Panel6: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    reValidation: TJvRichEdit;
    JvOpenDialog1: TJvOpenDialog;
    Panel10: TPanel;
    TS_ApplicationImportation: TTabSheet;
    pbValidation: TJvProgressBar;
    FIBDataSet1: TFIBDataSet;
    HectorBaseConnected: TFIBDatabase;
    FIBTransaction1: TFIBTransaction;
    Panel11: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    TS_SelectionValidation: TTabSheet;
    Panel12: TPanel;
    JvGroupBox1: TJvGroupBox;
    JvLabel1: TJvLabel;
    cbVerificationAmm: TJvCheckBox;
    cbVerificationAmmNomProduit: TJvCheckBox;
    cbVerificationProduitReference: TJvCheckBox;
    rePreparationImportation: TJvRichEdit;
    pbPreparationImportation: TJvProgressBar;
    Panel13: TPanel;
    GroupBox1: TGroupBox;
    cbApplicationDoses: TCheckBox;
    cbApplicationCreation: TCheckBox;
    JvLabel2: TJvLabel;
    TS_pageFin: TTabSheet;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    bllPremiereLigne: TLabel;
    lblDerniereLigne: TLabel;
    edIDFICHE: TEdit;
    edDerniereLigne: TEdit;
    GroupBox3: TGroupBox;
    edFileName: TEdit;
    btFilename: TButton;
    GroupBox4: TGroupBox;
    lblNomProduit1: TLabel;
    lblNomProduit2: TLabel;
    lblNomProduit3: TLabel;
    lblNomProduit4: TLabel;
    lblNomProduit5: TLabel;
    lblNomProduit6: TLabel;
    edNomProduit6: TEdit;
    edNomProduit5: TEdit;
    edNomProduit4: TEdit;
    edNomProduit3: TEdit;
    edNomProduit2: TEdit;
    edNomProduit1: TEdit;
    lblAMMporduit1: TLabel;
    lblAMMporduit2: TLabel;
    lblAMMporduit3: TLabel;
    lblAMMporduit4: TLabel;
    lblAMMporduit5: TLabel;
    lblAMMporduit6: TLabel;
    edAMMProduit6: TEdit;
    edAMMProduit5: TEdit;
    edAMMProduit4: TEdit;
    edAMMProduit3: TEdit;
    edAMMProduit2: TEdit;
    edAMMProduit1: TEdit;
    lblIDDGAL: TLabel;
    lblStatut: TLabel;
    edIDDGAL: TEdit;
    edPremiereLigne: TEdit;
    lblIdfiche: TLabel;
    edStatut: TEdit;
    edDose1: TEdit;
    edDose2: TEdit;
    edDose3: TEdit;
    edDose4: TEdit;
    edDose5: TEdit;
    edDose6: TEdit;
    lblDose1: TLabel;
    lblDose2: TLabel;
    lblDose3: TLabel;
    lblDose4: TLabel;
    lblDose5: TLabel;
    lblDose6: TLabel;
    cbVerificationStatut: TJvCheckBox;
    TS_Correction_CompteMelange: TTabSheet;
    redtCompteMelange: TRichEdit;
    TS_Correction_SaisieValeur: TTabSheet;
    TS_Correction_Fin: TTabSheet;
    redtCorrectionFin: TRichEdit;
    GroupBox5: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    dcbCorrectionStatut: TDicComboBox;
    dtpCorrectionDatedepot: TDateTimePicker;
    Button1: TButton;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure GRRowExit(Sender: TObject);
    procedure lbSelectionKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ExpertManager1AfterNext(Sender: TObject);
    procedure ExpertManager1Change(Sender: TObject);
    procedure ExpertManager1BeforeNext(Sender: TObject);
    procedure btFilenameClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure TS_Correction_CompteMelangeShow(Sender: TObject);
    procedure TS_Correction_FinShow(Sender: TObject);
    procedure TS_Correction_SaisieValeurShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btn_avbtytClick(Sender: TObject);
  private

    PremiereLigne : Integer;
    DerniereLigne : Integer;

    // parametres de mise en forme :
    colAMMProduit1 : Integer;
    colAMMProduit2 : Integer;
    colAMMProduit3 : Integer;
    colAMMProduit4 : Integer;
    colAMMProduit5 : Integer;
    colAMMProduit6 : Integer;

    colNomProduit1 : Integer;
    colNomProduit2 : Integer;
    colNomProduit3 : Integer;
    colNomProduit4 : Integer;
    colNomProduit5 : Integer;
    colNomProduit6 : Integer;

    ColDoseProduit1 : Integer;
    ColDoseProduit2 : Integer;
    ColDoseProduit3 : Integer;
    ColDoseProduit4 : Integer;
    ColDoseProduit5 : Integer;
    ColDoseProduit6 : Integer;

    ColIDDGAL : Integer;
    ColIDFICHE : Integer;
    ColStatut : Integer;
    
    VerificationAmmSuccess : Boolean;
    VerificationAmmNomProduitSuccess : Boolean;
    VerificationProduitReferenceSuccess : Boolean;

    CompteNombreMelanges : Integer;

    { Déclarations privées }
    procedure ClickLeft(Sender: TObject);
    procedure ClickRight(Sender: TObject);
    procedure DblClickLeft(Sender: TObject);
    procedure DblClickRight(Sender: TObject);
    procedure LeftAllClick(Sender: TObject);
    procedure RightAllClick(Sender: TObject);
    procedure LeftOneClick(Sender: TObject);
    procedure RightOneClick(Sender: TObject);
    procedure DraggingOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure DragDropped(Sender, Source: TObject; X, Y: Integer);
    procedure CanShowNext;
    {ajout EF}
    procedure GetLabelsValues;
  public
    { Déclarations publiques }
    procedure AfficheDebutExpertCorrectionMelanges;
  end;

implementation

uses IdDictios, Dictios, UMADTPR, ctnsystools;

const

  //Options du TRadioGroup "Entree"
  K_InsertionManuelle = 0;
  K_InsertionFichier = 1;
  K_InsertionDGAL = 3;

  //ce qu'on veut voir (Numéros des pages, Ajouter au cas par cas)
  // Insertion d'1 mélange
  Option1 : array[0..3] of integer=(1,2,3,8);
  // Insertion de plusieurs mélanges à partir d'un fichier
  Option2 : array[0..5] of integer=(1,4,5,6,7,8);
  // Insertion fichier DGAL
  Option3 : array[0..5] of integer=(1,4,5,6,7,8);
  // attribution d'une mm valeur à un champ dans plusieurs mélanges
  Option4 : array[0..2] of integer=(10,11,12);

  //Initialisation état du bouton "suite" en entrant sur la page
  val1 : array [0..3] of Boolean =(True,False,False,False);
  val2 : array [0..5] of Boolean =(True,False,True,True,True,True);
  val3 : array [0..5] of Boolean =(True,False,True,True,True,True);
  val4 : array [0..2] of Boolean =(True,True,True);

{$R *.dfm}

procedure TExpertMelange.FormShow(Sender: TObject);
begin
  inherited;

  // Pages employées par l'assistant
  ExpertManager1.SetDefilement(Option1);
  // Etat du bouton suite pour chaque page
  ExpertManager1.SetValidations(Val1);

  lbSelection.OnDragOver := DraggingOver;
  lbSelection.OnDragDrop := DragDropped;

  BtnRightOne.onclick := RightOneClick;
  btnRightAll.onclick := RightAllClick;
  BtnLeftAll.onclick := LeftAllClick;
  BtnLeftOne.onclick := LeftOneClick;
  // Boite de dialogue de confirmation d'abandon
  ConfirmCancel := False;

  VerificationAmmSuccess := false;
  VerificationAmmNomProduitSuccess := false;
  VerificationProduitReferenceSuccess := false;

  // Initialisation des variables correction melanges
  CompteNombreMelanges := 0;
  dtpCorrectionDatedepot.DateTime := DateVide;
end;

procedure TExpertMelange.ClickLeft(Sender: TObject);
var
  I: Integer;
begin
  I := DicSource.ItemIndex;
  BtnRightOne.Enabled := I >= 0;
  CanShowNext;
end;

procedure TExpertMelange.ClickRight(Sender: TObject);
var I: Integer;
begin
  I := lbSelection.ItemIndex;
  BtnLeftOne.Enabled := I >= 0;
  CanShowNext;
end;

procedure TExpertMelange.DblClickLeft(Sender: TObject);
begin
(*
  if NOT (moDblClick in MoveOptions) then
    Exit;
*)
  RightOneClick(NIL);
  CanShowNext;
end;

procedure TExpertMelange.DblClickRight(Sender: TObject);
begin
(*
  if NOT (moDblClick in MoveOptions) then
    Exit;
*)

  LeftOneClick(NIL);
  CanShowNext;
end;

procedure TExpertMelange.LeftOneClick(Sender: TObject);
var
  I: Integer;
  S: string;

begin
(*
  if (NOT (moWithButton in MoveOptions)) and (Sender <> NIL) then
    Exit;
*)
  if (lbSelection.SelCount > 1) then // if MultiSlect=False, SelCount always return -1
     begin
       for i:=lbSelection.Items.Count-1 downto 0 do
        if lbSelection.Selected[i] then
           begin
             S := lbSelection.Items[I];
             lbSelection.Items.delete(i);
           end;
     end
   else
     begin
       I := lbSelection.ItemIndex;
       if I >= 0 then
          begin
            S := lbSelection.Items[I];
            lbSelection.Items.Delete(I);
          end;
     end;
  ClickRight(Self);
end;

procedure TExpertMelange.RightOneClick(Sender: TObject);
var
  I: Integer;
  S: string;

begin
(*
  if (NOT (moWithButton in MoveOptions)) and (Sender <> NIL) then
    Exit;
*)

  if dicSource.SelCount > 1 then // if MultiSlect=False, SelCount always return -1
     begin
       for i:=dicSource.Items.Count-1 downto 0 do
        if dicSource.Selected[i] then
           begin
             S := dicSource.Items[I];
             lbSelection.Items.Add(S);
           end;
     end
   else
     begin
       I := dicSource.ItemIndex;
       if I >= 0 then
          begin
            S := dicSource.Items[I];
            lbSelection.Items.Add(S);
          end;
     end;
  ClickLeft(Self);
end;

procedure TExpertMelange.LeftAllClick(Sender: TObject);
begin
  lbSelection.Items.Clear;
  CanShowNext;
end;

procedure TExpertMelange.RightAllClick(Sender: TObject);
begin
  lbSelection.Items.Clear;
  lbSelection.Items.AddStrings(dicSource.Items);
  CanShowNext;
end;

procedure TExpertMelange.DraggingOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  Accept := False;
  if not (Source is TDicListBox) then exit;

(*
  if (Source = FBrother) and AcceptBrotherItems then
    Accept := True;

  if (Source = Self) and AcceptOwnItems then
    Accept := True;
*)
  Accept := True;
end;

procedure TExpertMelange.DragDropped(Sender, Source: TObject; X, Y: Integer);
var
  I, AtIndex: Integer;

begin
  if not (Source is TDicListBox) then exit;

  AtIndex := (Sender as TListBox).TopIndex + Y div (Sender as TListBox).ItemHeight;
  I := dicSource.ItemIndex;
  if I < 0 then exit;

  if AtIndex >= (Sender as TListBox).Items.Count then
    (Sender as TListBox).Items.Add(dicSource.Items[I]) else
    (Sender as TListBox).Items.Insert(AtIndex, dicSource.Items[I]);
  CanShowNext;
end;

procedure TExpertMelange.CanShowNext;
begin
  if PC.ActivePage = TSParametres then
     begin
       if (MEL.IdFiche <> '') or (MEL.IdDGAL <> '') then
          Btn_Neste.Enabled := true
       else
          Btn_Neste.Enabled := false;
     end
   else
  if PC.ActivePage = TS_ChoixProduit then
     begin
       if lbSelection.Count > 0 then
          Btn_Neste.Enabled := true
       else
          Btn_Neste.Enabled := false;
     end;
end;

procedure TExpertMelange.btn_okClick(Sender: TObject);
begin
  inherited;
  // Action du bouton valider ...


(*
  MEL.IdentObj := Dictios.CreateNewItem (IdDic[diDicMatiereActive],MEL.Identobj,MEL.Nom,'',0,0,0,0);
  MEL.DateCreation := Date;
  MEL.IdObjLoc := 1111;
  MEL.IdTraitement := 1111;

{$ifndef UseBDE}
  if not MADTPR.BMelanges.Transaction.inTransaction then
     MADTPR.BMelanges.Transaction.Active := true;
{$endif}
  //Met l'affichage et le TQuery "AUX" à jour
  MADTPR.BMelanges.Insert;
  setMelanges.TransferToDataset (MADTPR.BMelanges);
  try
    MADTPR.BMelanges.ApplyUpdates;
  except
  end;
{$ifdef UseBDE}
  MADTPR.BMelanges.CommitUpdates;
{$else}
  MADTPR.BMelanges.Transaction.CommitRetaining;
{$endif}
  MEL.Store;
  MADTPR.Melanges.IdentObj := MEL.IdentObj;
  MADTPR.MEL.Load;
*)

// Validation "Application des modifications"
if (Pc.ActivePage = TS_ApplicationImportation) then
  begin
    if ( MessageDlg('Veuillez confirmer l''application des modifications à la base de données : ', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then
    begin
      // Correction des doses
      if (cbApplicationDoses.Checked) then
      begin
        //
        MADTPR.ExecuteScriptSQLCorrectionDose
      end;
      // Creation des nouveaux mélanges
      if (cbApplicationCreation.Checked) then
      begin
        //
        MADTPR.ExecuteScriptSQLCreation
      end;
    end
  end;


// Validation "modification simultanée de plusieurs mélanges"
if (Pc.ActivePage = TS_Correction_Fin) then
  begin
    if ( MessageDlg('Veuillez confirmer l''application des modifications : ', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then
    begin
      // Application des modifications
      MADTPR.CorrigeMelanges(EncodeDate(2005,5,5), 1095523394);
    end
  end;

end;

procedure TExpertMelange.GRRowExit(Sender: TObject);
begin
  inherited;
  CanShowNext;
end;

procedure TExpertMelange.lbSelectionKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_delete then
    LeftOneClick(Sender);
end;

procedure TExpertMelange.ExpertManager1AfterNext(Sender: TObject);
var
  nomfichierReport : string;
begin
  inherited;
  // Action à faire sur la nouvelle page

  if (PC.ActivePage = TS_SelectionFichier) then
    Begin
      // Page saisie nom de fichier
      if (edFileName.Text <> '') then
        btn_neste.Enabled := true
      else
        btn_neste.Enabled := false;
    end
  else
    if (PC.ActivePage = TS_Validation) then
      begin
        // Page affichage test sur le fichier
        reValidation.Text := '';
        reValidation.Lines.Add('Analyse du fichier : ' + edFileName.Text);
        GetLabelsValues;
        if (cbVerificationAmm.Checked OR cbVerificationAmmNomProduit.Checked OR cbVerificationProduitReference.Checked
        OR cbVerificationStatut.Checked) then
          begin
            if (cbVerificationAmm.Checked) then
            begin
              // Vérification Amm des produits :
              If (MADTPR.VerificationAmmProduit(FIBDataSet1, PremiereLigne, DerniereLigne, edFileName.Text,'Filenamereport.csv',
              ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6,
              ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6,
              ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6,
              ColIDDGAL, ColIDFICHE) ) then
              pbValidation.StepIt;

              // Affichage résultat de la vérification
              reValidation.text := reValidation.text + MADTPR.RapportVerification;
              // Force affichage
              reValidation.Update;
              // Etape validée
            end;

            if (cbVerificationAmmNomProduit.Checked) then
            begin
             // Vérification correspondance nom prod / amm
             If (MADTPR.VerificationCorrespondanceNomProduitAmmProduit(FIBDataSet1, PremiereLigne, DerniereLigne, edFileName.Text,'Filenamereport.csv',
             ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6,
             ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6,
              ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6,
              ColIDDGAL, ColIDFICHE) ) then
                pbValidation.StepIt;

             // Affichage résultat de la vérification
             reValidation.text := reValidation.text + MADTPR.RapportVerification;
             // Force affichage
             reValidation.Update;
            end;

            if (cbVerificationProduitReference.Checked) then
            begin
              // Vérification Produits de ref
              If (MADTPR.VerificationProduitReference(FIBDataSet1, PremiereLigne, DerniereLigne, edFileName.Text,'Filenamereport.csv',
              ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6,
              ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6,
              ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6,
              ColIDDGAL, ColIDFICHE) ) then
             pbValidation.StepIt;

             // Affichage résultat vérification
             reValidation.text := reValidation.text + MADTPR.RapportVerification;
             // Force afffichage
             reValidation.Update;
           end;

            if (cbVerificationStatut.Checked) then
            begin
              // Vérification Produits de ref
              If (MADTPR.VerificationStatut(FIBDataSet1, PremiereLigne, DerniereLigne, edFileName.Text,'Filenamereport.csv',
              ColStatut) ) then
                pbValidation.StepIt;

             // Affichage résultat vérification
             reValidation.text := reValidation.text + MADTPR.RapportVerification;
             // Force afffichage
             reValidation.Update;
           end;


           // Fin des vérifications
           pbValidation.Position := pbValidation.Max;

          end
        else
          // Affichage résultat vérifications
          reValidation.lines.Add('Aucune Vérification demandée');

      end
    else
      if (PC.ActivePage = TS_SimulationImportation) then
        begin
          rePreparationImportation.Text := '';
          nomfichierReport := edFileName.Text;
          nomfichierReport := LeftStr(edFileName.Text, length(edFileName.Text)-4) + '_report.csv';

          rePreparationImportation.Lines.Add('Analyse du fichier : ' + edFileName.Text);
          GetLabelsValues;

          {
              // Vérification Produits de ref
              If (MADTPR.InsertionMelanges(FIBDataSet1, PremiereLigne, DerniereLigne, edFileName.Text,nomfichierReport,
              ColAMMProduit1, ColAMMProduit2, ColAMMProduit3, ColAMMProduit4, ColAMMProduit5, ColAMMProduit6,
              ColNomProduit1, ColNomProduit2, ColNomProduit3, ColNomProduit4, ColNomProduit5, ColNomProduit6,
              ColDoseProduit1, ColDoseProduit2, ColDoseProduit3, ColDoseProduit4, ColDoseProduit5, ColDoseProduit6,
              ColIDDGAL, ColIDFICHE) ) then
             pbValidation.StepIt;
          }

          // Affichage résultat vérification
          rePreparationImportation.text := rePreparationImportation.text + MADTPR.RapportImportation;
          // Force afffichage
          rePreparationImportation.Update;

          // Fin des vérifications
          pbPreparationImportation.Position := pbPreparationImportation.Max;

        end;
    
end;

procedure TExpertMelange.GetLabelsValues;
begin
// récupération des valeurs des différent labels

    // lignes utilisées
    PremiereLigne := StrToInt(edPremiereLigne.Text);
    DerniereLigne := StrToInt(edDerniereLigne.Text);

    // correspondances des colonnes
    colNomProduit1 := StrToInt(edNomProduit1.text)-1;
    colNomProduit2 := StrToInt(edNomProduit2.text)-1;
    colNomProduit3 := StrToInt(edNomProduit3.text)-1;
    colNomProduit4 := StrToInt(edNomProduit4.text)-1;
    colNomProduit5 := StrToInt(edNomProduit5.text)-1;
    colNomProduit6 := StrToInt(edNomProduit6.text)-1;

    colAMMProduit1 := StrToInt(edAMMProduit1.text)-1;
    colAMMProduit2 := StrToInt(edAMMProduit2.text)-1;
    colAMMProduit3 := StrToInt(edAMMProduit3.text)-1;
    colAMMProduit4 := StrToInt(edAMMProduit4.text)-1;
    colAMMProduit5 := StrToInt(edAMMProduit5.text)-1;
    colAMMProduit6 := StrToInt(edAMMProduit6.text)-1;

    ColDoseProduit1 := StrToInt(edDose1.text)-1;
    ColDoseProduit2 := StrToInt(edDose2.text)-1;
    ColDoseProduit3 := StrToInt(edDose3.text)-1;
    ColDoseProduit4 := StrToInt(edDose4.text)-1;
    ColDoseProduit5 := StrToInt(edDose5.text)-1;
    ColDoseProduit6 := StrToInt(edDose6.text)-1;

    ColIDDGAL := StrToInt(edIDDGAL.text);
    ColIDFICHE := StrToInt(edIDFICHE.text);
    ColStatut := StrToInt(edStatut.text);

end;

procedure TExpertMelange.ExpertManager1Change(Sender: TObject);
begin
  inherited;

  // Affichage des étapes
  if (ExpertManager1.Etape <> 0) then
    begin
      // pour les pages autres que la page d'accueil
      Etape.Caption := 'Etape '+ IntTostr (ExpertManager1.Etape);
      // Activation du bouton Précédent
      btn_avbtyt.Enabled := true;
    end
  else
    begin
      Etape.Caption := 'Départ';
      // Desactivation du bouton Précédent
      btn_avbtyt.Enabled := false;
    end;

  // Bouton suite géré tout seul

  // Gestion affichage du bouton "Valider"
  If (PC.ActivePage = TS_ApplicationImportation)
    OR ( (PC.ActivePage = TS_Correction_Fin) AND ( (dtpCorrectionDatedepot.DateTime <> Datevide) OR (dcbCorrectionStatut.ItemID  <> 0) ) ) then
    btn_ok.Enabled := true
  else
    btn_ok.Enabled := false;

end;

procedure TExpertMelange.ExpertManager1BeforeNext(Sender: TObject);
begin
  inherited;
  // Quand on est sur la page accueil
  If ( PC.ActivePage = TS_MenuPrincipal ) then
  // on sort de la page de choix
  Begin
    Case Entree.ItemIndex OF
     K_InsertionManuelle:
      Begin
        ExpertManager1.SetDefilement(Option1);
        ExpertManager1.SetValidations(Val1);
{
        PanelCodeTOC.Visible:=TRUE; //Protocole Verrouillé
        Panel7.Visible:=False;
        GrCAR.readOnly:=TRUE;  //Pas possible de changer les params
        Grcar.Color:=ClGray;
        grCar.cursor:=CrNo;
        GrilleCreationManuelle.visible:=False;
        TOC.ClearAllContent;
        Maskedit1.Text:='';
        Maskedit3.text:='';
}
      End;
    K_InsertionFichier:
      Begin
        ExpertManager1.SetDefilement(Option2);
        ExpertManager1.SetValidations(Val2);
{
        PanelCodeTOC.Visible:=False; //Protocole Verrouillé
        Panel7.visible:=TRUE; //Panel Autre Essai
        GrCAR.readOnly:=TRUE;
        Grcar.Color:=ClGray;
        grCar.cursor:=CrNo;
        GrilleCreationManuelle.visible:=True;
}
       End;

    K_InsertionDGAL:
      Begin
        ExpertManager1.SetDefilement(Option3);
        ExpertManager1.SetValidations(Val3);
{
        PanelCodeTOC.Visible:=False; //Protocole Verrouillé
        Panel7.visible:=TRUE; //Panel Autre Essai
        GrCAR.readOnly:=TRUE;
        Grcar.Color:=ClGray;
        grCar.cursor:=CrNo;
        GrilleCreationManuelle.visible:=True;
}
       End

     End
  End
end;

procedure TExpertMelange.btFilenameClick(Sender: TObject);
begin
  inherited;

  if (edFileName.Text <> '') then
    JvOpenDialog1.FileName := edFileName.Text;

  if (JvOpenDialog1.Execute) then
    begin
      edFileName.Text := JvOpenDialog1.FileName
    end;

  if (edFileName.Text <> '') then
    btn_neste.Enabled := True;
end;

procedure TExpertMelange.Button2Click(Sender: TObject);
begin
  inherited;
  btn_neste.Enabled := True;
end;

{ Public }

procedure TExpertMelange.AfficheDebutExpertCorrectionMelanges;
begin
  // Pages employées par l'assistant
  ExpertManager1.SetDefilement(Option4);
  // Etat du bouton suite pour chaque page
  ExpertManager1.SetValidations(Val4);
  // Titres 
  self.Caption := 'Assitant de corrections de valeurs';
  Wizard1.Caption := self.Caption;
end;


procedure TExpertMelange.TS_Correction_CompteMelangeShow(Sender: TObject);
begin
  inherited;

  if (CompteNombreMelanges = 0) then
     CompteNombreMelanges := Madtpr.CompteMelanges;
// comptage du nombre de mélanges sélectionnés ...
  // ne marche pas si l'on a pas balayé complètement les mélanges ...
  // redtCompteMelange.lines.Add ('Nombre de mélanges sur lesquels vont s''appliquer les modifications : ' + inttostr(Madtpr.BMELANGES.RecordCount) );
  redtCompteMelange.Lines.Clear;
  redtCompteMelange.Lines.Add ('Nombre de mélanges sur lesquels vont s''appliquer les modifications : ' + inttostr(CompteNombreMelanges) );
end;

procedure TExpertMelange.TS_Correction_FinShow(Sender: TObject);
begin
  inherited;
  // description des modification
  redtCorrectionFin.Lines.Clear;
  // Ajout des infos

  if ( (dtpCorrectionDatedepot.DateTime <> Datevide ) OR (dcbCorrectionStatut.ItemID  <> 0 ) ) then
    begin
      redtCorrectionFin.Lines.Add('En sélectionnant "validez" vous allez effectuer les modifications suivantes :');
      if (dtpCorrectionDatedepot.DateTime <> Datevide ) then
        redtCorrectionFin.Lines.Add('- Date de dépot : ' + FormatDateTime('dd/mm/yyyy', dtpCorrectionDatedepot.DateTime));
      if (dcbCorrectionStatut.ItemID  <> 0 ) then
        redtCorrectionFin.Lines.Add('- Statut du mélange : "' + dcbCorrectionStatut.Text + '"' );
      if (CompteNombreMelanges = 1) then
        redtCorrectionFin.Lines.Add('Pour 1 mélange')
      else
        redtCorrectionFin.Lines.Add('Pour ' +  inttostr(CompteNombreMelanges) + ' mélanges')
    end
  else
    redtCorrectionFin.Lines.Add('Aucune modification à appliquer ...')
end;

procedure TExpertMelange.TS_Correction_SaisieValeurShow(Sender: TObject);
begin
  inherited;
  // initialisation des champs :
  // dtpCorrectionDatedepot.DateTime := Datevide;

end;

procedure TExpertMelange.Button1Click(Sender: TObject);
begin
  inherited;
  // Mise à zero de la date
  dtpCorrectionDatedepot.DateTime := DateVide;
end;

procedure TExpertMelange.btn_avbtytClick(Sender: TObject);
begin
  inherited;
  // Code herité ne sort pas dans le cas assitant ajouté ???
end;

end.
