{ 17/04/2013 18:46:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 09/10/2012 19:55:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/01/2012 22:42:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 27/01/2012 00:03:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/02/2011 22:41:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 21/01/2011 00:14:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 04/01/2011 22:51:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 02/01/2011 00:50:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 15/12/2010 23:11:38 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/12/2010 00:16:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 16/03/2006 18:51:06 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 19/10/2005 13:57:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/10/2005 18:22:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/10/2005 18:37:32 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/10/2005 18:19:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 15/09/2005 18:38:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 02/05/2005 17:10:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 16/02/2005 17:30:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 25/10/2004 15:54:59 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 25/10/2004 15:51:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 25/10/2004 11:19:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/08/2004 16:42:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 30/04/2003 15:55:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UQueryBIBdlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, Buttons, Spin, ComCtrls, ToolWin, Wizard, ExtCtrls,
  DBCtrls, HistoryCombo,ImgList, IniManager, AdvCombo, Lucombo,
  DictiosCtrls, HeCtn, CtnHecFiltreLib, Vcl.OleCtrls, SHDocVw, Vcl.ActnMan,
  Vcl.ActnCtrls, Vcl.ExtActns, Vcl.ActnList, Vcl.StdActns,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TQueryBIBDlg = class(TADlgForm)
    Label7: TLabel;
    DBText1: TDBText;
    Annees: THistoryComboBox;
    CodeProtocole: THistoryComboBox;
    QueryActive: TCheckBox;
    chkFiltre: TCheckBox;
    LFiltre: TCtnObjectList;
    detFiltre: TCtnHecFiltre;
    FiltreComboBox: TComboBox;
    MFiltre: TMasterCtnHecFiltre;
    RgSelectionProtocole: TRadioGroup;
		rgTypeQuery: TRadioGroup;
    DroitAcces: TDicComboBox;
    RgDroitAcces: TRadioGroup;
    BtnHelp: TButton;
    RgEtendreAuxBases: TRadioGroup;
    CbEtendreAuxBases: TCheckBox;
    RgAnnee: TRadioGroup;
    RgFiltre: TRadioGroup;
    HcbRechercheLibre: THistoryComboBox;
    lbCodeRegion: TLabel;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
		procedure FormClose(Sender: TObject; var Action: TCloseAction);
		procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
		procedure chkFiltreClick(Sender: TObject);
		procedure BtnHelpClick(Sender: TObject);
    procedure RgDroitAccesClick(Sender: TObject);
    procedure CbEtendreAuxBasesClick(Sender: TObject);
  private
    { Déclarations privées}
		FAnnees : string;
		FSelectionProtocole : Integer;
		FCodeProtocole : string;
		FAccesRegionOnly : Integer;
		FDroitAcces : Integer;
		FEtendreAuxBases : Boolean;
		FEtendueDesBases : Integer;
		FTypeQuery : Integer;
		FRechercheLibre : string;
		FFiltreSQL : Integer;
		FFiltreActive : Boolean;
	public
		{ Déclarations publiques}
		FQueryChanged : boolean;
		FQueryActive : boolean;
		FCodeRegion : AnsiString;
	end;

const
  BIBSectiondlg = 'QUERYBIB';

implementation

{$R *.DFM}

uses
	ControlTools,CtnSysTools,UMAD, UMAP,UMadLogin, Constantes, uHelpDlg;



procedure TQueryBIBDlg.OKClick(Sender: TObject);
var
 sSQLFiltre : AnsiString;
begin
 inherited;
 if (FQueryActive <> QueryActive.Checked) or
		(CompareStr(FAnnees,Annees.Text) <> 0) or
		(FSelectionProtocole <> RgSelectionProtocole.ItemIndex) or
		(CompareStr(FCodeProtocole,CodeProtocole.Text) <> 0) or
		(FAccesRegionOnly <> RgDroitAcces.ItemIndex) or
		(FDroitAcces <> DroitAcces.ItemID) or
		(FEtendreAuxBases <> CbEtendreAuxBases.Checked) or
		(FEtendueDesBases <> RgEtendreAuxBases.ItemIndex) or
		(FTypeQuery <> rgTypeQuery.ItemIndex) or
		(CompareStr(FRechercheLibre,HcbRechercheLibre.Text) <> 0) or
		(FFiltreActive <> chkFiltre.Checked) or
		(FFiltreSQL <> detFiltre.IdObj)
		then
		FQueryChanged := True;
end;


procedure TQueryBIBDlg.FormShow(Sender: TObject);
var
 i : integer;
 FFiltreSQLItem : integer;
begin
  mFiltre.IdUtilisateur := MadLogin.Param.IdUtilisateur;
  mFiltre.IdFiltre := 1;
  mFiltre.Load;
	mFiltre.AddStrings(FiltreCombobox.Items);
  try
    with IniDlg do
		try  {Lecture du .INI}
			//Initialisation des paramètres
			 FQueryActive := ReadValueAsBoolean(BIBSectiondlg, 'queryactive', False);
			 FAnnees := ReadValue(BIBSectiondlg, 'annees', '');
			 FSelectionProtocole := ReadValueAsInteger(BIBSectiondlg, 'selectionprotocole', 0);
			 FCodeProtocole := ReadValue(BIBSectiondlg, 'codeprotocole', '');
			 FAccesRegionOnly := ReadValueAsInteger(BIBSectiondlg, 'accesregiononly', 0);
			 FDroitAcces := ReadValueAsInteger(BIBSectiondlg, 'droitacces', FDroitAcces);
			 FEtendreAuxBases := ReadValueAsBoolean(BIBSectiondlg, 'etendreauxbases', False);
			 FEtendueDesBases := ReadValueAsInteger(BIBSectiondlg, 'etenduedesbases', 0);
			 FTypeQuery := ReadValueAsInteger(BIBSectiondlg, 'typerecherche', 0);
			 FRechercheLibre := ReadValue(BIBSectiondlg,'rechercheLibre', '');
			 FFiltreSQL := ReadValueAsInteger(BIBSectiondlg,'filtresql', 1);
			 FFiltreSQLItem := ReadValueAsInteger(BIBSectiondlg,'filtresqlitem', 1);
			 FFiltreActive := ReadValueAsBoolean(BIBSectiondlg, 'filtreactive', False);

			//Initialisation de l'affichage
			 QueryActive.Checked := FQueryActive;
			 Annees.Text := FAnnees;
			 RgSelectionProtocole.ItemIndex := FSelectionProtocole;
			 CodeProtocole.Text := FCodeProtocole;
			 RgDroitAcces.ItemIndex := FAccesRegionOnly;
			 RgDroitAccesClick(Sender);
			 case FDroitAcces of
				IdTypeAccesToutlemonde : i := 2;
				IdTypeAccesGroupe : i := 1;
				IdTypeAccesAuteur : i := 0;
			 end;
			 DroitAcces.ItemIndex := i;
			 CbEtendreAuxBases.Checked := FEtendreAuxBases;
			 CbEtendreAuxBasesClick(Sender);
			 RgEtendreAuxBases.ItemIndex := FEtendueDesBases ;
			 RgTypeQuery.ItemIndex := FTypeQuery;
			 HcbRechercheLibre.Text := FRechercheLibre;
			 FiltreCombobox.ItemIndex := FFiltreSQLItem;
			 chkFiltre.Checked := FFiltreActive;
			 chkFiltreClick(Sender);
       lbCodeRegion.Caption := lbCodeRegion.Caption + FCodeRegion;

		except
		end;
	finally
	end;
	FQueryChanged := false;
end;

procedure TQueryBIBDlg.FormClose(Sender: TObject; var Action: TCloseAction);
var
 DetFiltreIdobj : Integer;
begin
  inherited;
  try
    with IniDlg do
    try  {Ecriture du .INI}
			WriteValueAsBoolean(BIBSectiondlg, 'queryactive', QueryActive.Checked);
			WriteValue(BIBSectiondlg, 'annees', Annees.Text);
			WriteValueAsInteger(BIBSectiondlg, 'selectionprotocole', RgSelectionProtocole.ItemIndex);
			WriteValue(BIBSectiondlg, 'codeprotocole', CodeProtocole.Text);
			WriteValueAsInteger(BIBSectiondlg, 'accesregiononly', RgDroitAcces.ItemIndex);
			WriteValueAsInteger(BIBSectiondlg, 'droitacces', DroitAcces.ItemID);
			WriteValueAsBoolean(BIBSectiondlg, 'etendreauxbases', CbEtendreAuxBases.Checked);
			WriteValueAsInteger(BIBSectiondlg, 'etenduedesbases', RgEtendreAuxBases.ItemIndex);
			WriteValueAsInteger(BIBSectiondlg, 'typerecherche', rgTypeQuery.ItemIndex);
			WriteValue(BIBSectiondlg, 'recherchelibre', HcbRechercheLibre.Text);
			DetFiltreIdobj := (mfiltre.ObjectItems[FiltreComboBox.ItemIndex] as TCustCtnHecFiltre).IdObj;
			WriteValueAsInteger(BIBSectiondlg,'filtresql', DetFiltreIdobj);
			WriteValueAsInteger(BIBSectiondlg,'filtresqlitem', FiltreComboBox.ItemIndex);
			WriteValueAsBoolean(BIBSectiondlg,'filtreactive',ChkFiltre.checked);
		except
		end;
  finally
  end;
	CodeProtocole.UpdateStringList;
  Annees.UpdateStringList;
end;


procedure TQueryBIBDlg.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
  inherited;
end;


procedure TQueryBIBDlg.BtnHelpClick(Sender: TObject);
var
 ss : TStringStream;
 s : AnsiString;
 HDlg : THelpDlg;
begin
 HDlg := THelpDlg.Create(Self);
 ss := TStringStream.Create;
	try
	s := '{\rtf1\fbidis\ansi\ansicpg1252\deff0\deflang1036{\fonttbl{\f0\fswiss\fprq2\fcharset0 Tahoma;}{\f1\fswiss\fprq2\fcharset0 Calibri;}{\f2\fnil\fcharset0 Tahoma;}{\f3\fnil\fcharset2 Symbol;}}'
+	'{\colortbl ;\red255\green0\blue0;}'
+	'\viewkind4\uc1\pard\ltrpar\b\f0\fs20 M\''e9mo : Filtre sur la base des essais\par'
+	'\b0\fs16\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlblt\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi-200\li200\ul Filtre sur ann\''e9e\ulnone  :\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlcont\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\i Exemple\i0\f1  \f0 : Pour trouver les essais de l\rquote ann\''e9e \cf1\b 2010\cf0\b0\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlcont\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi708\i Tapez : \b 2010\b0\i0\f1\par'
+	'\f0{\pntext\f3\''B7\tab}Pour trouver les essais de l\rquote ann\''e9e \cf1\b 2010 ou 2011\par'
+	'\cf0\b0\i{\pntext\f3\''B7\tab}Tapez : \b 2010; 2011\b0\i0\f1\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlblt\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi-200\li200\ul\f0 Filtre sur le code protocole de l\rquote essai\ulnone  :\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlblt\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi-200\li400 Commence par :\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlcont\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\i Exemple\i0\f1  \f0 : Pour trouver les codes d''essais commen\''e7ant \cf1\b 5\cf0\b0  \par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlcont\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi708\i Tapez : \b 5\b0\i0\f1\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlblt\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi-200\li400\f0 Contient :\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlcont\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\i Exemple\i0\f1  \f0 : Pour trouver les codes d''essais contenant \cf1\b 52\cf0\b0\f1\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlcont\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi708\i\f0 Tapez : \b 52\b0\f1\par'
+	'\f0{\pntext\f3\''B7\tab} \i0 Pour trouver les codes d\rquote essais contenant \cf1\b 711 ou 713\cf0\b0  \par'
+	'\i{\pntext\f3\''B7\tab}Tapez : \b 711; 713\par'
+	'\pard{\pntext\f3\''B7\tab}{\*\pn\pnlvlblt\pnf3\pnindent0{\pntxtb\''B7}}\ltrpar\fi-200\li200\ul\b0\i0 Filtre avec recherche par mots cl\''e9s\ulnone  :\par'
+	'\pard\ltrpar Un mot cl\''e9s contient au minimum 4 caract\''e8res.\par'
+	'\i Exemple\i0\f1  \f0 : Pour trouver les essais contenant la partie de la ville \cf1\b perl\cf0\b0  \par'
+	'\pard\ltrpar\fi708\i Tapez : \b perl\par'
+	'\pard\ltrpar\b0\i0\tab Pour trouver les essais contenant \cf1\b perles et vari\''e9t\''e9s\cf0\b0\par'
+	'\pard\ltrpar\fi708\i Tapez : \b perles; vari\''e9t\''e9s\par'
+	'\pard\ltrpar\b0\i0\f2\par'
+	'}';


		ss.WriteString(s);
		ss.Position := 0;
		HDlg.RichEditHelpProtocole.Lines.LoadFromStream(ss);
		HDlg.ShowModal;
	finally
		FreeAndNil(ss);
		FreeAndNil(HDlg);
	end;
