{ 07/03/2016 23:02:51 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/06/2014 15:51:00 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 19/08/2013 23:06:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2013 00:04:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 19:23:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:46:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:30 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/04/2013 23:12:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/02/2012 20:54:56 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/01/2011 00:14:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 02/01/2011 00:50:37 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 13/12/2010 23:31:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/12/2010 10:55:46 (GMT+1:00) > [escriou2] checked in   }
unit UBrParcelles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UABRFORM, Menus, IniManager, Grids, DBGrids, JvExDBGrids, JvDBGrid,
  dbGridPlus, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx,
	AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls,UMessagesDialogs;

type
  TBrPAR = class(TAbrForm)
    btnExportSHP: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure btnExportSHPClick(Sender: TObject);
  private
    { Déclarations privées }
    FAnnees : string;
  protected
    procedure DoQueryClick; override;
    procedure InterpreteMessage(Wparam,LParam:integer); override;
    procedure OpenDataset; override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
    ConnectedBase : string;
    procedure PrepareQuery; override;
  end;


implementation

{$R *.dfm}
uses
  uMadExp,ControlTools,CtnSysTools,
  uMadLookup,CtnHecPar50Lib,uQueryPARDlg;

procedure TbrPAR.InterpreteMessage (WParam,LParam:Integer);
var
  st : string;

begin
  if LParam <> 0 then
     St := String(LParam)
   else
     St := '';

//  if St = 'BPARCELLES' Then
     begin
       ConnectedBase := 'PAR';
       MadExp.ConnectBasePar;
     end;

end;

procedure TBrPAR.MoinsClick(Sender: TObject);
var
  Par : TCustCtnHecPar50;

begin
  inherited;
  Par := MadExp.PARBasePAR;
  if MADLookup.GetBIBExistforIdentObjParc(Par.IdentObjPar) then
     begin
			 //ShowMessage ('Cette parcelle est utilisée par un essai. Impossible de la supprimer.');
			 ShowMessage(SExistencePAREssais);
       exit;
     end;

  if MadLookup.GetLOCExistforIdentobj (Par.IdentObjPar) then
		 //ShowMessage ('Des informations sont liées à cette parcelle. Impossible de la supprimer.')
		 ShowMessage(SExistencePARInformation)
	 else
     begin
       if Question(MADExp.PARbasePAR.NOM) then
          begin
            MADExp.SupprimeParcelleBaseParcelle(Par);
            MADExp.BPAR.Delete;
          end;
     end;
end;


procedure TBrPAR.OpenDataset;
begin
  MADExp.BPAR.Active := true;
end;

procedure TBrPAR.ExecuteChercheLocal;
begin
  inherited;
	MADExp.PrepareQueryPAR (QueryChanged, FQueryActive,PrepareSQLCherche('HECPAR50', 'PAR'), FSQLWhereClause,0,fRechercheLibre);
  QueryChanged := False;
end;

procedure TBrPAR.FormCreate(Sender: TObject);
begin
  IniSection := PARSectionDlg;
  inherited;
end;

procedure TBrPAR.FormDestroy(Sender: TObject);
begin
  MadExp.DisConnectBasePar;
  inherited;
end;

procedure TBrPAR.FormShow(Sender: TObject);
begin
  inherited;
  ConnectedBase := 'PAR';
  brGrid.Datasource := MADExp.SBPAR;
end;

procedure TBrPAR.PrepareQuery;
var
  LTemp : TStringList;
  i : integer;
  P : integer;
  s : string;

begin
  FSQLWhereClause.Clear;
  with IniManager do
  TRY  {Ecriture ds INI}
    FAnnees := ReadValue(PARSectionDlg,'Années',FAnnees);
  except
  end;
  if FQueryActive then
     begin
       if FAnnees <> '' then
          begin
            LTemp := TStringList.Create;
            try
              GetDelimitedText(LTemp,FAnnees);
              for i := 0 to LTemp.count-1 do
              begin
                if i = 0 then
                   FSQLWhereClause.Add ('(par.Annee='''+LTemp [i]+'''')
                 else
                   FSQLWhereClause.Add (' or par.Annee='''+LTemp [i]+'''');
              end;
              FSQLWhereClause.Add (')');
             finally
               LTemp.Free;
             end;
          end;

     end;
  inherited;
//  InitToolBar;
end;

function TBrPAR.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TBrPAR.PrintClick(Sender: TObject);
begin
//	SendMessage(Application.MainForm.Handle,WM_SHOWQUICKREPORT,wpShowRapportBIB,0);
//  inherited;
end;

procedure TBrPAR.btnExportSHPClick(Sender: TObject);
var
  oldActive : boolean;

begin
  inherited;
  oldActive := MADEXP.BPAR.Active;
  try
    MadEXP.ExportListeParcellesSHP (MadEXP.BPAR);
  finally
  end;
end;

procedure TBrPAR.DoQueryClick;
var
  QDlg : TQueryPARDlg;
  s : string;

begin
	QDlg := TQueryPARDlg.Create (self);
  try
		QDlg.QueryActive.Checked := FQueryActive;
    if QDlg.ShowModal = mrOk then
       begin
				 FQueryActive := QDlg.QueryActive.Checked;
				 FRechercheLibre := QDlg.edtRechercheLibre.Text;
				 PrepareQuery;
				 if QDlg.FQueryChanged then
							ExecuteChercheLocal;
			 end;
	finally
		QDlg.Free;
	end;

end;

end.
