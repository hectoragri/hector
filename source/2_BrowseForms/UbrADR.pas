{ 27/06/2013 23:01:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.252.131.132)  }
{ 08/06/2013 19:22:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:45:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2013 23:14:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2013 08:47:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 26/05/2013 23:42:58 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:44:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/01/2011 00:50:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 13/08/2010 22:14:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 01/03/2010 23:04:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.12)  }
{ 27/05/2008 13:27:31 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 27/05/2008 13:25:28 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 13/05/2005 18:05:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:46:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 16:24:37 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:30:20 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UbrADR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids,Db, DBGrids,
	dbGridPlus,UMAD, UMessages,UMessagesDialogs,IniManager,
  JvDBControls,PageControlEx, JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo,
	HistoryCombo, Vcl.DBCtrls;

type

  TBrADR = class(TAbrForm)
    procedure MoinsClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QueryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Protected
    procedure InterpreteMessage(Wparam,LParam:integer); override;
    procedure ExecuteChercheLocal; override;
  private
		{ Déclarations privées}
		FAccesRegionOnly : Integer;
		FDroitAcces : Integer;
		FTypeQuery : Integer;
		FRechercheLibre : string;
	public
		{ Déclarations publiques}
		procedure PrepareQuery; override;
	end;

implementation

uses
  ctnConsts,UMADLookup, UMADADR,UQueryADRDlg,
  uMadLogin, uMadLoginHector,ControlTools;

{$R *.DFM}

procedure TbrADR.InterpreteMessage(WParam,Lparam:integer);
var
  st : string;
  Mark : TbookMark;

begin
  st := Trim (string(Lparam));
  if Length (St) < 2 then exit;
  if Wparam <> WpChercheEnregistrement then exit;
  with MadAdr do
  begin
    if not (st[1] in ['0'..'9']) then
       begin
         FindStr := St;
         FindKeyFields := 'nom';
         BAdr.DisableControls;
         Mark := BAdr.GetBookMark;
         BAdr.First;
         if not FindBrowseRecord then
            begin
              BAdr.GotoBookmark (Mark);
              BAdr.EnableControls;
            end;
         BAdr.FreeBookmark (Mark);
       end
     else
       begin
         BAdr.locate('IdAdresse',St,[LoPartialKey]);
         BAdr.EnableControls;
         BAdr.AfterScroll(BAdr);
       end;
  end;
end;


procedure TBrADR.PrepareQuery;
var
	LTemp : TStringList;
  i : integer;
	P : integer;
	sSQLFiltre : string;

begin
	inherited;
	with IniManager do
	 Try  {Lecture du .INI}     //l'écriture du fichier .INI est faite par la boîte de dialogue de la fiche UQueryBIBDlg
			 FQueryActive := ReadValueAsBoolean(ADRSectiondlg, 'queryactive', False);
			 FAccesRegionOnly := ReadValueAsInteger(ADRSectiondlg, 'accesregiononly', 0);
			 FDroitAcces := ReadValueAsInteger(ADRSectiondlg, 'droitacces', FDroitAcces);
			 FTypeQuery := ReadValueAsInteger(ADRSectiondlg, 'typerecherche', 0);
			 FRechercheLibre := ReadValue(ADRSectiondlg, 'rechercheLibre', '');
			 FFiltreActive := ReadValueAsBoolean(ADRSectiondlg, 'filtreactive', False);
	 except
	 end;
	InitToolBar;
	FSQLWhereClause.Clear;
	if FQueryActive then
	 begin
		 if FAccesRegionOnly = 0 Then
					 FSQLWhereClause.Add('adr.coderegion='''+(MADLogin as TMadLoginHector).CodeRegion+'''')
	 end;
end;


procedure TBrADR.MoinsClick(Sender: TObject);
begin
  inherited;
	if MadLookup.GetEXPExistforIdAdresse (MadAdr.ADRBaseAdresses.IdAdresse) then
		 ShowMessage(SExistenceExploitation)
    else
     with MadAdr do
		 begin
       if not Question (ADRBaseAdresses.nom)then exit;
       Mad.SuppressLocal (ADRBaseAdresses,BAdr);
       ADRBaseAdresses.ClearContent;
       MadLookup.Refresh ('adr');
     end;
end;


procedure TBrADR.ExecuteChercheLocal;
Var
	sSQLCherche : AnsiString;
begin
	inherited;
	sSQLCherche := PrepareSQLCherche('HECADR50', 'ADR');
	MADADR.PrepareQueryADR(MADADR.BADR, QueryChanged, FQueryActive, sSQLCherche, FSQLWhereClause, FTypeQuery, FRechercheLibre, FAccesRegionOnly, FDroitAcces);
  QueryChanged := False;
end;

procedure TBrADR.FormCreate(Sender: TObject);
begin
  IniSection := ADRSectiondlg;
	inherited;
end;

procedure TBrADR.FormDestroy(Sender: TObject);
begin
  MADAdr.ADRBaseAdresses.Active := false;
	inherited;
 end;

procedure TBrADR.FormShow(Sender: TObject);
begin
  inherited;
  if BrGrid.Datasource = nil then
     BrGrid.Datasource := MADAdr.SBADR;
end;


procedure TBrADR.QueryClick(Sender: TObject);
var
	QDlg : TQueryADRDlg;
	OldCursor : TCursor;

begin
	QDlg := TQueryADRDlg.Create (self);
	QDlg.FCodeRegion := (MadLogin as TMadLoginHector).CodeRegion;
	try
		if QDlg.ShowModal = mrOk then
			 begin
				 QueryChanged := QDlg.FQueryChanged;
				 if QueryChanged then
						begin
							OldCursor := Screen.Cursor;
							Screen.Cursor := CrHourGlass;
							try
								PrepareQuery; //Lecture des paramètres dans le fichier .INI  et preparation de FSQLWhereClause
								ExecuteChercheLocal;
							finally
								Screen.Cursor := OldCursor;
							end;
						end;
			 end;
	finally
		FreeAndNil(QDlg);
	end;
end;

end.
