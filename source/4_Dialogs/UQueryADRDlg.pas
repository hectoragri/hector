unit UQueryADRDlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  ExtCtrls, DictiosCtrls, AdvCombo, Lucombo, HistoryCombo;

type
  TQueryADRDlg = class(TADlgForm)
    QueryActive: TCheckBox;
    HcbRechercheLibre: THistoryComboBox;
    rgTypeQuery: TRadioGroup;
    RgDroitAcces: TRadioGroup;
    DroitAcces: TDicComboBox;
    lbCodeRegion: TLabel;
		procedure edtRechercheLibreKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
		procedure FormClose(Sender: TObject; var Action: TCloseAction);
		procedure RgDroitAccesClick(Sender: TObject);
		procedure OKClick(Sender: TObject);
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
  ADRSectiondlg = 'QUERYADR';

implementation

{$R *.dfm}
uses
	ControlTools,CtnSysTools,Constantes;


procedure TQueryADRDlg.edtRechercheLibreKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  FQueryChanged:=true;
end;


procedure TQueryADRDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
	inherited;
	with IniDlg do
	TRY  {Ecriture ds INI}
		WriteValueAsBoolean(ADRSectiondlg, 'queryactive', QueryActive.Checked);
		WriteValueAsInteger(ADRSectiondlg, 'accesregiononly', RgDroitAcces.ItemIndex);
		WriteValueAsInteger(ADRSectiondlg, 'droitacces', DroitAcces.ItemID);
		WriteValueAsInteger(ADRSectiondlg, 'typerecherche', rgTypeQuery.ItemIndex);
		WriteValue(ADRSectiondlg, 'recherchelibre', HcbRechercheLibre.Text);
	except
	end;
end;


procedure TQueryADRDlg.FormShow(Sender: TObject);
Var
	i : integer;
begin
	with IniDlg do
	TRY  {Lecture ds INI}
	//Initialisation des paramètres
		FQueryActive := ReadValueAsBoolean(ADRSectiondlg, 'queryactive', False);
		FAccesRegionOnly := ReadValueAsInteger(ADRSectiondlg, 'accesregiononly', 0);
		FTypeQuery := ReadValueAsInteger(ADRSectiondlg, 'typerecherche', 0);
		FRechercheLibre := ReadValue(ADRSectiondlg,'rechercheLibre', '');

	//Initialisation de l'affichage
		QueryActive.checked := FQueryActive;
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
	except
	end;
	inherited;
end;

procedure TQueryADRDlg.RgDroitAccesClick(Sender: TObject);
begin
	if not QueryActive.Checked then  RgDroitAcces.ItemIndex := 1; //Filtre droit d'accés
	if RgDroitAcces.ItemIndex = 0 then   //Filtre code région
		EnableControls([DroitAcces],False)
	else
		EnableControls([DroitAcces],True);
end;


Procedure TQueryADRDlg.OKClick(Sender: TObject);
var
 sSQLFiltre : AnsiString;
begin
 inherited;
 if (FQueryActive <> QueryActive.Checked) or
		(FAccesRegionOnly <> RgDroitAcces.ItemIndex) or
		(FDroitAcces <> DroitAcces.ItemID) or
		(FTypeQuery <> rgTypeQuery.ItemIndex) or
		(CompareStr(FRechercheLibre,HcbRechercheLibre.Text) <> 0)
		then
		FQueryChanged := True;
end;

end.

