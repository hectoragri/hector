{ 14/02/2017 22:24:09 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.118)  }
{ 12/11/2014 18:57:46 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 14/06/2013 17:31:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 08/06/2013 19:23:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/06/2013 15:58:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 30/05/2013 17:33:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 29/05/2013 23:37:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:35 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/04/2013 18:46:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 16/04/2013 23:12:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/04/2013 17:13:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 12/01/2012 20:51:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/11/2006 10:50:56 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:47:36 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:34:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 15/09/2004 18:32:32 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 14/09/2004 18:34:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UBrREG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids, DBGrids,
  dbGridPlus,Db, DBCtrls,UMessages, IniManager,
  JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo;

type
  TBrREG = class(TAbrForm)
    btnAnalysReg: TToolButton;
    procedure MoinsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAnalysRegClick(Sender: TObject);
		procedure PlusClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
	protected
    procedure doQueryClick; override;
   procedure InterpreteMessage(Wparam,LParam:Integer); override;
		function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    procedure PrepareQuery; override;
  end;



implementation

{$R *.DFM}

uses
  UMad,UMadLogin,UMADREG,UQueryREGdlg;

procedure TbrREG.InterpreteMessage(Wparam,Lparam:integer);
var
 St:String;
 Z:Boolean;

begin
  St := Trim(String(LParam));
  if length(st) < 1 then exit;
  z := MadREG.BREG.locate('IdentObj',St,[LoCaseInsensitive,LoPartialKey]);
  if not z then
     ShowMessage('Pas de Regroupement "'+St+'" dans la base de données.');
end;

procedure TBrREG.MoinsClick(Sender: TObject);
var
  Utilisateur : longint;

begin
  inherited;
  if MadLogin.Param.IsAdministrateur then
     Utilisateur := 0
   else
     Utilisateur := MadLogin.Param.IdUtilisateur;

   if (Utilisateur <> 0) and (MadREG.Reg.IdAuteur <> 0) and (MadREG.Reg.IdAuteur <> Utilisateur) then
      ShowMessage ('Vous n''êtes pas propriétaire du regroupement ')
      else
        If Question (MadREG.Reg.IdentObj) then
           begin
             Mad.SuppressLocal(MadREG.REG,MadREG.BREG);
          end;
end;

procedure TBrREG.ExecuteChercheLocal;
begin
  inherited;
  MADREG.PrepareQueryREG (QueryChanged, FQueryActive,PrepareSQLCherche('HECREG50', 'REG'), FSQLWhereClause,fRechercheLibre,fTypeRechercheLibre);
  QueryChanged := False;
end;

procedure TBrREG.FormCreate(Sender: TObject);
begin
  IniSection := REGSectionDlg;
  if MadReg = nil then
     begin
       Application.CreateForm(TMADREG, MADREG);
       MADREG.Prepare;
     end;
  inherited;

//  PrepareQuery;
end;

procedure TBrREG.FormShow(Sender: TObject);
begin
  inherited;
  BRGrid.DataSource := MADREG.SBREG;

  if (MadLogin.Param.IsAdministrateur
     or MadLogin.Param.isITB
     or MadLogin.Param.IsAdministrateurSAS
     or MadLogin.Param.IsAdministrateurTEREOS
     or MadLogin.Param.IsAdministrateurSLS
     or MadLogin.Param.IsAdministrateurCRISTAL) then
      begin
      end
    else
  if MadLogin.Param.IsDelegation then
     begin
       Plus.Visible := false;//empêche d'appeler l'expert de création Regroupements
       Moins.Visible := false;
     end;
end;

procedure TBrREG.btnAnalysRegClick(Sender: TObject);
begin
	inherited;
	SendMessage (Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertAnalyseREG);
end;

procedure TBrREG.PlusClick(Sender: TObject);
begin
//  inherited;
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,wpCreateNewReg,0);
end;

procedure TBrREG.PrepareQuery;
begin
  inherited;

end;

function TBrREG.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;


procedure TBrREG.DoQueryClick;
var
  QDlg: TQueryREGDlg;

begin
//  inherited;
  QDlg := TQueryREGDlg.Create (self);
  try
    QDlg.QueryActive.Checked := FQueryActive;
    if QDlg.ShowModal = mrOk then
       begin
         FQueryActive := QDlg.QueryActive.Checked;
         PrepareQuery;
         //-------
         ExecuteChercheLocal;
       end;
  finally
    QDlg.Free;
  end;
end;

end.
