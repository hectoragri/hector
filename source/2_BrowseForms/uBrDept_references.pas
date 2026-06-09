{ 24/04/2016 20:58:19 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 02:42:25 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 00:05:57 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/12/2015 00:39:01 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 26/11/2015 22:49:31 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 26/08/2015 23:53:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.18)  }
{ 14/07/2015 23:16:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 00:19:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 08/07/2015 22:55:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 02/07/2015 23:12:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 08/06/2013 19:22:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:09 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:44:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:21 (GMT+2:00) > [escriou2] checked in   }
unit uBrDept_references;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UABRFORM, Vcl.Menus, IniManager,
  Vcl.Grids, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx, AdvCombo,
  Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrDept_references = class(TAbrForm)
    btnImportation: TToolButton;
    OpenDialog: TOpenDialog;
    btnExport: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnImportationClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
  private
    { Déclarations privées }
  protected
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
  end;

const
  CommunesSectiondlg ='QUERYDEPARTEMENTS';

implementation

{$R *.dfm}

uses
  uMadDepartements,uMad,
  uMadLogin,uMadLoginHector,
  UQueryDEPDlg,Dictios,IdDictios;

procedure TbrDept_references.btnExportClick(Sender: TObject);
var
	QDlg : TQueryDEPDlg;
  s : string;

begin
	QDlg := TQueryDEPDlg.Create (self);
	try
  	QDlg.FCodeRegion := (MadLogin as TMadLoginHector).CodeRegion;
		if QDlg.ShowModal = mrOk then
			 begin
				 QueryChanged := QDlg.FQueryChanged;
//				 if QueryChanged then
						begin
                with qDLG do
                begin
                  s := MadDepartements.Filtre(cbChoixOptions,cbChoixAnnees,cbChoixTypesZones,cbChoixZones,cbChoixSource,'det');
                  if s <> '' then
                     s := ' where '+s;
                  MadDepartements.Exporte (s);
                end;
						end;
			 end;
	finally
		FreeAndNil(QDlg);
	end;
end;

procedure TbrDept_references.btnImportationClick(Sender: TObject);
begin
  inherited;
  if not MadLogin.Param.isAdministrateur then exit;
  OpenDialog.FilterIndex := IniManager.ReadValueAsInteger (IniManager.NomSection ,'REFIMPORTFILTERINDEX',1);

  if not OpenDialog.Execute then exit;
  IniManager.WriteValueAsInteger(IniManager.NomSection ,'REFIMPORTFILTERINDEX',OpenDialog.FilterIndex);
  MadDepartements.ImporterFichier (OpenDialog.FileName,true,nil,';',false);
end;

procedure TbrDept_references.ExecuteChercheLocal;
begin
  inherited;
  MadDepartements.PrepareQueryDepartements(QueryChanged, True,PrepareSQLCherche('DEPT_BETTERAVE', 'DEPT'),0,'');
  QueryChanged := False;
end;

procedure TbrDept_references.FormCreate(Sender: TObject);
begin
  IniSection := CommunesSectiondlg;
  if MadDepartements = nil then
     begin
       Application.CreateForm(TMadDepartements, MadDepartements);
       MadDepartements.Prepare;
     end;
  inherited;
//  PrepareQuery;
end;

procedure TbrDept_references.FormShow(Sender: TObject);
begin
  if BrGrid.Datasource = nil then
     BrGrid.Datasource := MadDepartements.SBDepartements;
  inherited;
end;

procedure TbrDept_references.MoinsClick(Sender: TObject);
begin
  inherited;
  with MadDepartements do
	begin
    if not Question (Dept.Nom)then exit;
    Mad.SuppressLocal(Dept,BDepartements);
  end;
end;

function TbrDept_references.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

end.
