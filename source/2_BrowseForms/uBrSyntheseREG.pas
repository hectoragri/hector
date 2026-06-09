{ 11/12/2014 23:22:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 13/08/2010 22:11:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/11/2005 15:45:24 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:50:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:35:19 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 11:09:59 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 10:57:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 07/10/2004 14:04:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 23/09/2004 19:01:22 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 15/09/2004 18:32:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 15/09/2004 17:29:49 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 14/09/2004 18:34:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit uBrSyntheseREG;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx,
  JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrSyntheseREG = class(TAbrForm)
    btnExporter: TToolButton;
    procedure btnExporterClick(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  protected
		function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
    procedure PrepareQuery; override;
  end;

const
  REGSYNSectiondlg = 'QUERYSYNTHESEREG';


implementation

{$R *.dfm}
uses
  uMadReg, UMADLogin,uMadLoginHector, UMAD;

procedure TBrSyntheseREG.ExecuteChercheLocal;
begin
  inherited;
  MADREG.PrepareQueryREGSyn (QueryChanged, FQueryActive,PrepareSQLCherche('HECREGSYN', 'REGSYN'), FSQLWhereClause,fRechercheLibre,fTypeRechercheLibre);
  QueryChanged := False;
end;

procedure TBrSyntheseREG.FormCreate(Sender: TObject);
begin
  IniSection := REGSYNSectionDlg;
  if MadReg = nil then
     begin
       Application.CreateForm(TMADREG, MADREG);
       MADREG.Prepare;
     end;
  inherited;

//  PrepareQuery;
end;

procedure TBrSyntheseREG.PrepareQuery;
begin
  inherited;

end;

function TbrSyntheseREG.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;


procedure TbrSyntheseREG.btnExporterClick(Sender: TObject);
begin
  inherited;
  MadReg.ExporteSyntheseRegroupement;
end;

procedure TbrSyntheseREG.MoinsClick(Sender: TObject);
var
  Utilisateur : longint;
  
begin
  inherited;
  if MADLogin.IsAdministrateur then
     Utilisateur := 0
   else
     Utilisateur := MADLogin.IdUtilisateur;

   if (Utilisateur <> 0) and (MadREG.Regsyn.IdAuteur <> 0) and (MadREG.Regsyn.IdAuteur <> Utilisateur) then
      ShowMessage ('Vous n''êtes pas propriétaire de la synthèse de regroupement ')
      else
        If Question (MadREG.Regsyn.IdentObj) then
           begin
             Mad.SuppressLocal(MadREG.REGsyn,MadREG.BREGsyn);
(*
             MadREG.REGsyn.Suppress;
             MadREG.REGsyn.ClearAllContent;
{$ifndef UseBDE}
             if not MADREG.BREGsyn.Transaction.inTransaction then
                MADREG.BREGsyn.Transaction.Active := true;
             MADREG.BREGsyn.Transaction.CommitRetaining;
{$endif}
             MadREG.BREGsyn.Delete; //On est en cache plus un TUpdateSQL
             try
               MADREG.BREGsyn.ApplyUpdates; //Envoie sur serveur
             except
             end;
{$ifdef UseBDE}
             MADREG.BREGsyn.CommitUpdates;
{$else}
             MADREG.BREGsyn.Transaction.CommitRetaining;
{$endif}
*)
          end;

end;

procedure TbrSyntheseREG.FormShow(Sender: TObject);
begin
  inherited;
  BRGrid.DataSource := MadREG.SBREGSYN;

  if (MADLogin.IsAdministrateur or
      (MADLogin as TMadLoginHector).IsAdministrateurSAS) then
      begin
      end
    else
  if (MADLogin as TMadLoginHector).IsDelegation then
     begin
       Plus.Visible := false;//empêche d'appeler l'expert de création Regroupements
       Moins.Visible := false;
     end;

end;

end.
