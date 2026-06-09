{ 27/06/2013 23:02:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.252.131.132)  }
{ 08/06/2013 19:23:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:46:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2013 08:47:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 26/05/2013 23:43:16 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/04/2013 18:46:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 13/08/2010 22:14:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:46:03 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 17:31:30 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:32:39 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 17:48:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 01/06/2004 17:44:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UBrENG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, Db,DBGrids,
  JvDBControls,
  dbGridPlus, ComCtrls,
  ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx, JvExDBGrids, JvDBGrid,
  Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrENG = class(TAbrForm)
    procedure FormShow(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure QueryClick(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  protected
    procedure InterpreteMessage(WParam,LParam:Integer); override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure PrepareQuery; override;
  end;


implementation

uses
  CtnConsts,UMessages,UMADENR,UMADLogin,IdDictios,Dictios,
  UMAD,
  uQueryENGDlg,
//  uraveEnrDnr;
  ControlTools;

{$R *.DFM}

procedure TbrENG.ExecuteChercheLocal;
begin
  inherited;
  madENR.PrepareQueryENR(QueryChanged, True,PrepareSQLCherche('HECENR50', 'ENR'), FSQLWhereClause,'',fTypeRechercheLibre);
  QueryChanged := False;
end;

procedure TbrENG.FormCreate(Sender: TObject);
begin
  IniSection := ENRSectionDlg;
  if MadEnr = nil then
     begin
       Application.CreateForm(TMADENR, MADENR);
        MADENR.Prepare;
     end;
  inherited;
//  PrepareQuery;
end;

procedure TbrENG.FormShow(Sender: TObject);
begin
  inherited;

  if MADLogin.IsAdministrateur then
     begin
       Plus.Visible := true;
       Moins.Visible := true;
     end
   else
     begin
       Plus.Visible := false;
       Moins.Visible := false;
     end;
  BRGrid.DataSource := MadENR.SBENR;
//  ExecuteChercheLocal;
end;

procedure TbrENG.InterpreteMessage(WParam,Lparam:integer);
var
  st:string;
  Mark : TbookMark;

begin
  st := Trim (string(Lparam));
  if Length (St) < 2 then exit;
  if Wparam <> WpChercheEnregistrement then exit;
  if not (st[1] in ['0'..'9']) then
     begin
       FindStr := St;
       FindKeyFields := 'nom';
       MADENR.BENR.DisableControls;
       Mark := MADENR.BENR.GetBookMark;
       MADENR.BENR.First;
       if not FindBrowseRecord then
          begin
            MADENR.BENR.GotoBookmark (Mark);
            MADENR.BENR.FreeBookmark (Mark);
            MadENR.BENR.EnableControls;
          end;
     end;
end;

procedure TbrENG.MoinsClick(Sender: TObject);
var
  IdTmp : longint;
  IdDicTmp : longint;

begin
  inherited;
  if not Question(MADENR.ENR.Nom) then Exit;
  IdTmp := MadENR.ENR.IdAmendement;
  IdDicTmp := Dictionnaires.IDToIdSousDictio (idDic[diDicTypeAmendement],MadENR.ENR.IDTypeAmendement,stAliasHector_base);

  MadENR.ENR.ClearContent;
  Mad.SuppressLocal(MadENR.ENR,MADENR.BENR);
  DeleteItem (IdDicTmp,IdTmp);
end;


//Ajt JRO 09.02.2012 : RedMine #574
procedure TbrENG.QueryClick(Sender: TObject);
var
  QDlg : TQueryEngDlg;

begin
//  inherited;
  QDlg := TQueryENGDlg.Create (self);
  QDlg.QueryActive.Checked := FQueryActive;
  if QDlg.ShowModal = mrOk then
     begin
       FQueryActive := QDlg.QueryActive.Checked;
       PrepareQuery;
       ExecuteChercheLocal;
       //-------
//       MADENR.PrepareQueryENR (FQueryActive,PrepareSQLCherche('HECENR50', 'ENR'),FSQLWhereClause, fRechercheLibre,fTypeRechercheLibre);
     end;
  QDlg.Free;

end;

procedure TBrENG.PrepareQuery;
begin
  inherited;

end;

function TbrENG.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TbrENG.PrintClick(Sender: TObject);
begin
  inherited;
  //Provisoire 03.06.2012
(*
  frmRaveEnrDnr:=TfrmRaveEnrDnr.Create(self);
  frmRaveEnrDnr.execReport();
  frmRaveEnrDnr.Free;
  frmRaveEnrDnr:=nil;
*)
end;


end.
