{ 03/10/2016 22:49:59 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 14/11/2012 09:22:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 20/11/2011 16:35:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/07/2010 19:34:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 12/08/2008 18:15:26 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/10/2003 11:08:56 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/09/2003 17:44:59 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 16/04/2003 14:18:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UsaisieForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  Ctngrids, Buttons, HeCtn, ObjetsBlocDefEssai,CtnsysTools,
  IniManager,ObjetsEssaiLib,umessagesdialogs, DictiosCtrls;

type
  TSaisieForm = class(TADetSimple)
    GrSaisie: TCtnStringGrid;
    PanelOrdreAffichage: TPanel;
    dicOrdreAffichage: TDicComboBox;
    dicDebutAffichage: TDicComboBox;
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure GrSaisieGetEditText(Sender: TObject; ACol, ARow: Integer; var Value: String);
    procedure FormShow(Sender: TObject);
    procedure GrSaisieKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GrSaisieMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure GrSaisieKeyPress(Sender: TObject; var Key: Char);
    procedure dicOrdreAffichageChange(Sender: TObject);
  Protected
    function GetModified : boolean; override;
  private
    FModified : boolean;
    FTTD:TListeDonParcelle;
    FEssai:TCtnDefEssai;
    Procedure SetEssai (Value:TCtnDefEssai);
    Procedure AfficheLabel;
    Procedure StringGridToTTD;
    function DonneesModifiables : boolean;
 public
    { Déclarations publiques}
    Procedure Fromfile(Filename:string; TypeFichier : integer);
    Procedure FromStrings(AStrings:TStringList; TypeFichier : integer);
    Procedure FromObject (ordreParcelle : tOrdreParcelle);
    Property Essai : TCtnDefEssai Read FEssai Write SetEssai;
 end;



implementation

{$R *.DFM}

uses
  Constantes,UMessages;


function TSaisieForm.DonneesModifiables : boolean;
var
  don : longint;
  isel : integer;

begin
  Result := false;
  if not Essai.Cloture then
     begin
       for ISEL := 1 to Essai.Donnees.SelectionCount do
       begin
         don := Essai.Donnees.GetSelOrdre(isel); //Commence à 1
         if don = 0 then exit;
            if not Essai.Donnees [don].LectureSeule then
               begin
                 Result := true;
                 exit;
               end;
       end;
     end;
end;

procedure TSaisieForm.ToolButton1Click(Sender: TObject);
begin
  inherited;
  SendMessage(GrSaisie.handle,WM_CUT,0,0);
  FModified := true;
end;

procedure TSaisieForm.ToolButton2Click(Sender: TObject);
begin
  inherited;
  SendMessage(GrSaisie.handle,WM_COPY,0,0);
end;

procedure TSaisieForm.ToolButton3Click(Sender: TObject);
begin
  inherited;
  SendMessage(GrSaisie.handle,WM_PASTE,0,0);
  FModified := true;
end;

procedure TSaisieForm.NOClick(Sender: TObject);
var
  don : longint;
  isel : integer;

begin
  if not Essai.Cloture then
     begin
       if Modified and DonneesModifiables then
          begin
            if messageDlg(SSaveChanges,MtConfirmation,[mbYes,MbNo],0)=MrYes then
               begin
                 OKClick(Sender);
                 exit;
               end;
          end;
     end;
  SendMessage (TForm (Owner).Handle,wm_CloseSaisieForm,0,0);
end;

procedure TSaisieForm.SetEssai(Value: TCtnDefEssai);
begin
  FEssai:=value;
   //dimensions grille : Cf FromFile et fromObject
end;

procedure TSaisieForm.OKClick(Sender: TObject);
begin
  inherited;
  if not Essai.Cloture then
     begin
       if Modified and DonneesModifiables then
          begin
            StringGridTOTTD;//Passe de la grille à l'objet TTD
            if Assigned (Essai) then
               with Essai do
               begin
                 SauveTableSaisie(FTTD);
               end;
          end;
     end;
  SendMessage (TForm (Owner).Handle,wm_CloseSaisieForm,0,0);
end;

procedure TSaisieForm.FormDestroy(Sender: TObject);
begin
  inherited;
  if Assigned (fttd) then
     fttd.free;
end;

//affiche l'en-tête selon la donnée sélectionnée
procedure TSaisieForm.AfficheLabel;
var
  Don:Integer;

begin
  if not assigned(Essai) then exit;
  don := Essai.Donnees.GetSelOrdre(Grsaisie.Col); //Commence à 1
  if don = 0 then exit;
  with Essai.Donnees [Don] do
  begin
    grSaisie.ReadOnly := LectureSeule;
    indic.Caption:= IdentObj+'-'
    +IntToStr (InternalCleDon)+' - '
    + LibelleDonnee
    + ' réalisé le '+DateToStr(DateRealisation);
  end;

end;

procedure TSaisieForm.StringGridToTTD; //Grille(aCol,alig)~NUME=lig,KDON=Col
var  //but remettre les valeurs de la grille vers leTlisteDonParcelle(lig,Col)
  k,l:integer;
  st:string;

begin
  if not Assigned(FTTD) Then exit;
  for K := 1 to FTTD.Count do
   begin
     FTTD.Parcelle [k] := grSaisie.cells [0,k-1];
     for l := 1 to Grsaisie.Colcount-1 do
     begin
       St := grSaisie.cells[l,k-1];
       if St = '' then
          St := '0';
       try
         FTTD.Valeur [K,l] := StrToFloat(St);
       except
         FTTD.Valeur [K,l] := 0;
       end;
     end;
   end;
end;

procedure TSaisieForm.GrSaisieGetEditText(Sender: TObject; ACol, ARow: Integer; var Value: String);
var
  KDon : integer;

begin
  inherited;
  FModified := true;

  KDON := Essai.Donnees.GetSelOrdre(ACol);
  if kdon = 0 then
     begin
       with TNumericInplaceEdit (GrSaisie.InplaceEditor) do
       begin
         Decimals := 0;
       end;
       exit;
     end;
  with TNumericInplaceEdit (GrSaisie.InplaceEditor),Essai.Donnees[Kdon] do
  begin
    Decimals := DecSaisie;
    MaxValue := ValMax;
    MinValue := 0;
  end;
end;


//---------Chargement depuis un fichier (Demandé de RECEPDON)
procedure TSaisieForm.Fromfile(Filename: string; TypeFichier : integer);
var
  ncols,Nligs:integer;

begin //Le TTD se crée en interne?
  if not Assigned(Essai) then exit;
  with Essai do
  begin
    nligs:= 4*(NombreLignes*NombreColonnes);
    ncols := Donnees.SelectionCount+1; //nb données sélectionnées+N° parcle
    if not Assigned(FTTD) then
       begin
         FTTD:= TListeDonParcelle.create (nligs,Ncols);
         ImporteDonnees (FileName,TypeFichier,FTTD); //directement
       end;
  end;
  FromObject(opnone);
  fModified := true;
end;

Procedure TSaisieForm.FromStrings(AStrings:TStringList; TypeFichier : integer);
var
  ncols,Nligs:integer;

begin //Le TTD se crée en interne?
  if not Assigned(Essai) then exit;
  with Essai do
  begin
    nligs:= 4*(NombreLignes*NombreColonnes);
    ncols := Donnees.SelectionCount+1; //nb données sélectionnées+N° parcle
    if not Assigned(FTTD) then
       begin
         FTTD:= TListeDonParcelle.create (nligs,Ncols);
         ImporteDonnees (AStrings,TypeFichier,FTTD); //directement
       end;
  end;
  FromObject(opNone);
  fModified := true;
end;

//---------Chargement depuis l'objet
procedure TSaisieForm.FromObject (ordreParcelle : tOrdreParcelle);
var
  k,l:integer;
  ncols,Nligs:integer;
  KDON:Byte;
  d:integer;

begin
  if not Assigned(Essai) then exit;
  with Essai do                         
  begin
    nligs:= MAXColonnesGrilleSaisie*(NombreLignes*NombreColonnes);
    ncols:=Donnees.SelectionCount+1; //nb données sélectionnées+N° parcle
    GrSaisie.Rowcount:=Nligs;
    GrSaisie.colCount:=Ncols;
    GrSaisie.MinValue := 0;
    GrSaisie.decimals := 2;//ou decimale???
    GrSaisie.MaxValue := 1000;//???
    //------------
    if not Assigned(FTTD) then
       begin
         FTTD:= TListeDonParcelle.create (nligs,Ncols);
         ChargeTableSaisie (FTTD,OrdreParcelle);//Input ds fttd
       end;
     //------------
    for k:=1 to FTTD.Count do
    begin
      grSaisie.cells[0,k-1]:=FTTD.Parcelle [k];
      for l := 1 to Grsaisie.Colcount do
      begin
        KDON:= Donnees.GetSelOrdre(l);
        if kdon=0 then continue;
        d := Donnees[Kdon].DecSaisie; //nb de decimales
        grSaisie.cells [l,k-1] := Valeurform(d,FTTD.Valeur [K,l]);
      end;
    end;
  end;
//  self.FModified := true;
end;

procedure TSaisieForm.FormShow(Sender: TObject);
begin
  inherited;
   //Vérifie état des btns;
  OK.enabled:= DonneesModifiables;
  NO.enabled:=True;

  if not DonneesModifiables then
     IniManager.SetReadOnly (true)
   else
     IniManager.SetReadOnly (false);
  SkRiv.Visible := false;
  dicOrdreAffichage.ItemID := IDOrdreASHorizontal;
  grSaisie.SetFocus;
end;

procedure TSaisieForm.GrSaisieKeyUp(Sender: TObject; var Key: Word;Shift: TShiftState);
begin
  Inherited;
  AfficheLabel;
end;

procedure TSaisieForm.GrSaisieMouseUp(Sender: TObject;Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Inherited;
  AfficheLabel;
end;

function TSaisieForm.GetModified : boolean;
begin
  Result := FModified;
end;

procedure TSaisieForm.FormCreate(Sender: TObject);
begin
  inherited;
  FModified := false;
end;

procedure TSaisieForm.GrSaisieKeyPress(Sender: TObject; var Key: Char);
begin
  case (Char(Key)) of
    ^V,
    ^X : if not DonneesModifiables then exit;
  end;
  inherited;
  case (Char(Key)) of
    ^V : fModified := true;
    ^X : fModified := true;
    ^C : ;
    ^A : ;
    ^Z : fModified := true;
  end;
end;

procedure TSaisieForm.dicOrdreAffichageChange(Sender: TObject);
begin
  inherited;
// Change l'ordre d'affichage du tableau



end;

end.
