{ 18/05/2004 15:07:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/05/2003 17:32:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UdlgDictios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, HistoryCombo, DragDropListBox, DictiosCtrls,
  ImgList, ComCtrls, ToolWin, Wizard, ExtCtrls,IdDictios, JPSplitr,
  IniManager, XPMenu, AdvCombo, Lucombo, System.ImageList;

type
  TdlgDictios = class(TADlgForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    Identifiant: TLabel;
    lbLibelle: TLabel;
    edtLibelle: THistoryComboBox;
    lbLibelleReduit: TLabel;
    edtLibelleReduit: THistoryComboBox;
    btnAjouterItem: TToolButton;
    btnModifierItem: TToolButton;
    btnSupprimerItem: TToolButton;
    btnAnnuler: TToolButton;
    btnValider: TToolButton;
    edtSousDictio: TDicComboBox;
    lbSousDictio: TLabel;
    Panel2: TPanel;
    Dic: TDicListBox;
    JPSplitter1: TJPSplitter;
    edtDicApplication: TDicComboBox;
    btnParent: TToolButton;
    chkUseAllDictionary: TCheckBox;
    btnAjouterDictio: TToolButton;
    btnSupprimerDictio: TToolButton;
    btnImporterItem: TToolButton;
    OpenDialog: TOpenDialog;
    btnViderItem: TToolButton;
    btnSynonyme: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure DicClick(Sender: TObject);
    procedure DicKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAjouterItemClick(Sender: TObject);
    procedure btnSupprimerItemClick(Sender: TObject);
    procedure btnModifierItemClick(Sender: TObject);
    procedure btnAnnulerClick(Sender: TObject);
    procedure btnValiderClick(Sender: TObject);
    procedure btnParentClick(Sender: TObject);
    procedure btnAjouterDictioClick(Sender: TObject);
    procedure btnImporterItemClick(Sender: TObject);
    procedure DicDblClick(Sender: TObject);
    procedure btnSupprimerDictioClick(Sender: TObject);
    procedure btnViderItemClick(Sender: TObject);
    procedure chkUseAllDictionaryClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    useSoap : Boolean;
    IdDictionnaire : longint;
    Titre : string;
    procedure ActiveBarreSousDictio (value : boolean);
  end;


implementation

{$R *.DFM}

uses
  ControlTools,CtnSysTools,Dictios,ObjetsStatutLib,Constantes,CtnConsts;

procedure TdlgDictios.ActiveBarreSousDictio (value : boolean);
begin
  VisibleControls([edtDicApplication,btnParent,btnAjouterDictio,btnSupprimerDictio],value);
  if not value then
     edtDicApplication.ChildListBox := nil
   else
     edtDicApplication.ChildListBox := Dic;
end;

procedure TdlgDictios.FormShow(Sender: TObject);
begin
  inherited;
  indic.Caption := indic.caption +' '+titre;
//  Dictionnaires.DeCharge (IdDictionnaire,true);
//  Dictionnaires.ReCharge (IdDictionnaire);
  dic.UseSoap := useSoap;
  edtDicApplication.UseSoap := useSoap;
  edtSousDictio.UseSoap := useSoap;
  Dic.IDDictionary := IdDictionnaire;
  edtDicApplication.IDDictionary := IdDictionnaire;
  edtdicApplication.ItemID := idListeDictionnaire;
end;

procedure TdlgDictios.DicClick(Sender: TObject);
begin
  inherited;
  if dic.itemIndex < 0 then exit;
  edtLibelle.Text := dic.Items [dic.ItemIndex];
  edtLibelleReduit.Text := dic.LibelleReduit;
  edtSousDictio.IdDictionary := IdDictionnaire;
  edtSousDictio.ItemId := dictionnaires.IDToIdSousDictio (dic.IdDictionary,langappli,dic.ItemID,'');
  identifiant.caption := sIdentifiant+IntToStr (dic.ItemID);
end;

procedure TdlgDictios.DicKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  DicClick(Sender);
end;

procedure TdlgDictios.btnAjouterItemClick(Sender: TObject);
var
  i : integer;
  oldDic : longint;

begin
  inherited;
  if (edtDicApplication.Visible) and
     (edtDicApplication.ItemID = idListeDictionnaire) then
     begin
       btnAjouterDictioClick(Sender);
       exit;
     end;

  // Création du nouvel item
  if dic.IDDictionary = 0 then exit;
  i := CreateNewItem (dic.IDDictionary,0,SNouvelitem,'');
  dic.RefreshItems;
end;

procedure TdlgDictios.btnSupprimerItemClick(Sender: TObject);
var
  oldDic : longint;

begin
  inherited;
  if dic.ItemIndex <0 then exit;
  if Confirme (Format (sConfirmeDetruitItem,[dic.Items [dic.ItemIndex]])) then
     begin
       DeleteItem (Dic.IdDictionary,langappli,dic.ItemID);
       oldDic := dic.IDDictionary;
       Dic.IDDictionary := 0;
       Dic.IDDictionary := OldDic;
     end;
end;

procedure TdlgDictios.btnModifierItemClick(Sender: TObject);
begin
  inherited;
  if dic.ItemIndex < 0 then exit;
  EnableControls ([btnValider,btnAnnuler,edtlibelle,edtLibelleReduit,lbSousDictio,edtSousDictio,lbLibelle,lbLibelleReduit],true);
  EnableControls ([btnSynonyme,btnAjouterItem,btnSupprimerItem,btnModifierItem,dic,btnImporterItem,No,Ok,btnParent],false);
end;

procedure TdlgDictios.btnAnnulerClick(Sender: TObject);
begin
  inherited;
  EnableControls ([btnValider,btnAnnuler,edtlibelle,edtLibelleReduit,lbSousDictio,edtSousDictio,lbLibelle,lbLibelleReduit],false);
  EnableControls ([btnSynonyme,btnAjouterItem,btnSupprimerItem,btnModifierItem,dic,btnImporterItem,No,Ok,btnParent],true);
end;

procedure TdlgDictios.btnValiderClick(Sender: TObject);
var
  i : integer;
  oldDic : longint;

begin
  inherited;
  btnAnnulerClick(Sender);
  i := dic.ItemID;
  if i = 0 then i := -9999;
  CreateNewItem (dic.IdDictionary,langappli,i,edtLibelle.Text,edtLibelleReduit.Text,0,edtSousDictio.ItemId,0,0,true);
  oldDic := dic.IDDictionary;
  Dic.IDDictionary := 0;
  Dic.IDDictionary := OldDic;
end;

procedure TdlgDictios.btnParentClick(Sender: TObject);
begin
  inherited;
  edtDicApplication.IdDictionary := IdDictionnaire;
  edtDicApplication.ItemID := 0;

  dic.IdDictionary := Iddictionnaire;
  dic.RefreshItems;
end;

procedure TdlgDictios.btnAjouterDictioClick(Sender: TObject);
var
  i : integer;
  OldItem : integer;

begin
  inherited;
  i := CreateNewItem (IDDictionnaire,langappli,0,sNouveauDictionnaire,'',0,-1,0,0,true);
  dic.IdDictionary := 0;
  dic.IdDictionary := IdDictionnaire;
end;

procedure TdlgDictios.btnSupprimerDictioClick(Sender: TObject);
var
  oldDic : longint;

begin
  inherited;
  if dic.ItemIndex <0 then exit;
  if Confirme (Format (sConfirmeDetruitDictionnaire,[dic.Items [dic.ItemIndex]])) then
     begin
       DeleteItem (IdDictionnaire,langappli,dic.ItemID);
       oldDic := dic.IDDictionary;
       Dic.IDDictionary := 0;
       Dic.IDDictionary := OldDic;
     end;
end;

procedure TdlgDictios.btnImporterItemClick(Sender: TObject);
var
  l : TStringList;
  i : integer;
  oldId : longint;

begin
  inherited;
  if OpenDialog.Execute then
     begin
       l := TStringList.Create;
       try
         l.LoadFromFile (OpenDialog.FileName);
         for i := 0 to l.Count-1 do
         begin
           CreateNewItem (edtDicApplication.ItemID,0,l[i],'');
         end;
       finally
         l.Free;
       end;
       Dictionnaires.DeCharge (edtDicApplication.ItemID,langappli,True,'');
       Dictionnaires.ReCharge (edtDicApplication.ItemID,langappli,'');
       dic.IdDictionary := 0;
       dic.IdDictionary := edtDicApplication.ItemID;
     end;
end;

procedure TdlgDictios.DicDblClick(Sender: TObject);
begin
  inherited;
  edtDicApplication.ItemID := dic.ItemID;
end;


procedure TdlgDictios.btnViderItemClick(Sender: TObject);
begin
  inherited;
  if Confirme ('') then
     begin
       Dictionnaires.Selectionne(dic.IDDictionary,langappli,'',False,'');
       dic.ForceRefreshItems;
     end;
end;

procedure TdlgDictios.chkUseAllDictionaryClick(Sender: TObject);
begin
  inherited;
  if chkUseAllDictionary.Checked then
     else
     ;
end;

end.
