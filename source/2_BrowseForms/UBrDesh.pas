{ 08/06/2013 23:49:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 19:22:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:46:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/04/2012 17:28:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:13:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:55:54 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:31:04 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/01/2002 17:27:01 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 02/01/2002 16:43:25 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{$include directives.pas}
unit UBrDesh;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus, ComCtrls,
  ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx,UMessages,
  JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrDesh = class(TAbrForm)
    Assistant: TToolButton;

    procedure MoinsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AssistantClick(Sender: TObject);
  protected
    procedure InterpreteMessage(Wparam,LParam:integer); override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMAd,UMADDesh,DB, UMADLogin, UExpertBetsy;

{$R *.DFM}

procedure TbrDesh.MoinsClick(Sender: TObject);
begin
  inherited;
  if not Question(IntToStr(MADDESH.BETDES.IdTribu)) then Exit;
  Mad.SuppressLocal(MadDESH.BETDES,MadDESH.BDESH);

(*
  MadDESH.BETDES.Suppress;
  MadDESH.BETDES.ClearContent;
  MadDESH.BDESH.Delete;
  try
    MADDESH.BDESH.ApplyUpdates; //Envoie sur serveur
    MADDESH.BDESH.Transaction.CommitRetaining;
  except
  end;
*)
end;

function TbrDesh.PrepareSQLCherche(const ATableName,AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TbrDesh.InterpreteMessage(WParam,Lparam:integer);
var
  st : string;
  Mark : TbookMark;

begin
  if WParam <> WpChercheEnregistrement then exit;
  st := Trim (string(Lparam));
  if Length (St) < 1 then exit;
  with MadDesh do
  begin
    FindStr := St;
    FindKeyFields := 'tribu';
    BDesh.DisableControls;
    Mark := BDesh.GetBookMark;
    BDesh.First;
    if not FindBrowseRecord then
       begin
         BDesh.GotoBookmark (Mark);
         BDesh.EnableControls;
       end;
    BDesh.FreeBookmark (Mark);
  end;
end;

procedure TbrDesh.ExecuteChercheLocal;
begin
  inherited;
  madDesh.PrepareQueryDesh(QueryChanged, True,PrepareSQLCherche('HECBETDES50', 'DES'),FSQLWhereClause ,FRechercheLibre, fTypeRechercheLibre);
  QueryChanged := False;
end;

procedure TbrDesh.FormCreate(Sender: TObject);
begin
 IniSection := 'QUERYDESH';
 if MadDesh = nil then
    begin
      Application.CreateForm(TMADDESH, MADDESH);
      MADDESH.Prepare;
    end;

  inherited;
  BRGrid.DataSource := MadDesh.SBDesh;
end;

procedure TbrDesh.FormShow(Sender: TObject);
begin
  inherited;
  //
  if MADLogin.IsAdministrateur then
    Assistant.Visible := True
  else
    Assistant.Visible := False;
end;

procedure TbrDesh.AssistantClick(Sender: TObject);
var
  ExpertBetsy : TExpertBetsy;

begin
  inherited;
//

  try
    ExpertBetsy := TExpertBetsy.Create (self);
    ExpertBetsy.Show;
  finally
    // ExpertCorrection.free;
  end;

end;

end.
