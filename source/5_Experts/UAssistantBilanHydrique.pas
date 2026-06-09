unit UAssistantBilanHydrique;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAAssistant, IniManager, JvWizard, JvWizardRouteMapNodes,
  JvExControls, JvComponent, Grids, dbgridsVert, dbGridVertPlus, StdCtrls,
  ExtCtrls, ComCtrls, DBDateTime, Spin, DictiosCtrls;

type
  TAssistantBilanHydrique = class(TAssistant)
    JvWizardInteriorPage1: TJvWizardInteriorPage;
    JvWizardInteriorPage2: TJvWizardInteriorPage;
    JvWizardInteriorPage3: TJvWizardInteriorPage;
    JvWizardInteriorPage4: TJvWizardInteriorPage;
    JvWizardInteriorPage5: TJvWizardInteriorPage;
    JvWizardInteriorPage6: TJvWizardInteriorPage;
    JvWizardInteriorPage7: TJvWizardInteriorPage;
    JvWizardInteriorPage9: TJvWizardInteriorPage;
    DBCGVAdresse: TDBControlGridVert;
    EdtNomParcelle: TLabeledEdit;
    dtpDebutAffichage: TDBDateTimePicker;
    Label2: TLabel;
    Label4: TLabel;
    dtpFinAffichage: TDBDateTimePicker;
    Label3: TLabel;
    edtRU: TSpinEdit;
    DBGridDvptBetterave: TDBControlGridVert;
    dcbStationPluvio: TDicComboBox;
    Label7: TLabel;
    Label6: TLabel;
    dcbStationETP: TDicComboBox;
    procedure FormShow(Sender: TObject);
    procedure WizardActivePageChanged(Sender: TObject);
    procedure DBCGVAdresseRowExit(Sender: TObject);
    procedure EdtNomParcelleKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dtpDebutAffichageChange(Sender: TObject);
    procedure dtpFinAffichageChange(Sender: TObject);
    procedure edtRUKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dcbStationPluvioChange(Sender: TObject);
    procedure dcbStationETPChange(Sender: TObject);
    procedure WizardFinishButtonClick(Sender: TObject);
  private
    { Déclarations privées }
    OkNom : Boolean;
    OKMail : Boolean;
    OkNomparcelle : Boolean;
    OKRU : Boolean;
    OKStade : Boolean;
    OKStationPluvio : Boolean;
    OKStationEvapo : Boolean;
    OkDateAffichage : Boolean;
    Function OkPageInfoUtilisateur : boolean;
    Function OkPageNomBilan : boolean;
    Function OkPageDateAffichage : boolean;
    Function OkPageRu : boolean;
    Function OkPageStadeBetterave : boolean;
    Function OkPageStationMeteo : boolean;
    Function OkPage : boolean;
  public
    { Déclarations publiques }
  end;

var
  AssistantBilanHydrique: TAssistantBilanHydrique;

implementation

uses MadBilanHydrique, constantesEF, dateUtils;

{$R *.dfm}

procedure TAssistantBilanHydrique.FormShow(Sender: TObject);
begin
  inherited;
  // initialisation des booleans à false
  OkNom := True;
  OKMail := False;
  if not MadBh.DSCtnAdr.CtnObject.LoadResult then
     MadBh.LoadAdresseFromFile;
  if (MadBh.DSCtnAdr.FieldByName('Nom').AsString <> '') then
      OkNom := true;
  if (MadBh.DSCtnAdr.FieldByName('Email').AsString <> '') then
     OKMail := true;
  if okNom and OkMail then
     begin
       // ExpertManager.DeleteSelection([0,1]);
       // ExpertManager.FirstPage;
       // ActiveNouvellePage;
     end;

  OkNomparcelle := False;
  OKRU := True;
  OKStade := True; // saisie optionnelle
  OKStationPluvio := False;
  OKStationEvapo := False;
end;

Function TAssistantBilanHydrique.OkPageInfoUtilisateur : boolean;
begin
  result := (OKMail and OkNom)
end;

Function TAssistantBilanHydrique.OkPageNomBilan : boolean;
begin
  Result := (OkNomparcelle)
end;

Function TAssistantBilanHydrique.OkPageDateAffichage : boolean;
begin
  if (dtpDebutAffichage.Date < dtpFinAffichage.Date) then
    result := true
  else
    result := false;
end;

Function TAssistantBilanHydrique.OkPageRu : boolean;
begin
  Result := (OKRU)
end;

Function TAssistantBilanHydrique.OkPageStadeBetterave : boolean;
begin
  Result := (OKStade)
end;

