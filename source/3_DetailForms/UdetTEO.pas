{ 22/04/2016 23:59:17 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/04/2016 23:31:35 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.0.49)  }
{ 15/04/2016 08:33:37 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/02/2014 18:41:19 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/02/2014 18:40:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/07/2010 23:30:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 25/04/2007 11:46:11 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:21:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 17/05/2004 11:54:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 26/06/2003 15:40:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 06/06/2003 15:02:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include Directives.pas}
unit UdetTEO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls,Grids, Ctngrids,
  umessages,UMessagesDialogs,Series,UTeeChartTools,
  DBGrids, PageControlEx, TeeProcs, TeEngine, Chart;

type
  TDetTEO = class(TADetSimple)
    PageControl1: TPageControlEx;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Grid: TCtnStringGrid;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    Graph: TChart;
    procedure ToolButton4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure GridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure GridDblClick(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure InterpreteMessage (WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;


implementation

uses
  CtnsysTools,Constantes,
  ConstantesMeteo,Collection,
  UMADTEO,Dictios,
  uDlgTeo,
  IdDictios,ObjetsStatutLib;

{$R *.DFM}

var
 MoisChoisi : string;
 JourChoisi : string;


procedure TDetTEO.GridDblClick(Sender: TObject);
var
  dlg : TDlgTeo;

begin
  inherited;
  dlg := TDlgTeo.Create(self);
  try
    MADTEO.BTEO.Recno := grid.Row;
    dlg.TEO.IdStation := MADTEO.BTEO.FieldByName('idstation').AsInteger;
    dlg.TEO.Annee := MADTEO.BTEO.FieldByName('annee').AsInteger;
    dlg.TEO.Mois := MADTEO.BTEO.FieldByName('Mois').AsInteger;
    dlg.TEO.Jour := MADTEO.BTEO.FieldByName('jour').AsInteger;
    dlg.TEO.HEURE := 0;

    dlg.TEO.Load;

    if dlg.ShowModal = mrOk then
       begin
         if dlg.Teo.Modified then
            begin
              dlg.teo.Store;
              MadTEO.BTEO.Close;
              MadTEO.BTEO.Open;
              MadTeo.FillGrid(grid,true);
            end;
       end;
  finally
    dlg.Free;
  end;
end;

procedure TDetTEO.GridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  inherited;
  if ARow mod 2 <> 1 then
  grid.Canvas.Brush.Color := clSilver;
end;

//Lparam contient 1 libelle reduit ssf pointeur
procedure TDetTEO.InterpreteMessage(WParam, Lparam: Integer);
var
 i,Mois,lieu:integer;
 titre : string;

begin
  case Wparam of
   WpDrawGraph: //Réinitialise les data et trace le graphe
     begin
       if Lparam = 0 then
          MadTeo.fillgrid (grid)
        else //passage à 1 nouveau tableau
          begin

            i := MadTeo.IdToInternalCount(Lparam); //N° de Colonne
            if ((i=-1) or (Grid.rowCount<=1)) then
               begin //pas de données
                 MessageAction(SNoData);
                 exit;
               end;

            MessageAction ('');
            Mois := MADTEO.BTEO.FieldByName('Mois').AsInteger;  //1,2,3,4 etc
            MoisChoisi := intTOSTR(Mois);
            if length(MoisChoisi)=1 then
               MoisChoisi := '0'+MoisChoisi;
            MoisChoisi := Dictionnaires.LibelleReduitToLibelle(idDic[DiDicListemois],MoisChoisi,''); //Marche pas
            if moisChoisi = '' then
               moischoisi := 'Mois';
            Grid.Cells[0,0] := MoisChoisi;
            Lieu := MadTEO.BTEO.fieldByName('IdStation').AsInteger;
            Titre := Dictionnaires.IdToLibelle(IdDic[DiDicStationMeteo],Lieu,'');
            Titre := Titre+' '+MoisChoisi;
            Titre := Titre + '-' + IntToStr(MadTEO.BTEO.fieldByName('Annee').ASinteger);
            Indic.Caption := Titre+'->'+Grid.Cells[i,0];
            Graph.Title.Text.Text:=titre;
            MadTeo.GridToGraph(graph,grid,i);

          end;
     end;
   WpFillGrid: MadTeo.FillGrid(grid);
  end;//case of
end;

procedure TDetTEO.ToolButton4Click(Sender: TObject);
begin
  inherited;
  SendMessage(Application.MainForm.Handle,WM_SETARRANGEMENT,WpZoom,0);
end;

procedure TDetTEO.ToolButton2Click(Sender: TObject);
begin
  inherited;
  Case PageControl1.Activepage.pageindex of
    0 : Graph.CopyToClipboardBitmap;
    1 : SendMessage(Grid.Handle,WM_COPY,0,0);
  end;
end;

procedure TDetTEO.ToolButton5Click(Sender: TObject);
begin
  inherited; //Remet les dimensions par défaut après un ZOOM
(*
  IF Graph.Series[0]=Nil then exit;
  If ((Graph.Leftaxis.Maximum=Max) and
   (Graph.LeftAxis.Minimum=Min) and
   (Graph.BottomAxis.Maximum=31) and
   (Graph.BottomAxis.Minimum=0)) then
   begin
     ShowMessage('Zoom : utiliser la Souris avec SHIFT+ALT enfoncées.');
     exit;
   End;
   with Graph.LeftAxis do
   begin
     Automatic := false;
     Maximum:=Max;
     Minimum:=Min;
   end;
   with Graph.BottomAxis do
   begin
     Maximum:=31;
     Minimum:=0;
   end;
*)
end;


procedure TDetTEO.FormShow(Sender: TObject);
begin
  inherited;//met une série
  MadTeo.InitGrid(grid);//Met les libellés colonnes... *)
end;

end.
