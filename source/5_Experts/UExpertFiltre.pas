unit UExpertFiltre;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  CtnDbCtrls, Data.DB, FIBDataSet, pFIBDataSet, DblListBox, HeCtn,
  CtnHecFiltreLib;

type
  TExpertFiltre = class(TAexpert)
    mclauseWhere: TMemo;
    btnTesterValidite: TSpeedButton;
    Label2: TLabel;
    fbUtilisateur: TpFIBDataSet;
    sUtilisateur: TDataSource;
    ChoixUtilisateurs: TDoubleListBox;
    fbTesteur: TpFIBDataSet;
    CtnHecFiltre1: TCtnHecFiltre;
    eNomFiltre: TEdit;
    Label1: TLabel;
    btnAide: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnTesterValiditeClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure eNomFiltreChange(Sender: TObject);
    procedure ChoixUtilisateursRightChange(Sender: TObject);
    procedure btnAideClick(Sender: TObject);
  private
    procedure remplitListeCandidats;
    function filtreValide: string;
    { Déclarations privées }
  public
    { Déclarations publiques }
     procedure setUser(utilisateur,idUtilisateur:string);
  end;

var
  ExpertFiltre: TExpertFiltre;

implementation
uses
  uMADFiltre,CtnConsts,CtnDbTools,umadloginhector,
  CtnSysTools,Constantes ;

{$R *.dfm}

Procedure TExpertFiltre.remplitListeCandidats;
var
  aux:string;
  i:integer;
begin
   fbUtilisateur.Open;
   fbUtilisateur.first;
   while not fbUtilisateur.eOf do
   begin
     aux:=fbUtilisateur.FieldByName('UTILISATEUR').AsString+'=>'+fbUtilisateur.FieldByName('IDUTILISATEUR').AsString;

    i:=ChoixUtilisateurs.ItemsRight.IndexOf(aux);

     if (i<0) then
     ChoixUtilisateurs.ItemsLeft.Add(aux);

     fbUtilisateur.next;
   end;

end;

//ajt 27.04.2012
procedure TExpertFiltre.setUser(utilisateur, idUtilisateur: string);
begin
   utilisateur:=utilisateur+'=>'+idUtilisateur;
   ChoixUtilisateurs.ItemsRight.Add(utilisateur);
end;
//fin ajt 27.04.2012

function TExpertFiltre.filtreValide:string;
var //Méthode qui vérifie la validité du filtre.
  aux:string;
begin
  inherited; //La clause WHERE avec le filtre DOIT ETRE la 2eme ligne


  aux:=trim(mClauseWhere.text);
  if (aux='') then
  begin
     result:='Aucun filtre n''est défini.';
     mClauseWhere.Clear;
     mClauseWhere.SetFocus;
     btn_ok.Enabled:=false;
     ActiveControl:=mClauseWhere;
     exit;
  end;

  fbTesteur.Close;
  fbTesteur.selectsql.clear;
  fbTesteur.selectsql.Add('SELECT IDENTOBJ FROM HECBIB50');
  fbTesteur.selectsql.Add(' WHERE ');
  fbTesteur.selectsql.Add(aux);

  try
     fbTesteur.Open;
  except
   on e:exception do
   begin
       result:='Syntaxe du filtre incorrecte.'+#$D#$A+e.Message;
       btn_ok.Enabled:=false;
       ActiveControl:=mClauseWhere;
       exit;
   end;
  end;

   btn_ok.Enabled:=true;
end;

//variables les+courantes
procedure TExpertFiltre.btnAideClick(Sender: TObject);
var
  aux:string;
begin
  inherited;
  aux:='Exemple : '+#$D#$A+'(Codeprotocole=''960'''+' AND '+#$D#$A+
       'annee=''2012'+' AND '+#$D#$A+
       'coderegion=''L'''+' AND '+#$D#$A+
       'idtypeessai=28500002)';
  showMessage(aux);
end;

procedure TExpertFiltre.btnTesterValiditeClick(Sender: TObject);
var
 aux:string;
