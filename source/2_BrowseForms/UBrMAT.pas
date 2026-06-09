{ 08/06/2013 19:23:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/06/2013 23:24:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:13:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:47:20 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:33:47 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 15/03/2004 18:25:35 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UBrMAT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus, ComCtrls,
  ToolWin, StdCtrls, Wizard, ExtCtrls, UMessages,PageControlEx,
  JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TBrMAT = class(TAbrForm)
    procedure FormShow(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure InterpreteMessage(WParam,LParam:Integer); override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
  end;

const
  MATSectiondlg = 'QUERYMAT';

implementation

uses
  DB,UMad,UMADTPR,UMADlogin;

{$R *.DFM}

procedure TbrMAT.InterpreteMessage(WParam,Lparam:integer);
var
 St : string;
 Mark : TBookMark;
 D : TDataset;

begin
  St := string (LParam);
  if Trim (st) = '' then exit; //vide
  if Wparam <> WpChercheEnregistrement then exit;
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

procedure TbrMAT.MoinsClick(Sender: TObject);
begin
  inherited;
  if not Question (MadTPR.MAT.Nom)then exit;
  Mad.SuppressLocal(MadTPR.MAT,MADTPR.BMAT);
end;

function TBrMAT.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TbrMAT.FormShow(Sender: TObject);
begin
  inherited;
//  MAD.BMATAfterScroll(MAD.BMAT);
  if MADLogin.IsAdministrateur then
     begin
       Plus.Visible := true;
       Moins.Visible := true;
     end
   else
     begin
       Plus.Visible:=false;
       Moins.Visible:=false;
     end;
  BRGrid.DataSource := MADTPR.SBMAT;
end;

procedure TBrMAT.ExecuteChercheLocal;
begin
  inherited;
  MADTPR.PrepareQueryMAT(QueryChanged,FQueryActive,PrepareSQLCherche('HECMAT50', 'MAT'));
//  MADTPR.PrepareQueryMAT(QueryChanged, FQueryActive,'');
  QueryChanged := False;
end;

procedure TBrMAT.FormCreate(Sender: TObject);
begin
  IniSection := MATSectiondlg;
  inherited;
  PrepareQuery;
end;

end.
