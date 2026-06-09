{ 25/10/2004 15:54:59 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 25/10/2004 15:51:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 25/10/2004 11:19:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/08/2004 16:42:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 30/04/2003 15:55:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UQueryMelangedlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, Buttons, Spin, ComCtrls, ToolWin, Wizard, ExtCtrls,
  DBCtrls, HistoryCombo,INIFiles, ImgList, IniManager, AdvCombo, Lucombo,
  DictiosCtrls, DBDateTime;

type
  TQueryMelangeDlg = class(TADlgForm)
    Label7: TLabel;
    DBText1: TDBText;
    QueryActive: TCheckBox;
    GroupBox1: TGroupBox;
    lblIDFiche: TLabel;
    lblAmm: TLabel;
    lblIdDgal: TLabel;
    lblStatut: TLabel;
    dcbStatut: TDicComboBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    rgTypeRequete: TRadioGroup;
    Label6: TLabel;
    Label5: TLabel;
    edtChaineSelect: TEdit;
    GroupBox3: TGroupBox;
    Annees: THistoryComboBox;
    Label2: TLabel;
    CodeProtocole: THistoryComboBox;
    Label4: TLabel;
    HCBIdfiche: THistoryComboBox;
    HCBAmm: THistoryComboBox;
    HCBIddgal: THistoryComboBox;
    lblDateDepot: TLabel;
    dtpDateDepot: TDateTimePicker;
    lblDateDepotFin: TLabel;
    dtpDateDepotFin: TDateTimePicker;
    BitBtn1: TBitBtn;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure AnneesKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Déclarations privées}
    FQueryActive : boolean;
    FChaineSelect  : string;
    FQueryChanged : boolean;

    FIdfiche : string;
    FAmm : string;
    FIdDgal : string;
    Fstatut : string;

    FDateDepot : TDateTime;
    FDateDepotFin : TDateTime;
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
  ControlTools,CtnSysTools,UMAD, UMAP;

procedure TQueryMelangeDlg.OKClick(Sender: TObject);
begin
  FQueryChanged := false;
  if (QueryActive.Checked <> FQueryActive) or
     (edtChaineSelect.Text <> FChaineSelect) then
     begin
       FQueryChanged := true;
     end;
  inherited;
end;


procedure TQueryMelangeDlg.FormShow(Sender: TObject);
var
  Inisettings:TIniFile;

begin
  Inisettings:=TIniFile.create(IniFileName);
  with IniSettings do
  try  {Ecriture ds INI}
    {Taille et position fenêtre}
    // edtChaineSelect.Text := ReadString('QUERYMELANGE','ChaineSelect',edtChaineSelect.Text);
    // rgTypeRequete.ItemIndex := ReadInteger('QUERYMELANGE','TypeRequete',rgTypeRequete.ItemIndex);

    // Valeur initiales mises de coté
    FIdfiche := ReadString('QUERYMELANGE','IdficheSelect', FIdfiche );
    FAmm     := ReadString('QUERYMELANGE','AmmSelect', FAmm );
    FIdDgal  := ReadString('QUERYMELANGE','IddgalSelect', FIdDgal);
    Fstatut := ReadString('QUERYMELANGE','StatutSelect', Fstatut);
    FQueryActive := ReadBool('QUERYMELANGE','QueryActive', FQueryActive);

    FDateDepot :=  ReadDateTime('QUERYMELANGE','DateDepot', FDateDepot);
    FDateDepotFin :=  ReadDateTime('QUERYMELANGE','DateDepotFin', FDateDepotFin);

    // affichage
    HCBIdfiche.Text := FIdfiche;
    HCBAmm.Text     := FAmm;
    HCBIddgal.Text  := FIdDgal;
    dcbStatut.Text := Fstatut;
    QueryActive.Checked := FQueryActive;

    dtpDateDepot.DateTime := FDateDepot;
    dtpDateDepotFin.DateTime := FDateDepotFin;

    // FChaineSelect := edtChaineSelect.Text;
  except
  end;
  IniSettings.Free;
  inherited;
end;

procedure TQueryMelangeDlg.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Inisettings:TIniFile;

begin
  inherited;
  Inisettings:=TIniFile.create(IniFileName);
  with IniSettings do
  try  {Ecriture ds INI}
    {Taille et position fenêtre}
    // WriteString('QUERYMELANGE','ChaineSelect',edtChaineSelect.Text);
    // WriteInteger('QUERYMELANGE','TypeRequete',rgTypeRequete.ItemIndex);

    // HistoryComboBox
    WriteString('QUERYMELANGE', 'IdficheSelect', HCBIdfiche.Text);
    WriteString('QUERYMELANGE', 'AmmSelect', HCBAmm.Text);
    WriteString('QUERYMELANGE', 'IddgalSelect', HCBIddgal.Text);

    // Dico des statuts
    WriteString('QUERYMELANGE', 'StatutSelect', dcbStatut.Text);

    // selection par date
    WriteDatetime('QUERYMELANGE', 'DateDepot', dtpDateDepot.DateTime);
    WriteDatetime('QUERYMELANGE', 'DateDepotFin', dtpDateDepotFin.DateTime);

    // Activation de la query
    WriteBool('QUERYMELANGE', 'QueryActive', QueryActive.Checked);

    // Changements de la query :
    // 1. si Queryactive et des elements ont changés
    // 2. Queryactive à changé d'état
    if ( FQueryActive And ( (HCBIdfiche.Text <> FIdfiche) OR (HCBAmm.Text <> FAmm) OR
     (HCBIddgal.Text  <> FIdDgal) OR (dcbStatut.Text <> Fstatut) OR (dtpDateDepot.DateTime <> FDateDepot) )
     OR (FQueryActive <> QueryActive.Checked) ) then
       FQueryChanged := True
     else
       FQueryChanged := False;

    // Etat de la query
    WriteBool('QUERYMELANGE', 'Changed', FQueryChanged);

  except
  end;
  IniSettings.Free;
  CodeProtocole.UpdateStringList;
  Annees.UpdateStringList;
end;

procedure TQueryMelangeDlg.AnneesKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
    inherited;
end;

procedure TQueryMelangeDlg.BitBtn1Click(Sender: TObject);
begin
  inherited;
  //
  dtpDateDepot.DateTime := Datevide;
end;

end.