begin
  inherited; //La clause WHERE avec le filtre DOIT ETRE la 2eme ligne
  if trim(eNomFiltre.Text)='' then
  begin
   btn_ok.Enabled:=False;
   showMessage('Le filtre doit avoir un nom');
   ActiveControl:=eNomFiltre;
   exit;
  end;

  if (choixUtilisateurs.RightBox.Count<1) then
  begin
    btn_ok.Enabled:=False;
    showMessage('Choisir le ou les utilisateurs concernés par le nouveau filtre');
    exit;
  end;

   aux:=filtreValide;
   if (aux='') then
   btn_ok.Enabled:=true else
   begin
       btn_ok.Enabled:=False;
       showMessage('Filtre incorrect '+aux);
       ActiveControl:=mClauseWhere;
   end;
end;




procedure TExpertFiltre.btn_okClick(Sender: TObject);
var
 o:TCustCtnHecFiltre;
 i:integer;
 aux:String;

  function getIdUser(st:string):integer;
  begin
     //result:=Copy(st,0,pos('=>',st)-1);//Nom
     result:=0;
     try
       result:=strToInt( Copy(st,pos('>',st)+1,25));//Clé
     except
       result:=0;
     end;
  end;

begin
  inherited;

  btnTesterValiditeClick(sender);//par sécurité

  if not ((enomFiltre.Text<>'') and (choixUtilisateurs.RightBox.Count>0) and (filtreValide='')) then
  begin
     //Showmessage('Paramètres incorrects.');
     btn_ok.Enabled:=false;
     modalResult:=mrNone;
     exit;
  end;

  for i:=0 to ChoixUtilisateurs.RightBox.Count-1 do
  begin
      o:=MadFiltre.LFiltre.CreateAndAddCtnObject as TCustCtnHecFiltre;
      o.IdUtilisateur:=getIdUser(ChoixUtilisateurs.RightBox.Items[i]);
      o.NomFiltre:=enomFiltre.Text;
      o.idRecord:=o.idObj;
      o.SQL.AsString:=mClauseWhere.Text;//marche pas.
      o.SQL.Lines.AddStrings(mclauseWhere.Lines);
      if o.IdFiltre=0 then o.IdFiltre:=1;
  end;
  MadFiltre.LFiltre.Store;
  //27.04.2012 : Si plusieurs utilisateurs : on ne bouge pas
  if (i=1) then
  begin
     (* aux:='Vous avez défini un filtre pour '+choixUtilisateurs.RightBox.Items[0]+
           'Vous allez accéder directement à la ligne de cet utilisateur';
      showMessage(aux); *)
      MadFiltre.fbUser.Locate('IDUTILISATEUR',o.IdUtilisateur,[]);
  end;
end;



procedure TExpertFiltre.ChoixUtilisateursRightChange(Sender: TObject);
var
  aux:string;
begin
  inherited;
   aux:=trim(enomFiltre.Text);
   btn_ok.Enabled:=((aux<>'') and (choixUtilisateurs.RightBox.Count>0) and (filtreValide=''));
end;



procedure TExpertFiltre.eNomFiltreChange(Sender: TObject);
var
  aux:string;
begin
  inherited;
   aux:=trim(enomFiltre.Text);
  // btn_ok.Enabled:=((aux<>'') and (choixUtilisateurs.RightBox.Count>0) and (FiltreValide=''));
end;

//Listes remplies APRES création.
procedure TExpertFiltre.FormShow(Sender: TObject);
begin
   inherited;
   CreateQuery (self,fbTesteur,stAliasHector_Base,nil);
   CreateQuery (self,fbUtilisateur,stAliasHector_Base,nil);
   fbtesteur.UniDirectional:=false;
   fbtesteur.transaction.Active:=true;
   fbUtilisateur.UniDirectional:=false;
   fbUtilisateur.transaction.Active:=true;
   fbUtilisateur.Open;
   remplitListeCandidats;
end;

end.
