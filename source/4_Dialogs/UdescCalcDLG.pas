{ 29/11/2004 19:00:31 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/11/2004 09:41:04 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UdescCalcDLG;
//Fenêtre de simple consultation en READONLY
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, dbGridPlus, StdCtrls, ComCtrls, DBCtrls, ToolWin,
  ExtCtrls, HeCtn, ObjetsBlocDefEssai, Db, CtnListView, IniManager,
  JPSplitr, EnhListView, ExtListView, JvExExtCtrls, JvNetscapeSplitter;

type
  TDescCalcDLG = class(TForm)
    Commentaire: TMemo;
    Panel1: TPanel;
    BarRequetes: TToolBar;
    ToolButton3: TToolButton;
    Label1: TLabel;
    DBText1: TDBText;
    ListeDonnees: TCtnListView;
    IniManager: TIniManager;
    JPSplitter1: TJvNetscapeSplitter;
    procedure ToolButton3Click(Sender: TObject);
    procedure ListeDonneesClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Déclarations privées}
    ESSAI:TCtnDefEssai;
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses UMAD, UMAP;

procedure TDescCalcDLG.ToolButton3Click(Sender: TObject);
begin
  Close;
end;

procedure TDescCalcDLG.ListeDonneesClick(Sender: TObject);
begin
  //Quand on sélectionne une donnée ds la liste, la descr s'affiche
  Commentaire.Clear;
  if Essai.ListeTravail.countElement = 0 then exit;//pas de données
  Commentaire.Lines := Essai.ListeTravail[ListeDonnees.itemindex+1].GetTexteDescriptionCalcul;
end;

procedure TDescCalcDLG.FormShow(Sender: TObject);
begin
  IniManager.Open;
  Essai := MAD.Ess;  //assigne BlocDefessai  du MAD
  Essai.Donnees.load; //charge liste des descriptifs des variables TYP
  Essai.ListeTravail.CreeDonneeCalculee(Essai.Donnees,false);
  Essai.ListeTravail.AsListItems (ListeDonnees,false,true);
  Essai.ListeTravail.CreeDescriptionCalcul (essai);
end;

procedure TDescCalcDLG.FormDestroy(Sender: TObject);
begin
  IniManager.Close;
end;

end.
