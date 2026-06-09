{ 24/04/2016 20:58:27 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/12/2015 00:39:14 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 14/07/2015 23:16:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 23:22:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 08:13:18 (GMT+2:00) > [escriou2] checked in   }
unit UQueryDEPDlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  ExtCtrls, DictiosCtrls, AdvCombo, Lucombo, HistoryCombo, Vcl.Mask, JvExMask,
  JvToolEdit, JvCombobox;

type
  TQueryDEPDlg = class(TADlgForm)
    QueryActive: TCheckBox;
    cbChoixOptions: TJvCheckedComboBox;
    lbOption: TLabel;
    Label1: TLabel;
    cbChoixAnnees: TJvCheckedComboBox;
    Label2: TLabel;
    cbChoixTypesZones: TJvCheckedComboBox;
    Label3: TLabel;
    cbChoixSource: TJvCheckedComboBox;
    Label4: TLabel;
    cbChoixZones: TJvCheckedComboBox;
		procedure edtRechercheLibreKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
		procedure FormClose(Sender: TObject; var Action: TCloseAction);
		procedure RgDroitAccesClick(Sender: TObject);
		procedure OKClick(Sender: TObject);
    procedure cbChoixOptionsChange(Sender: TObject);
  private
		{ Déclarations privées }
		FAccesRegionOnly : Integer;
		FDroitAcces : Integer;
		FTypeQuery : Integer;
		FRechercheLibre : string;
	public
		{ Déclarations publiques }
		FQueryActive  : boolean;
		FQueryChanged : boolean;
		FCodeRegion : AnsiString;
  end;

const
  DEPSectiondlg = 'QUERYDEP';

implementation

{$R *.dfm}
uses
	ControlTools,CtnSysTools,
  Dictios,IDDictios,
  Constantes;


procedure TQueryDEPDlg.cbChoixOptionsChange(Sender: TObject);
var
  i : integer;
  s,s2 : string;
  l : TStringList;
  idDico : integer;

begin
  inherited;
  // Changement de la liste des zones en fonction des types de zone
  if Sender = cbChoixTypesZones then
     begin
       s := cbChoixTypesZones.Text;
       s2 := cbChoixZones.Text;
       l := TStringList.Create;
       try
         l.Delimiter := cbChoixTypesZones.Delimiter;
         l.StrictDelimiter := True;
         l.DelimitedText := cbChoixTypesZones.Text;
         cbChoixZones.Items.Clear;
         for s in l do
         begin
           idDico := Dictionnaires.LibelleToIdSousDictio (idDic[diDicSiteTypezone],s,'');
           cbChoixZones.Items.AddStrings(Dictionnaires.Dictionnaire (idDico,''));
         end;
		     setSelectedCB (cbChoixZones, s2);
       finally
         l.Free;
       end;
     end;
end;

procedure TQueryDEPDlg.edtRechercheLibreKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  FQueryChanged:=true;
end;


procedure TQueryDEPDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
	inherited;
	with IniDlg do
	TRY  {Ecriture ds INI}
		WriteValueAsBoolean(DEPSectiondlg, 'queryactive', QueryActive.Checked);
		WriteValue(DEPSectiondlg, 'choixoptions', cbChoixOptions.Text);
		WriteValue(DEPSectiondlg, 'choixannees', cbChoixannees.Text);
		WriteValue(DEPSectiondlg, 'choixzones', cbChoixZones.Text);
		WriteValue(DEPSectiondlg, 'choixtypeszones', cbChoixTypesZones.Text);
		WriteValue(DEPSectiondlg, 'choixsource', cbChoixSource.Text);
(*
		WriteValueAsInteger(DEPSectiondlg, 'accesregiononly', RgDroitAcces.ItemIndex);
		WriteValueAsInteger(DEPSectiondlg, 'droitacces', DroitAcces.ItemID);
		WriteValueAsInteger(DEPSectiondlg, 'typerecherche', rgTypeQuery.ItemIndex);
*)
	except
	end;
end;


procedure TQueryDEPDlg.FormShow(Sender: TObject);
Var
	i : integer;

  procedure setSelectedCB (aCB : TJvCheckedComboBox; aText : string);
  var
    l : TStringList;
    s : string;

  begin
    l := TStringList.Create;
    try
      l.Delimiter := aCB.Delimiter;
      l.StrictDelimiter := True;
      l.DelimitedText := aText;
      for s in l do
      begin
        aCB.checked[aCB.Items.IndexOf(s)] := True;
      end;
    finally
      l.Free;
    end;
  end;

begin
  cbChoixOptions.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicSiteOptionsReferences],''));
  cbChoixAnnees.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicListeAnnee],''));
  cbChoixZones.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicGeographiePays],''));
  cbChoixTypesZones.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicSiteTypezone],''));
  cbChoixSource.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicSiteSourceReferences],''));
	with IniDlg do
	TRY  {Lecture ds INI}
	//Initialisation des paramètres
		FQueryActive := ReadValueAsBoolean(DEPSectiondlg, 'queryactive', False);
		setSelectedCB (cbChoixOptions,ReadValue(DEPSectiondlg,'choixoptions', ''));
		setSelectedCB (cbChoixAnnees, ReadValue(DEPSectiondlg,'choixannees', ''));
		setSelectedCB (cbChoixZones, ReadValue(DEPSectiondlg,'choixzones', ''));
		setSelectedCB (cbChoixTypesZones, ReadValue(DEPSectiondlg,'choixtypeszones', ''));
		setSelectedCB (cbChoixSource,ReadValue(DEPSectiondlg,'choixsource', ''));

	//Initialisation de l'affichage
		QueryActive.checked := FQueryActive;

(*
		RgDroitAcces.ItemIndex := FAccesRegionOnly;
		RgDroitAccesClick(Sender);
			case FDroitAcces of
				IdTypeAccesToutlemonde : i := 2;
				IdTypeAccesGroupe : i := 1;
				IdTypeAccesAuteur : i := 0;
			end;
		DroitAcces.ItemIndex := i;
		RgTypeQuery.ItemIndex := FTypeQuery;
		HcbRechercheLibre.Text := FRechercheLibre;
		lbCodeRegion.Caption := lbCodeRegion.Caption + FCodeRegion;
*)
	except
	end;
	inherited;
end;

procedure TQueryDEPDlg.RgDroitAccesClick(Sender: TObject);
begin
(*
	if not QueryActive.Checked then  RgDroitAcces.ItemIndex := 1; //Filtre droit d'accés
	if RgDroitAcces.ItemIndex = 0 then   //Filtre code région
		EnableControls([DroitAcces],False)
	else
		EnableControls([DroitAcces],True);
*)
end;


Procedure TQueryDEPDlg.OKClick(Sender: TObject);
var
 sSQLFiltre : AnsiString;
begin
 inherited;
 if (FQueryActive <> QueryActive.Checked)
(*
 or
		(FAccesRegionOnly <> RgDroitAcces.ItemIndex) or
		(FDroitAcces <> DroitAcces.ItemID) or
		(FTypeQuery <> rgTypeQuery.ItemIndex) or
		(CompareStr(FRechercheLibre,HcbRechercheLibre.Text) <> 0)
*)
		then
		FQueryChanged := True;
end;

end.

