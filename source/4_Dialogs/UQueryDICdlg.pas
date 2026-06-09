{ 26/03/2018 19:17:23 (GMT+2:00) > [sysdba] checked in   }
unit UQueryDICdlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, Buttons, Spin, ComCtrls, ToolWin, Wizard, ExtCtrls,
  DBCtrls, HistoryCombo,INIFiles, ImgList, IniManager, AdvCombo, Lucombo,
  DictiosCtrls, HeCtn, CtnHecFiltreLib, System.ImageList;

type
  TQueryDICDlg = class(TADlgForm)
    lbNumero: TLabel;
    lbLibelle: TLabel;
    Label7: TLabel;
    DBText1: TDBText;
    Numero: THistoryComboBox;
    cbLibelle: THistoryComboBox;
    QueryActive: TCheckBox;
    lblFiltres: TLabel;
    chkFiltre: TCheckBox;
    lFiltre: TCtnObjectList;
    detFicltre: TCtnHecFiltre;
    FiltreComboBox: TComboBox;
    MFiltre: TMasterCtnHecFiltre;
    rgTypeQuery: TRadioGroup;
    cbFamille: THistoryComboBox;
    LbFamille: TLabel;
    cbSousFamille: THistoryComboBox;
    LbSousFamille: TLabel;
    Label1: TLabel;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure AnneesKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure chkFiltreClick(Sender: TObject);
    procedure rgTypeQueryClick(Sender: TObject);
    procedure cbLibelleChange(Sender: TObject);
  private
    { Déclarations privées}
    FQueryActive : boolean;
    FQueryChanged : boolean;
    FRechercheLibreActive : boolean;
    FNumero : string;
    FFamille : string;
    FSousFamille : string;
    FLibelle : string;
    FFiltreProtocole : string;
    fFiltreSQL : string;
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
  ControlTools,CtnSysTools,
//  UMAD,
  UMAP,UMadLogin;

procedure TQueryDICDlg.OKClick(Sender: TObject);
begin
  // 30.07.2012
  if ((QueryActive.Checked <> FQueryActive) or
     (Numero.Text <> FNumero) or
     (CbFamille.Text <> FFamille) or
     (cbSousFamille.Text <> FSousFamille) or
     (cbLibelle.Text <> fLibelle)) then
     begin
       FQueryChanged := true;
       if FiltreComboBox.ItemIndex <> -1 then
       ffiltreSQL := TCustCtnHecFiltre(mfiltre.ObjectItems[FiltreComboBox.ItemIndex]).SQL.AsString;
     end;
  inherited;
end;


procedure TQueryDICDlg.FormShow(Sender: TObject);
var
  Inisettings:TIniFile;

begin
  mFiltre.IdUtilisateur := MadLogin.Param.IdUtilisateur;
  mFiltre.IdFiltre := 1;
  mFiltre.Load;
  mFiltre.AddStrings(FiltreCombobox.Items);
  Inisettings:=TIniFile.Create(IniFileName);
  try
    with IniSettings do
    try  {Ecriture ds INI}
      {Taille et position fenêtre}
      NUMERO.Text := ReadString('QUERYDIC','IdDictionnaire',Numero.Text);
      CbFamille.Text := ReadString('QUERYDIC','Famille',CbFamille.Text);
      CbSousFamille.Text := ReadString('QUERYDIC','SousFamille',CbSousFamille.Text);
      CbLibelle.Text := ReadString('QUERYDIC','Libelle',CbSousFamille.Text);
      FiltreCombobox.Text := ReadString('QUERYDIC','FiltreProtocole',FiltreCombobox.Text);

      //FCommenceContient := ReadInteger('QUERYDIC','SQLOPERATOR',FCommenceContient);
      rgTypeQuery.itemindex := ReadInteger('QUERYDIC','SQLOPERATOR',rgTypeQuery.itemindex);

      FiltreCombobox.ItemIndex := filtreCombobox.Items.IndexOf(FiltreCombobox.Text);
      if FiltreCombobox.ItemIndex = -1 then
      filtreCombobox.Text := '';
    except
       on e:exception do
       showmessage(e.Message);
    end;
  finally
    IniSettings.Free;
  end;
  inherited;
  FQueryChanged := false;
  chkFiltreClick(Sender);
end;

procedure TQueryDICDlg.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Inisettings:TIniFile;
begin
  inherited;
  Inisettings:=TIniFile.create(IniFileName);
  try
    with IniSettings do
    try  {Ecriture ds INI}
      {Taille et position fenêtre}
      writeString('QUERYDIC','IdDictionnaire',Numero.Text);
      WriteString('QUERYDIC','Famille',cbFamille.Text);
      WriteString('QUERYDIC','SousFamille',cbSousFamille.Text);
      WriteString('QUERYDIC','Libelle',cbLibelle.Text);
      WriteInteger('QUERYDIC','SQLOPERATOR',rgTypeQuery.Itemindex);
      WriteBool('QUERYDIC','QueryActive',QueryActive.Checked); //<== ne pas oublier c'est Important
      WriteBool('QUERYDIC','Changed',FQueryChanged);
      WriteBool('QUERYDIC','FiltreActive',chkFiltre.checked);
      WriteString('QUERYDIC','filtresql',ffiltresql);
    except
    end;
  finally
    IniSettings.Free;
  end;

  numero.UpdateStringList;
  cbFamille.UpdateStringList;
  cbSousFamille.UpdateStringList;
  cbLibelle.UpdateStringList;

end;

procedure TQueryDICDlg.AnneesKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
    inherited;

end;

procedure TQueryDICDlg.FormKeyUp(Sender: TObject; var Key: Word;Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
  inherited;
end;


procedure TQueryDICDlg.chkFiltreClick(Sender: TObject);

begin
  inherited;
  EnableControls([lblFiltres,FiltreComboBox],chkFiltre.Checked );
end;


procedure TQueryDICDlg.cbLibelleChange(Sender: TObject);
begin
  inherited;
  FQueryChanged := true;
end;

procedure TQueryDICDlg.rgTypeQueryClick(Sender: TObject);
begin
  inherited;
  FQueryChanged := true;
end;

end.
