unit UMAP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ImgList, Menus;

type
  TMAP = class(TDataModule)
    DetIMG: TImageList;
    BrIMG: TImageList;
    ToolsMemo: TImageList;
    ToolsXY: TImageList;
    ToolsCHART: TImageList;
    PopDATA: TPopupMenu;
    PopMemo: TPopupMenu;
    PopXY: TPopupMenu;
    PopChart: TPopupMenu;
    Afficherunecolonneparrapportuneautre1: TMenuItem;
    Afficherlesdonnesdelacolonnepointe1: TMenuItem;
    Affichertouteslesdonnes1: TMenuItem;
    FrquencesAbsoluesClasses1: TMenuItem;
    Frquencessurtouteslescolonnes1: TMenuItem;
    TransformerenDONNEESCENTREESREDUITES1: TMenuItem;
    TrierTouteslescolonnesparrapportuneautre1: TMenuItem;
    OrdreCroissant2: TMenuItem;
    Ordredcroissant2: TMenuItem;
    N1: TMenuItem;
    TransformerparMoyennesMobiles3par31: TMenuItem;
    DIFF: TMenuItem;
    procedure DIFFClick(Sender: TObject);
    procedure TransformerparMoyennesMobiles3par31Click(Sender: TObject);
    procedure TransformerenDONNEESCENTREESREDUITES1Click(Sender: TObject);
    procedure OrdreCroissant2Click(Sender: TObject);
    procedure Ordredcroissant2Click(Sender: TObject);
    procedure Afficherunecolonneparrapportuneautre1Click(Sender: TObject);
    procedure Afficherlesdonnesdelacolonnepointe1Click(Sender: TObject);
    procedure FrquencesAbsoluesClasses1Click(Sender: TObject);
    procedure Frquencessurtouteslescolonnes1Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

CONST

  WM_DO=WM_USER+100;//A revoir si on veut lier à HECTOR

  WpChangeEnDiff=1;
  WpChangeEnMoyMob=2;
  WpChangeEnDCR=3;
  WpTriCroiss=4;
  WpTriDecroiss=5;
  WpDoMemo=6;
  WpDoXY=7;
  WpDochart=8;
  WpChargeMOIR=9;
  WpSTOREMOIR=10;
  LpUne=1;
  LpTout=2;

var
  MAP: TMAP;

implementation

{$R *.DFM}

procedure TMAP.DIFFClick(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpChangeEnDiff,LpTout);
end;

procedure TMAP.TransformerparMoyennesMobiles3par31Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpChangeEnMoyMob,LpTout);
end;

procedure TMAP.TransformerenDONNEESCENTREESREDUITES1Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpChangeEnDCR,LpTout);
end;

procedure TMAP.OrdreCroissant2Click(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_DO,WpTriCroiss,LpTout);
end;

procedure TMAP.Ordredcroissant2Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpTriDeCroiss,LpTout);
end;

procedure TMAP.Afficherunecolonneparrapportuneautre1Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpDoMemo,LpUne);
end;

procedure TMAP.Afficherlesdonnesdelacolonnepointe1Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpDoXY,LpUne);
end;

procedure TMAP.FrquencesAbsoluesClasses1Click(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_DO,WpDoChart,LpUne);
end;

procedure TMAP.Frquencessurtouteslescolonnes1Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_DO,WpDoChart,LpTout);
end;

end.
