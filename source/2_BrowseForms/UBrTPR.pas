{ 07/11/2015 15:51:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 08/06/2013 19:23:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:47:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:58 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:14:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:48:16 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 12:00:08 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:36:16 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/10/2004 11:24:06 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/06/2004 17:45:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include Directives.pas}
unit UBrTPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, DB,DBGrids,
  JvDBControls,
  dbGridPlus, ComCtrls,
  CtnConsts,ToolWin, StdCtrls, Wizard, ExtCtrls,UMessages, PageControlEx,
  JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrTPR = class(TAbrForm)
    procedure FormShow(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BrGridMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure BrGridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BrGridMouseUp(Sender: TObject; Button: TMouseButton;Shift: TShiftState; X, Y: Integer);
  protected
    procedure DoQueryClick; override;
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
  Dictios,IdDictios,UMad,UMADTPR,
  ControlTools,uQueryTPRDlg, UMADLOGIN;

{$R *.DFM}


procedure TbrTPR.InterpreteMessage(WParam,Lparam:integer);
var
 St : string;
 Mark : TBookMark;
 D : TDataset;

begin
  St := string (LParam);
  if Trim (st) = '' then exit; //vide

  case wparam of
    WpChercheEnregistrement :
      begin
        if not (st[1] in ['0'..'9']) then
           begin
             FindStr := St;
             FindKeyFields := 'nom';
             try
               D := BrGrid.Datasource.Dataset;
             except
               exit;
             end;

             D.DisableControls;
             Mark := D.GetBookMark;
             D.First;
             if not FindBrowseRecord then
                begin
                  D.GotoBookmark (Mark);
                  D.FreeBookmark (Mark);
                  D.EnableControls;
                end;
           end
         else
           begin
             D.locate('Identobj',St,[LoPartialKey]);
             D.EnableControls;
             D.AfterScroll(D);
           end;
      end;
  end;
end;

procedure TbrTPR.BrGridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
 //  self.SetFocus;
end;

procedure TbrTPR.BrGridMouseDown(Sender: TObject; Button: TMouseButton;  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  // self.SetFocus;
end;

procedure TbrTPR.BrGridMouseUp(Sender: TObject; Button: TMouseButton;  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
 // self.setfocus;
end;

procedure TbrTPR.ExecuteChercheLocal;
begin
  inherited;
   MADTPR.PrepareQueryTPR (QueryChanged, FQueryActive,PrepareSQLCherche('HECTPR50', 'TPR'), FSQLWhereClause,fRechercheLibre,fTypeRecherchelibre);
   QueryChanged := False;
end;

procedure TbrTPR.FormCreate(Sender: TObject);
begin
  IniSection := TPRSectiondlg;

  inherited;
  PrepareQuery;
end;

procedure TbrTPR.FormShow(Sender: TObject);
begin
  inherited;
  if MadTpr = nil then
     begin
       Application.CreateForm(TMADTPR, MADTPR);
       MADTPR.Prepare;
     end;

  if MadLogin.Param.IsAdministrateur then
     begin
       Plus.Visible := true;
       Moins.Visible := true;
     end
   else
     begin
       Plus.Visible:=false;
       Moins.Visible:=false;
     end;

   PrepareQuery;

  BRGrid.DataSource := MADTPR.SBTPR;
end;

procedure TbrTPR.MoinsClick(Sender: TObject);
var
  IdTmp : longint;
  IdDicTmp : longint;

begin
  inherited;
  if not Question(MADTPR.TPR.Nom) then exit;
  IdTmp := MadTPR.TPR.IdElement;
  IdDicTmp := Dictionnaires.IDToIdSousDictio (idDic[diDicProduitPhyto],MadTPR.TPR.IDTypeProduit,stAliasHector_base);
  try
    if IdTmp = 0 then
       StrToInt (MadTPR.TPR.IdentObj);
  except
    IdTmp := 9999;
  end;

  Mad.SuppressLocal (MadTPR.TPR,MadTPR.BTPR);
  DeleteItem (IdDicTmp,IdTmp);
end;

procedure TbrTPR.DoQueryClick;
var
  QDlg : TQueryTPRDlg;

begin
  QDlg := TQueryTPRDlg.Create (self);
  try
    QDlg.QueryActive.Checked := FQueryActive;
    if QDlg.ShowModal = mrOk then
       begin
         FQueryActive := QDlg.QueryActive.Checked;
         PrepareQuery;
         ExecuteChercheLocal;
       end;
  finally
    QDlg.Free;
  end;
end;

procedure TBrTPR.PrepareQuery;
begin
  inherited;

end;

function TbrTPR.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

end.