Function TAssistantBilanHydrique.OkPageStationMeteo : boolean;
begin
  Result := (OKStationPluvio AND OKStationEvapo)
end;

Function TAssistantBilanHydrique.OkPage : boolean;
begin
  // Renvoie true si toutes les informations dans les pages sont complétées
  result := (OkPageInfoUtilisateur AND OkPageNomBilan AND OkPageDateAffichage AND OkPageRu AND OkPageStadeBetterave AND OkPageStationMeteo);
end;

procedure TAssistantBilanHydrique.WizardActivePageChanged(Sender: TObject);
begin
  inherited;
  // Toutes les étapes sont validées
  wizard.ActivePage.EnableButton(bkFinish, OkPage);  
end;

procedure TAssistantBilanHydrique.DBCGVAdresseRowExit(Sender: TObject);
begin
  inherited;
  // vérification champs obligatoires Nom et email
  If (MadBh.DSCtnAdr.FieldByName('Nom').AsString <> '') then
    begin
      OkNom := true;
      If (MadBh.DSCtnAdr.FieldByName('Email').AsString <> '') then
        OKMail := true
    end
  else
    OkNom := False;
    
  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageInfoUtilisateur;
  wizard.ActivePage.EnableButton(bkNext, OkPageInfoUtilisateur);

end;

procedure TAssistantBilanHydrique.EdtNomParcelleKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  // Nom parcelle
  If (edtNomParcelle.Text <> '') then
    // Obligation de saisir un nom de la parcelle
    // différent de ceux déjà saisits
    begin
      if ( MadBh.AutoriseAjoutItemBilan(edtNomParcelle.Text) ) then
        OkNomparcelle := True
      else
        begin
          // MessageDlg(stNomParcelleImpossible, mtWarning, [mbYes], 0);
          OkNomparcelle := False
        end
    end
  else
    OkNomparcelle := False;

  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageNomBilan;
  wizard.ActivePage.EnableButton(bkNext, OkPageNomBilan);
end;

procedure TAssistantBilanHydrique.dtpDebutAffichageChange(Sender: TObject);
begin
  inherited;
  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageDateAffichage;
  wizard.ActivePage.EnableButton(bkNext, OkPageDateAffichage);
end;

procedure TAssistantBilanHydrique.dtpFinAffichageChange(Sender: TObject);
begin
  inherited;
  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageDateAffichage;
  wizard.ActivePage.EnableButton(bkNext, OkPageDateAffichage);
end;

// stades de la betterave / optionel

procedure TAssistantBilanHydrique.edtRUKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  // reserve utile
  If (edtRU.Value <> 0) then
    OkRU := True
  else
    OkRU := False;

  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageRu;
  wizard.ActivePage.EnableButton(bkNext, OkPageRu);

end;

procedure TAssistantBilanHydrique.dcbStationPluvioChange(Sender: TObject);
begin
  inherited;
  // Synchronisation des deux listes si pas de valeur ...
  if ( (dcbStationPluvio.Text <> '') and (dcbStationETP.ItemID = 0) ) then
      begin
        // pb la valeur n'est pas affectée ...
        // METHODE SetItemID DANS DICTIOScTRLS
        dcbStationETP.ItemID := dcbStationPluvio.ItemID;
        // dcbStationETP.OnClick(nil);
      end;

  // synchro
  If (dcbStationPluvio.Text <> '') then
    OKStationPluvio := True
  else
    OKStationPluvio := False;

  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageStationMeteo;
  wizard.ActivePage.EnableButton(bkNext, OkPageStationMeteo);
end;

procedure TAssistantBilanHydrique.dcbStationETPChange(Sender: TObject);
begin
  inherited;
  If (dcbStationETP.Text <> '') then
    OKStationEvapo := True
  else
    OKStationEvapo := False;

  // Etat du bouton Suivant
  // wizard.ButtonNext := OkPageStationMeteo;
  wizard.ActivePage.EnableButton(bkNext, OkPageStationMeteo);
end;

procedure TAssistantBilanHydrique.WizardFinishButtonClick(Sender: TObject);
begin
  inherited;
// validation
 // paramètres du bilan hydrique par défaut
 // pas de tours d'eau
 MadBh.MCtnIRR.ClearContent;
 // Précipitation automatiques
 MAdBH.ObjBilanHydrique.PrecipitationReleveEtStation := False;
 MAdBH.ObjBilanHydrique.PrecipitationAuto := True;
 // Evapo automatique
 MAdBH.ObjBilanHydrique.ETPReleveEtStation := False;
 MAdBH.ObjBilanHydrique.ETPAuto := True;
end;

end.
