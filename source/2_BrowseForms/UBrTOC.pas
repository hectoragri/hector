{ 08/12/2014 00:00:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 08/06/2013 19:23:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:54 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2012 20:51:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:15:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:47:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 13:49:02 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:36:01 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{$include directives.pas}
unit UBrTOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids,db,DBGrids,
  dbGridPlus,UMAD,UMessages,UMessagesDialogs, IniManager,
  JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo,
  Vcl.DBCtrls;

type
  TBrTOC = class(TAbrForm)
    procedure MoinsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  protected
    procedure InterpreteMessage(Wparam,Lparam:integer); override;
    procedure OpenDataset; override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
  end;



implementation

{$R *.DFM}

uses
  uMadLookup,UMadLogin,ctnconsts;

 {Lit la chaîne renvoyée par Main quand SeekDLG se ferme}
procedure TbrTOC.InterpreteMessage(WParam,Lparam:integer);
var
  St:String;
  Z:Boolean;

begin
  St := string(lParam);
  if (St= TVStrInfosProtocole) or (St='') then Exit;

  if Length(st) = 3 then
     z := MAD.Btoc.locate('Codeprotocole',st,[LoCaseinsensitive])
   else
     begin
       if length(st)=5 then
          st:=st+'$$#';
       z:=Mad.BTOC.locate('IdentObj',St,[LoCaseInsensitive]);
     end;
   if not z then
      ShowMessage('Pas de protocole "'+St+'" dans la base de données.');
end;

procedure TBrTOC.MoinsClick(Sender: TObject);
var
 st:Longint;
 s : string;

begin
  inherited;
  st:=MAD.TOC.IdRecord;
  s:=MAD.TOC.Identobj;
  if Question(ConCat(Mad.Toc.Annee,' - ',Mad.Toc.codeprotocole,' - ',mad.Toc.rubrique))=False then exit;
     begin
       {? Code de vérification de possibilité de faire}

       if MADLookup.GetBIBExistforIdentobjToc(s) then
          begin
            ShowMessage(SEssaisReference);
            exit;
          end;

       Mad.ESS.Suppress;

			 //Supprime la fiche protocole
       Mad.SuppressLocal (Mad.TOC,Mad.BTOC);
       MadLookup.Refresh ('toc');
     end;
end;

procedure TBrTOC.FormShow(Sender: TObject);
var
  l : longint;
  s : string;

begin
  inherited;
  If BRgrid.dataSource = nil then
     BRGrid.DataSource:=MAD.SBTOC;

exit;
  l := Mad.bib.IdProtocole;
  s := mad.BIB.identobjtoc;
  inherited;
(*
  ExecuteChercheLocal;
  Try
    If l <> 0 Then
       begin
         Mad.BToc.Active := true;
//         Mad.BToc.Locate('IDRECORD',l,[LoCaseInsensitive]);
         Mad.BToc.Locate('IDENTOBJ',s,[LoCaseInsensitive]);
{$ifdef UseFIBFibPlus}
         Mad.BTocAfterScroll(Mad.BToc);
{$endif}
       end;
  Except
  end;
*)
end;

procedure TBRToc.OpenDataset;
var
  l : longint;
  s : string;

begin
  inherited;
//  if BRgrid.DataSource = nil then
//     BRGrid.DataSource := MAD.SBTOC;
  l := Mad.bib.IdProtocole;
  s := mad.BIB.identobjtoc;
  inherited;
  try
    If l <> 0 Then
       begin
         Mad.BToc.Active := true;
//         Mad.BToc.Locate('IDRECORD',l,[LoCaseInsensitive]);
         Mad.BToc.Locate('IDENTOBJ',s,[LoCaseInsensitive]);
{$ifdef UseFIBFibPlus}
         Mad.BTocAfterScroll(Mad.BToc);
{$endif}
       end;
  except
  end;
end;

procedure TBrTOC.ExecuteChercheLocal;
begin
  inherited;
  mad.PrepareQueryTOC(QueryChanged, True,PrepareSQLCherche('HECTOC50', 'TOC'), fTypeRechercheLibre,FRechercheLibre);
  QueryChanged := False;
end;

function TBrTOC.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TBrTOC.FormCreate(Sender: TObject);
begin
  IniSection := 'QUERYTOC';
  inherited;
  Acces(MadLogin.Param.isAdministrateur);
  PrepareQuery;
end;

end.
