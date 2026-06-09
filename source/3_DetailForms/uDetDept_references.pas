{ 30/04/2016 21:36:58 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 21:16:31 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 20:58:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 02:42:28 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 23:59:14 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 00:07:50 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 12/01/2016 22:18:13 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 21/12/2015 23:13:09 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 18/12/2015 00:39:03 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 03/09/2015 23:28:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.26)  }
{ 14/07/2015 23:16:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 23:22:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 00:19:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 08/07/2015 22:55:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 18/06/2014 15:47:44 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 18/06/2014 09:19:29 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 04/06/2014 16:03:24 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 31/05/2014 22:45:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 31/05/2014 22:36:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 30/05/2014 00:18:53 (GMT+2:00) > [escriou2] checked in   }
{ 03/09/2013 23:57:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:27 (GMT+2:00) > [escriou2] checked in   }
unit uDetDept_references;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADETFORM, IniManager, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.DBCtrls, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx,
  Vcl.Grids, dbgridsVert, dbGridVertPlus, uFrrameGoogleMap, Vcl.DBGrids,
  JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.Mask, JvExMask, JvToolEdit, JvCombobox,
  JvExExtCtrls, JvNetscapeSplitter;

type
  TdetDept_references = class(TADetSimple)
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    TSGoogleMap: TTabSheet;
    grCommune: TDBControlGridVert;
    frmGoogleMap: TframeGoogleMap;
    TSInfos: TTabSheet;
    grInfos: TDBControlGrid;
    dbnvgrDBNavigDept: TDBNavigator;
    tbAjouterUneReference: TToolButton;
    btnExportSHP: TToolButton;
    pnFiltrage: TPanel;
    cbChoixOptions: TJvCheckedComboBox;
    lbChoixOptions: TLabel;
    lbChoixAnnees: TLabel;
    cbChoixAnnees: TJvCheckedComboBox;
    lbChoixTypesZones: TLabel;
    cbChoixTypesZones: TJvCheckedComboBox;
    lbChoixZones: TLabel;
    cbChoixZones: TJvCheckedComboBox;
    lbChoixSource: TLabel;
    cbChoixSource: TJvCheckedComboBox;
    tbExporterGrille: TToolButton;
    Panel1: TPanel;
    spldeptDetail: TJvNetscapeSplitter;
    grDept_ref: TDBControlGridVert;
    btnInitFiltre: TButton;
    procedure OKClick(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure grInfosCloseUp(Sender: TObject; FieldName: string);
    procedure dbnvgrDBNavigDeptBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure tbAjouterUneReferenceClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbChoixOptionsChange(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure tbExporterGrilleClick(Sender: TObject);
    procedure btnInitFiltreClick(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure ChargeGoogleMap;
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;



implementation

{$R *.dfm}

uses
  Db,UMessages,Constantes,
  uMadDepartements,
  UMADLOGIN,Dictios,
  ctndbtools,HeCtn,
  IdDictios,ControlTools,
  UExpertDEP_REF2, DictiosCtrls;

const
  DEPSectiondlg = 'QUERYDEPDET';

procedure TdetDept_references.dbnvgrDBNavigDeptBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  grInfos.EndEdit;
  inherited;
    case Button of
    nbInsert :
      begin
        try
          GrInfos.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
          Abort;
      end;
  end;

end;

procedure TdetDept_references.FormDestroy(Sender: TObject);
begin
	with IniManager do
	TRY  {Ecriture ds INI}
//		WriteValueAsBoolean(DEPSectiondlg, 'queryactive', QueryActive.Checked);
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

  inherited;
end;

procedure TdetDept_references.FormResize(Sender: TObject);
var
  lg,lc : integer;

begin
  inherited;
// Aligne les combo de filtrage en fonction de la taille de la fiche (panel)
  lg := pnFiltrage.Width;
  lc := trunc((lg-100)/4);
  cbChoixOptions.width := lc;
  cbChoixAnnees.width := 100;
  cbChoixTypesZones.width := lc;
  cbChoixZones.width := lc;
  cbChoixSource.width := lc;

  cbChoixOptions.Left := 0;
  cbChoixOptions.Top := 18;
  cbChoixAnnees.Left := cbChoixOptions.Width+1;
  cbChoixAnnees.Top := 18;
  cbChoixTypesZones.left := cbChoixAnnees.left+cbChoixAnnees.width+1 ;
  cbChoixTypesZones.Top := 18;
  cbChoixZones.Left := cbChoixTypesZones.left+cbChoixTypesZones.width+1;
  cbChoixZones.Top := 18;
  cbChoixSource.Left := cbChoixZones.left+cbChoixZones.width+1;
  cbChoixSource.Top := 18;

  lbChoixOptions.Left := cbChoixOptions.Left;
  lbChoixOptions.Top := 4;
  lbChoixAnnees.Left := cbChoixAnnees.left;
  lbChoixAnnees.Top := 4;
  lbChoixTypesZones.left := cbChoixTypesZones.left ;
  lbChoixTypesZones.Top := 4;
  lbChoixZones.Left := cbChoixZones.left;
  lbChoixZones.Top := 4;
  lbChoixSource.Left := cbChoixSource.left;
  lbChoixSource.Top := 4;

end;

procedure TdetDept_references.FormShow(Sender: TObject);
Var
	i : integer;


begin
  inherited;
//  PC.ActivePage := TSDescription;

  cbChoixOptions.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicSiteOptionsReferences],''));
  cbChoixAnnees.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicListeAnnee],''));
  cbChoixZones.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicGeographiePays],''));
  cbChoixTypesZones.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicSiteTypezone],''));
  cbChoixSource.Items.AddStrings(Dictionnaires.Dictionnaire (idDic[diDicSiteSourceReferences],''));
	with IniManager do
	TRY  {Lecture ds INI}
	//Initialisation des paramètres