end;


procedure TQueryBIBDlg.CbEtendreAuxBasesClick(Sender: TObject);
begin
	EnableControls([RgEtendreAuxBases], CbEtendreAuxBases.Checked)
end;


procedure TQueryBIBDlg.chkFiltreClick(Sender: TObject);
begin
	if chkFiltre.Checked then
	 begin
		 RgFiltre.ItemIndex := 0;
		 if not QueryActive.Checked then QueryActive.Checked := True;
	 end
	else
	 begin
		 RgFiltre.ItemIndex := -1;
	 end;


	EnableControls([FiltreComboBox],chkFiltre.Checked);
	EnableControls([QueryActive,
	 RgAnnee,
	 Annees,
	 RgSelectionProtocole,
	 Codeprotocole,
	 RgDroitAcces,
	 DroitAcces,
	 rgTypeQuery,
	 CbEtendreAuxBases,
	 HcbRechercheLibre],
	 not chkFiltre.Checked );
end;


procedure TQueryBIBDlg.RgDroitAccesClick(Sender: TObject);
begin
	if not QueryActive.Checked then  RgDroitAcces.ItemIndex := 1; //Filtre droit d'accés
	if RgDroitAcces.ItemIndex = 0 then   //Filtre code région
		EnableControls([DroitAcces],False)
	else
		EnableControls([DroitAcces],True);
end;


end.
