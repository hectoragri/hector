{ 11/07/2010 19:35:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/10/2007 17:35:07 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2007 15:05:17 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 11/06/2007 18:48:26 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 08/06/2007 19:15:47 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 22/04/2004 18:58:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 19/05/2003 11:16:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 16/04/2003 14:18:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UsaisieObsForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  Ctngrids, Buttons, HeCtn, ObjetsBlocDefEssai,CtnsysTools,
  IniManager,ObjetsEssaiLib,umessagesdialogs, DictiosCtrls{, MinModal};

type
  TSaisieObsForm = class(TADetSimple)
    GrSaisie: TCtnStringGrid;
    PanelOrdreAffichage: TPanel;
    dicOrdreAffichage: TDicComboBox;
    dicDebutAffichage: TDicComboBox;
    btnHistogramme: TToolButton;
    edtTypeConsolidation: TDBDicComboBox;
    chkVoirToutesParcelles: TCheckBox;
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure GrSaisieGetEditText(Sender: TObject; ACol, ARow: Integer; var Value: String);
    procedure FormShow(Sender: TObject);
    procedure GrSaisieSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure dicDebutAffichageChange(Sender: TObject);
  Protected
    function GetModified : boolean; override;
  private
    FModified : boolean;
    FTTD:TListeDonParcelle;
    FEssai:TCtnDefEssai;
    Procedure SetEssai (Value:TCtnDefEssai);
    Procedure AfficheLabel (col,lig : integer);
    Procedure StringGridToTTD;
    function GetTTD : TListeDonParcelle;
 public
    { Déclarations publiques}
   DonneeEnCours : integer;
   Procedure FromObject;
   Property Essai : TCtnDefEssai Read FEssai Write SetEssai;
   property TTD : TListeDonParcelle read GetTTD;
 end;



implementation

{$R *.DFM}

uses
  UMessages,Constantes;

procedure TSaisieObsForm.ToolButton1Click(Sender: TObject);
begin
  inherited;
  SendMessage(GrSaisie.handle,WM_CUT,0,0);
end;

procedure TSaisieObsForm.ToolButton2Click(Sender: TObject);
begin
  inherited;
  SendMessage(GrSaisie.handle,WM_COPY,0,0);
end;

procedure TSaisieObsForm.ToolButton3Click(Sender: TObject);
begin
  inherited;
  SendMessage(GrSaisie.handle,WM_PASTE,0,0);
end;

procedure TSaisieObsForm.NOClick(Sender: TObject);
begin
  if not Essai.Cloture then
     begin
       If modified then
          Begin
            if messageDlg(SSaveChanges,MtConfirmation,[mbYes,MbNo],0)=MrYes then
               exit;
          end;
     end;
  SendMessage (TForm (Owner).Handle,wm_CloseSaisieObsForm,0,0);
end;

procedure TSaisieObsForm.OKClick(Sender: TObject);
begin
  inherited;
  if (not Essai.Cloture) and (not Essai.Donnees[DonneeEnCours].LectureSeule) then
     begin
       StringGridTOTTD;//Passe de la grille à l'objet TTD
       // Calcul Consolidation
       if (Assigned(Essai)) and (DonneeEnCours > 0) then
          with Essai do
          begin
            StockageObsDonnee.Observations[Donnees[DonneeEnCours].IdRecord].CopyFrom (TTD);
            // formule : VA
            ConsolideMesuresDonnee (DonneeEnCours,DonneeEnCours);
          end;
     end;
  SendMessage (TForm (Owner).Handle,wm_CloseSaisieObsForm,0,0);
end;

procedure TSaisieObsForm.FormDestroy(Sender: TObject);
begin
  inherited;
  if Assigned (fttd) then
     fttd.free;
end;

procedure TSaisieObsForm.SetEssai(Value: TCtnDefEssai);
begin
  FEssai:=value;
   //dimensions grille : Cf FromFile et fromObject
end;

//affiche l'en-tête selon la donnée sélectionnée
procedure TSaisieObsForm.AfficheLabel (col,lig : integer);
begin
  if Not Assigned(Essai) then exit;
  If DonneeEnCours = 0 then exit;
  with Essai.Donnees [DonneeEnCours] do
    indic.Caption := 'L'+IntToStr(lig)+' C'+IntToStr(Col)
    +'  '+IdentObj+'-'
    +IntToStr (InternalCleDon)+' - '
    + LibelleDonnee
    + ' réalisé le '+DateToStr(DateRealisation);
end;

procedure TSaisieObsForm.StringGridToTTD; //Grille(aCol,alig)~NUME=lig,KDON=Col
var  //but remettre les valeurs de la grille vers leTlisteDonParcelle(lig,Col)
  k,l:integer;
  st:string;

begin
  if not Assigned(FTTD) then exit;
  for K := 1 to FTTD.Count do
   begin
     FTTD.Parcelle [k] := grSaisie.cells [0,k-1];
     for l := 1 to Grsaisie.Colcount-1 do
     Begin
       St := grSaisie.cells[l,k-1];
       try
         if st ='' then
            FTTD.Valeur [K,l] := 0
         else
           FTTD.Valeur [K,l] := StrToFloat(St);
       except
         FTTD.Valeur [K,l] := 0;
       end;
     end;
   end;
end;

procedure TSaisieObsForm.GrSaisieGetEditText(Sender: TObject; ACol, ARow: Integer; var Value: String);
begin
  inherited;
  FModified:=True;
end;

function TSaisieObsForm.GetTTD : TListeDonParcelle;
var
  ncols,Nligs:integer;

begin
  Result := nil;
  if not Assigned(Essai) then exit;
  If not Assigned(FTTD) Then
     begin
       with Essai do
       begin
         nligs:= (NombreLignes*NombreColonnes);
         ncols:=10;
         end;

       FTTD:= TListeDonParcelle.Create (nligs,Ncols);
     end;
  Result := FTTD;
end;

//---------Chargement depuis l'objet
procedure TSaisieObsForm.FromObject;
var
  k,l:integer;
  ncols,Nligs:integer;

begin
  If not Assigned(Essai) then exit;
  with Essai do
  begin
    nligs:= (NombreLignes*NombreColonnes);
    ncols := MAXColonnesGrilleSaisie;
    GrSaisie.Rowcount:=Nligs;
    GrSaisie.colCount:=Ncols;
    GrSaisie.FixedCols := 1;
    if DonneeEnCours = 0 then exit;
    with GrSaisie,Essai.Donnees[DonneeEnCours] do
    begin
      Decimals := DecSaisie;
      MaxValue := ValMax;
      MinValue := 0;
    end;

     //------------
    for k:=1 To FTTD.Count Do
    begin
      grSaisie.cells[0,k-1] := FTTD.Parcelle [k];
      for l := 1 to Grsaisie.Colcount do
      begin
        grSaisie.cells [l,k-1] := Valeurform (grSaisie.Decimals,FTTD.Valeur [K,l]);
      end;
    end;
  end;
end;

procedure TSaisieObsForm.FormShow(Sender: TObject);
begin
  inherited;
   //Vérifie état des btns;
  OK.enabled := True;
  NO.enabled := True;
  AfficheLabel(1,1);
  if Essai.Cloture then
     IniManager.SetReadOnly (true)
   else
     IniManager.SetReadOnly (false);
  SkRiv.Visible := false;
end;

function TSaisieObsForm.GetModified : boolean;
begin
  Result := FModified;
end;

procedure TSaisieObsForm.GrSaisieSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  inherited;
  AfficheLabel(ACol,ARow+1);
end;

procedure TSaisieObsForm.dicDebutAffichageChange(Sender: TObject);
begin
  inherited;
//

end;

end.