//		FQueryActive := ReadValueAsBoolean(DEPSectiondlg, 'queryactive', False);
		setSelectedCB (cbChoixOptions,ReadValue(DEPSectiondlg,'choixoptions', ''));
		setSelectedCB (cbChoixAnnees, ReadValue(DEPSectiondlg,'choixannees', ''));
		setSelectedCB (cbChoixZones, ReadValue(DEPSectiondlg,'choixzones', ''));
		setSelectedCB (cbChoixTypesZones, ReadValue(DEPSectiondlg,'choixtypeszones', ''));
		setSelectedCB (cbChoixSource,ReadValue(DEPSectiondlg,'choixsource', ''));

	//Initialisation de l'affichage
//		QueryActive.checked := FQueryActive;

	except
	end;
  MadDepartements.Filtre(cbChoixOptions,cbChoixAnnees,cbChoixTypesZones,cbChoixZones,cbChoixSource,'');

end;

procedure TdetDept_references.grInfosCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
(*
  if UpperCase(FieldName)='IDoption' then
     FillIdUnite (Sender,MadDepartements.setDept_ref,'idunitevaleur');
*)
end;

procedure TdetDept_references.InterpreteMessage(WParam, Lparam: Integer);
begin
  inherited;
  case wparam of

  wpRefresDetail :
     IF PC.ActivePage = TsGoogleMap Then
        begin
          ChargeGoogleMap;
        end;

  end;
end;

procedure TdetDept_references.NOClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.setActiveGMDragging (false);
end;

procedure TdetDept_references.OKClick(Sender: TObject);
begin
  inherited;
  with MadDepartements do
  begin
    Dept.TransferToDataSet(BDepartements);
    if dept.OneModified then
       dept.Modified := True;
    frmGoogleMap.ChangeLatLongParcelle(setDept,true);
    Dept.Store;
  end;
  frmGoogleMap.setActiveGMDragging (false);
end;

procedure TdetDept_references.PCChange(Sender: TObject);
begin
  inherited;
  IF PC.ActivePage = TsGoogleMap Then
     begin
       FormatFiche := TfPetit;
       ChargeGoogleMap;
     end;
end;

procedure TdetDept_references.tbAjouterUneReferenceClick(Sender: TObject);
begin
  inherited;
  with TExpertDEP_REF2.Create(self) do
  try
    det.Departement := MadDepartements.dept.Departement;
//    det.IdObj := CreateIdCtnObject(det);//CreateIdordreValue;
    det.idobj := det.GetNewId;
    det.IdAuteur := MadLogin.Param.IdUtilisateur;
    det.IdRedressement := 118038026;
    det.IdTypeAcces := idTypeAccesGroupe;

     if ShowModal = mrOk then
        begin
          grInfos.EndEdit;
          GrInfos.UnselectAll;
          grInfos.Datasource.Dataset.Insert;
//          TCtnDataset(MadDepartements.dsDept_ref.Dataset).CtnObject.CopyContentFrom(det);
          det.TransferToDataset(grInfos.Datasource.Dataset);
        end;
  finally
    Free;
  end;
end;

procedure TdetDept_references.tbExporterGrilleClick(Sender: TObject);
begin
  inherited;
// Exporter le contenu de la grille
  MadDepartements.ExporteDetail;
end;

procedure TdetDept_references.btnInitFiltreClick(Sender: TObject);
begin
  inherited;
  cbChoixOptions.ClearSelection;
  cbChoixAnnees.ClearSelection;
  cbChoixTypesZones.ClearSelection;
  cbChoixZones.ClearSelection;
  cbChoixSource.ClearSelection;
end;

procedure TdetDept_references.cbChoixOptionsChange(Sender: TObject);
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

  MadDepartements.Filtre(cbChoixOptions,cbChoixAnnees,cbChoixTypesZones,cbChoixZones,cbChoixSource );
  MadDepartements.Dept.ActiveScrollingLoad (MadDepartements.BDepartements);
end;

procedure TdetDept_references.ChargeGoogleMap;
begin
  with MadDepartements do
    frmGoogleMap.ChargeGoogleMap(MadDepartements.setDept,dept.Latitude,
                               dept.Longitude,
                               13,
                               '',
                               '',
                               Dept.Nom);
end;

end.
