{ 26/04/2013 11:27:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 19/06/2012 00:21:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/03/2012 21:55:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/03/2012 19:52:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UdetFILTRE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADETFORM, IniManager, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.DBCtrls, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, Vcl.Grids,
  dbgridsVert, dbGridVertPlus, PageControlEx, JvExExtCtrls, JvNetscapeSplitter,
  Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus;

type
  TDetFILTRE = class(TADetSimple)
    grBrFiltre: TDBControlGrid;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    grFiltre: TDBControlGridVert;
    Navig: TDBNavigator;
    procedure OKClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure NavigBeforeAction(Sender: TObject; Button: TNavigateBtn);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation
 uses
  CtnConsts,CtnDbTools,
  CtnSysTools,Constantes,ObjetsStatutLib, UMAP,
  DBDateTime,uMessagesDialogs,
  uMadLoginHector,dictios,IdDictios,uMadFiltre,
  ControlTools;

{$R *.dfm}

procedure TDetFILTRE.NavigBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  grBrFiltre.EndEdit;
  case Button of
    nbInsert :
      begin
        try
          GrBrFiltre.UnselectAll;
          (sender as TDBNavigator).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TDetFILTRE.NOClick(Sender: TObject);
begin
  inherited;
   MADFiltre.FbUSER.AfterScroll(MAdFiltre.FbUSER); //refait afterscrollingLOAD
end;

procedure TDetFILTRE.OKClick(Sender: TObject);
var
  aux:string;
  rn:integer;

begin
  inherited;
   //1-Vérifier si la requête semble OK
   aux:=MadFiltre.filtre.SQL.AsString;//Que sur BIB ou peut y avoir d'autres filtres??
   if (aux<>'') then
      begin
        aux:= MadFiltre.VerifieSql('SELECT IdentObj FROM HECBIB50 WHERE '+aux);
        if aux<>'' then  //c'est raté
           begin
             ShowMessage(aux);
             exit;
           end;
     end;
   MadFiltre.Mfiltre.Store;
end;

end.
