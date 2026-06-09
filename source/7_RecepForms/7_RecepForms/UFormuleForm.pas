unit UFormuleForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, JPSplitr, DragDropListBox, CtnHecTyf50Lib, HeCtn,
  CtnHecFor50Lib, Db,ObjetsBlocDefEssai;

type
  TFormuleForm = class(TADetSimple)
    PageControl: TPageControl;
    TSFormule: TTabSheet;
    Panel9: TPanel;
    Label7: TLabel;
    VariablesDispo: TListBox;
    Panel1: TPanel;
    Label1: TLabel;
    EditFormule: TEdit;
    JPSplitter2: TJPSplitter;
    TSDonnees: TTabSheet;
    Panel2: TPanel;
    Label2: TLabel;
    ListeSource: TDragDropListBox;
    DonneesUtilisees: TDragDropListBox;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure PageControlChange(Sender: TObject);
  private
    { Déclarations privées }
    CtnFormule : TCtnHecFor50;
    procedure PreparePageFormule;
    procedure PreparePageDonnee;
  public
    { Déclarations publiques }
    Essai : TCtnDefEssai;
    NumeroDonnee : integer;
  end;

implementation

Uses
  CtnSysTools,CtnMasterHecTyp50Lib;
  
{$R *.DFM}

procedure TFormuleForm.OKClick(Sender: TObject);
var
  i : integer;
  Obj : TCustCtnHecTyf50;
  Id : longint;

begin
  with CtnFormule do
  begin
    IdentObj := Essai.IdentObj;
    IDRECORD := Essai.Donnees[numeroDonnee].IdRecord;
    IdTypeCalcul := 0;
    Formule := EditFormule.Text;

    for i := 0 to CountElement-1 do
     (ObjectItems[i] as TCustCtnHecTyf50).Utile := false;
    for i := 0 to DonneesUtilisees.Items.Count -1 do
    begin
      Id := StrToInt(ExtractWord (1,DonneesUtilisees.Items[i],[' ']));
      obj := UtiliseDonnee (Id);
      if Obj = nil then
         Obj := LCreateAndAddCtnObject as TCustCtnHecTyf50;
      Obj.NOMVARIABLE := 'V'+Chr (65+i);
      Obj.IDDonnee := Id;
      Obj.Utile := true;
    end;
    for i := CountElement-1 downto 0 do
      if not (ObjectItems[i] as TCustCtnHecTyf50).Utile then
         Suppress (CtnFormule.ObjectItems[i]);

    Store;
  end;
  inherited;
  Essai.CalculValeurDonneeCalculee (NumeroDonnee);
  ModalResult := mrOk;
end;

procedure TFormuleForm.PreparePageDonnee;
var
  i : integer;
  j : integer;

begin
  if DonneesUtilisees.Items.Count = 0 then
     Essai.Donnees.AsStringList (ListeSource.Items);
  j := 0;
  for i := 0 to Essai.Donnees.CountElement-1 do
  begin
    if CtnFormule.UtiliseDonnee (Essai.Donnees[i+1].IdRecord) <> nil then
       begin
         DonneesUtilisees.Items.Add (ListeSource.Items[j]);
         ListeSource.Items.Delete (j);
       end
     else
       inc (j);
  end;
  EditFormule.Text := CtnFormule.Formule;
end;

procedure TFormuleForm.PreparePageFormule;
var
  i : integer;

begin
  VariablesDispo.Items.Clear;
  for i := 0 to DonneesUtilisees.Items.Count -1 do
  begin
    VariablesDispo.Items.Add ('V'+Chr (65+i)+' : '+DonneesUtilisees.Items[i]);
  end;
  with VariablesDispo.Items do
  begin
    Add ('AnomVar : Longueur des rangs');
    Add ('   ex : AVA : Longueur des rangs de la variable VA');
    Add ('BnomVar : Nombre de rangs');
    Add ('CnomVar : Espacement sur le rang');
    Add ('DnomVar : Ecartement entre rangs');
    Add ('EnomVar : Surface de la parcelle');
    Add ('FnomVar : Nombre de plante thèorique');
    Add ('=====================================');
    Add ('Fonctions disponibles');
    Add ('=====================================');
    Add ('COS (x),SIN (x),SINH (x),COSH (x),TAN (x)');
    Add ('COTAN (x),ARCTAN (x),EXP (x),LN(x),LOG10 (x)');
    Add ('LOG2(x),LOGN(x,y),SQRT(x),SQR(x),POWER(x,y),INTPOWER (x,y)');
    Add ('ARG (x,y) : renvoie l''argument de x');
    Add ('MIN (x,y),MAX(y,y),ABS (x),TRUNC (x),INT(x),CEIL (x),FLOOR (x)');
    Add ('HEAV (x) = 1 si x >0 et = 0 si x<=0');
    Add ('SIGN (x) =1 si x >1 et =0 si x=0 =-1 si x<0');
    Add ('ZERO (x) =0 si x=0  =1 si x<>0');
    Add ('PH (x) =x -2*pi*round (x/2/pi))');
    Add ('RND (x) = int(x)* random');
    Add ('RANDOM (x) = random');
    add('LT(x,y) = 1, si x<y,  =0 sinon');
    add('LE(x,y) = 1, si x<=y, = 0 sinon');
    add('EQ(x,y) = 1, si x=y,  = 0 sinon');
    add('NE(x,y) = 1, si x<>y, = 0 sinon');
    add('IF(x,y,z) =y si x=1 sinon =z');
    add('COMP1(x,y,z) =1 si x>=y et x<z =0 sinon');
    add('COMP2(x,y,z) =1 si x>y et x<z =0 sinon');
    add('COMP3(x,y,z) =1 si x>y et x<=z =0 sinon');
    add('COMP4(x,y,z) =1 si x>=y et x<=z =0 sinon');
  end;
  EditFormule.Text := CtnFormule.Formule;
end;

procedure TFormuleForm.FormShow(Sender: TObject);
var
  TypTmp : TCustCtnHecTyp50;

begin
  inherited;
  OK.enabled := True;
  NO.enabled := True;
  skRiv.Enabled := false;

  TypTmp := Essai.Donnees[NumeroDonnee];
  CtnFormule := TypTmp.FormuleDonneeCalculee;
  with CtnFormule do
  begin
    IdentObj := Essai.IdentObj;
    IDRECORD := TypTmp.IdRecord;
    Load;
  end;
  PreparePageDonnee;
  PreparePageFormule;
end;

procedure TFormuleForm.NOClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFormuleForm.PageControlChange(Sender: TObject);
begin
  inherited;
  if Pagecontrol.ActivePage = tsFormule then
     PreparePageFormule;
end;

end.
