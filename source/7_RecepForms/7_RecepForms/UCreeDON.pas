unit UCreeDON;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DBDateTime, StdCtrls, DictiosCtrls, DBCtrls, Db, HeCtn,
  CtnMasterHecTyp50Lib, ExtCtrls, ToolWin, Menus, DBTables, IniManager,
  CtnTreeView;

type
  TCreeDON = class(TForm)
    panel: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    Label1: TLabel;
    IniManager: TIniManager;
    TV2: TCtnTreeView;
    LabelChoixDonnee: TLabel;
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure TV2Click(Sender: TObject);
  private
   { Déclarations privées}
  public
    { Déclarations publiques}
    IDNouvelleDonnee:longint;
    VoirDonneesCalculees : boolean;
  end;


implementation

{$R *.DFM}

 USES
  UMAP,Umad;


procedure TCreeDON.ToolButton2Click(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TCreeDON.ToolButton1Click(Sender: TObject);
begin
 {Action spécifique}
 modalResult := mrOk;
end;

procedure TCreeDON.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Inimanager.Close;
  action:=CaFree;
end;

procedure TCreeDON.FormShow(Sender: TObject);
begin
  Inimanager.Open;
  Mad.CreeTreeViewChoixDonnee(TV2,VoirDonneesCalculees);
end;

procedure TCreeDON.TV2Click(Sender: TObject);
begin
  IdNouvelleDonnee:=0;
  IF tv2.selected.count<>0 then
  Begin
    TV2.Selected.Expand(False);//non recurse
    LabelChoixDonnee.Caption:='Aucun choix';
  End
  Else
  Begin
   IdNouvelleDonnee := TV2.Selected.selectedIndex;
   If idNouvelleDonnee<>0 then
   Begin
     LabelChoixDonnee.Caption:=TV2.Selected.text;
   End;
  End;

end;

end.
