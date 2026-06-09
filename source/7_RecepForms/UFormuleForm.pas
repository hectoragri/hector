{ 10/05/2007 19:06:44 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 01/08/2006 18:56:51 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 25/04/2006 15:42:23 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 21/10/2005 15:31:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 26/10/2004 18:23:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 18:06:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 22/04/2004 18:28:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UFormuleForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, JPSplitr, DragDropListBox, CtnHecTyf50Lib, HeCtn,
  CtnHecFor50Lib, Db,ObjetsBlocDefEssai, DictiosCtrls, PageControlEx,
  SynEditHighlighter, SynHighlighterVBScript, SynEdit, SynMemo;

type
  TformFormule = class(TADetSimple)
    PageControl: TPageControlEx;
    TSFormule: TTabSheet;
    Panel9: TPanel;
    Label7: TLabel;
    VariablesDispo: TListBox;
    Panel1: TPanel;
    JPSplitter2: TJPSplitter;
    TSDonnees: TTabSheet;
    Panel2: TPanel;
    Label2: TLabel;
    ListeSource: TDragDropListBox;
    Wizard2: TWizard;
    Label1: TLabel;
    TypeCalcul: TDicComboBox;
    Panel3: TPanel;
    DonneesUtilisees: TDragDropListBox;
    JPSplitter1: TJPSplitter;
    EditFormule: TSynMemo;
    SynVBScriptSyn1: TSynVBScriptSyn;
    Panel4: TPanel;
    ToolBar1: TToolBar;
    btnAjouterVar: TToolButton;
    btnSupprimerVar: TToolButton;
    BtnAjouterToutVar: TToolButton;
    btnSupprimerToutVar: TToolButton;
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
  UMessages,CtnSysTools,CtnMasterHecTyp50Lib,IdDictios,Dictios;
  
{$R *.DFM}

procedure TformFormule.OKClick(Sender: TObject);
var
  i : integer;
  Obj : TCustCtnHecTyf50;
  Id : longint;

begin
  if (not Essai.Cloture) and (not Essai.Donnees[numeroDonnee].LectureSeule) then
     with CtnFormule do
     begin
       IdentObj := Essai.IdentObj;
//       IDRECORDDonnee := Essai.Donnees[numeroDonnee].IdRecord;
       IDRECORD := Essai.Donnees[numeroDonnee].IdRecord;
       IdTypeCalcul := 0;
       Formule := EditFormule.Lines;
       IdTypeCalcul := Dictionnaires.LibelleToId(idDic[diDicTypeCalculFormule],TypeCalcul.Text,'');

       for i := 0 to CountElement-1 do
         (ObjectItems[i] as TCustCtnHecTyf50).Utile := false;
       for i := 0 to DonneesUtilisees.Items.Count -1 do
       begin
         Id := StrToInt(ExtractWord (1,DonneesUtilisees.Items[i],[' ']));
         obj := UtiliseDonnee (Id);
         if Obj = nil then
            Obj := LCreateAndAddCtnObject as TCustCtnHecTyf50;
         Obj.IDRECORDDONNEE := ctnFormule.IDRECORD;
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

  LectureSeule := true;

  Essai.CalculValeurDonneeCalculee (NumeroDonnee);

  SendMessage (TForm (Owner).Handle,wm_CloseFormuleForm,0,0);
end;

procedure TformFormule.PreparePageDonnee;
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
  EditFormule.Lines := CtnFormule.Formule;
end;

procedure TformFormule.PreparePageFormule;
var
  i : integer;

begin
  VariablesDispo.Items.Clear;
  for i := 0 to DonneesUtilisees.Items.Count -1 do
  begin
    VariablesDispo.Items.Add ('V'+Chr (65+i)+' : '+DonneesUtilisees.Items[i]);
  end;
  Essai.InfoVariablesFormule(VariablesDispo.Items);
  EditFormule.Lines := CtnFormule.Formule;
  TypeCalcul.Text := Dictionnaires.IdToLibelle(idDic[diDicTypeCalculFormule],CtnFormule.IdTypeCalcul,'');
end;

procedure TformFormule.FormShow(Sender: TObject);
var
  TypTmp : TCustCtnHecTyp50;
  NewFor : boolean;

begin
  inherited;
  OK.enabled := True;
  NO.enabled := True;
  skRiv.Enabled := false;

  TypTmp := Essai.Donnees[NumeroDonnee];
  NewFor := not TypTmp.FormuleExiste;

  CtnFormule := TypTmp.FormuleDonneeCalculee;
  with CtnFormule do
  begin
    IdentObj := Essai.IdentObj;
//    IDRECORDDonnee := TypTmp.IdRecord;
    IDRECORD := TypTmp.IdRecord;
    if NewFor then
       Load;
  end;
  PreparePageDonnee;
  PreparePageFormule;
  if Essai.Cloture then
     IniManager.SetReadOnly (true)
   else
     IniManager.SetReadOnly (false);
  PageControl.ActivePage := TSFormule;
end;

procedure TformFormule.NOClick(Sender: TObject);
begin
  inherited;
  SendMessage (TForm (Owner).Handle,wm_CloseFormuleForm,0,0);
end;

procedure TformFormule.PageControlChange(Sender: TObject);
begin
  inherited;
  if Pagecontrol.ActivePage = tsFormule then
     PreparePageFormule;
end;

end.
