{ 31/05/2014 22:31:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 25/05/2013 21:44:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/05/2013 20:11:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/05/2012 18:31:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:14:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 30/08/2005 11:25:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:37:18 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 06/05/2002 18:15:00 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
{$include Directives.pas}
unit UDetENG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, DBGrids,
  JvDBControls,
  dbGridPlus, JPSplitr, Grids, dbgridsVert,
  dbGridVertPlus, JvExDBGrids, JvDBGrid, JvExExtCtrls, JvNetscapeSplitter;

type
  TdetENG = class(TADetSimple)
    Gr: TDBControlGridVert;
    Panel1: TPanel;
    NAVIG: TDBNavigator;
    Gr2: TDBControlGrid;
    JPSplitter1: TJvNetscapeSplitter;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure OKClick(Sender: TObject);
    procedure Gr2CloseUp(Sender: TObject; FieldName: String);
  protected
    function GetModified : boolean; override;
    function getCanModify: Boolean; override;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMADENR,UMADLogin,IdDictios,DictiosCtrls,Dictios;

{$R *.DFM}

function TdetENG.GetModified : boolean;
begin
  Result := MADENR.ENR.OneModified;
end;

procedure TdetENG.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  Gr2.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TdetENG.OKClick(Sender: TObject);
var
  IdDico : longint;

begin
  inherited;
  if MADENR.ENR.Modified then
     MADENR.ENR.TransferToDataset (MADENR.BENR);

  IdDico := Dictionnaires.IDToIdSousDictio (idDic[didicTypeAmendement],MADENR.ENR.IdTypeAmendement,MADENR.ENR.AliasDatabase);
//  Dictios.CreateNewItem (IdDico,MADENR.ENR.IdAmendement,Dictionnaires.IdToLibelle (MADENR.ENR.IdTypeAmendement,MADENR.ENR.IdAmendement),'',0,idDic[didicSocietePhyto],MADENR.ENR.IdSociete,0);
  Dictios.CreateNewItem (IdDico,MADENR.ENR.IdAmendement,MADENR.ENR.Nom,'',MADENR.ENR.IdUnite,idDic[didicSocietePhyto],MADENR.ENR.IdSociete,0,true);
  if MADENR.ENR.OneModified then
     MADENR.ENR.Modified := True;
  MADENR.ENR.Store;
// Mise à jour du dictionnaires
end;

function TDetENG.getCanModify: Boolean;
begin
  Result := MADLogin.IsAdministrateur;
end;

procedure TdetENG.Gr2CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
(*
  if UpperCase(FieldName) = 'IDELEMENT' then
     FillIdUnite (Sender,MADENR.setENR);
*)
end;

end.
