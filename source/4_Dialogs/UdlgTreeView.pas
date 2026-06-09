{ 03/08/2004 17:25:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/02/2002 11:19:42 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit UdlgTreeView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, VirtualTrees,VirtualTreeViewNode, IniManager, ToolWin,
  StdCtrls, Wizard, ExtCtrls, ImgList;

type
  TdlgTreeView = class(TForm)
    TVDossier: TVirtualStringTree;
    InidlgTreeView: TIniManager;
    StatusBar1: TStatusBar;
    Bord: TPanel;
    Wizard: TWizard;
    Indic: TLabel;
    Commandes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    BrIMG: TImageList;
    procedure TreeViewDblClick(Sender: TObject);
    procedure TreeViewKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
  private
    { Déclarations privées }
    TreeNodesWeb : TVTreeNode;
  public
    { Déclarations publiques }
    NomCleIniFile : string;
  end;

function SelectNode (AOwner : TComponent; TV : TVTreeNode; NomCle : string) : integer;

implementation

{$R *.DFM}

uses
  ControlTools,HeCtn,IniFiles,CtnSysTools;

(*
function SelectDossierPhoto (AOwner : TComponent; TV : TTreeNodePhoto; NomCle : string) : integer;
var
  TVTmp : TVirtualStringTree;
  SelectedTmp : TTreeNodePhoto;
  IniSettings : TInifile;

begin
  Result := -1;
  TVTmp := TV.VirtualTreeView;
  SelectedTmp := TV.Selected;
  with TdlgChoixDossier.Create (AOwner) do
  try
    TreeNodesPhoto := TV;
    NodeSource := TV.Selected;
    NomCleIniFile := NomCle;
    TVDossier.TreeOptions := TV.VirtualTreeView.TreeOptions;
    TVDossier.ScrollBarOptions := TV.VirtualTreeView.ScrollBarOptions;
    TV.VirtualTreeView := TVDossier;
    TVDossier.RootNodeCount := TVTmp.RootNodeCount;
    if ShowModal = mrOk then
       begin
         if TV.Selected <> nil then
            begin
              Result := TV.Selected.CleDossier;
              IniSettings := TIniFile.Create(IniFileName);
              try
                with IniSettings do
                  WriteInteger (NomCleIniFile,'Dossier',TreeNodesPhoto.Selected.CleDossier);
              finally
                IniSettings.Free;
              end;
            end;
       end;
  finally
    TV.VirtualTreeView := TVTmp;
//    TV.Selected := SelectedTmp;
    Free;
  end;
end;
*)


function SelectNode (AOwner : TComponent; TV : TVTreeNode; NomCle : string) : integer;
var
  TVTmp : TVirtualStringTree;
  SelectedTmp : TVTreeNode;
  IniSettings : TInifile;

begin
  Result := -1;
  TVTmp := TV.VirtualTreeView;
  SelectedTmp := TV.Selected;
  with TdlgTreeView.Create (AOwner) do
  try
    TreeNodesWeb := TV;
    NomCleIniFile := NomCle;
    TVDossier.TreeOptions := TV.VirtualTreeView.TreeOptions;
    TVDossier.ScrollBarOptions := TV.VirtualTreeView.ScrollBarOptions;
    TV.VirtualTreeView := TVDossier;
    TVDossier.RootNodeCount := TVTmp.RootNodeCount;
    if ShowModal = mrOk then
       begin
         Result := TV.Selected.CleDossier;
         IniSettings := TIniFile.Create(IniFileName);
         try
           with IniSettings do
            WriteInteger (NomCleIniFile,'Dossier',TreeNodesWeb.Selected.CleDossier);
         finally
           IniSettings.Free;
         end;
       end;
  finally
    TV.VirtualTreeView := TVTmp;
//    TV.Selected := SelectedTmp;
    Free;
  end;
end;

procedure TdlgTreeView.TreeViewDblClick(Sender: TObject);
begin
  modalResult := mrOk;
end;

procedure TdlgTreeView.TreeViewKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
  #13 :
     begin
       key:=Chr(0);
       ModalResult := mrOk;
     end;
  #27 :
     begin
       key:=Chr(0);
       ModalResult := mrCancel;
     end;
  end;
end;

procedure TdlgTreeView.FormShow(Sender: TObject);
var
  IniSettings : TInifile;
  Tmp : TVTreeNode;

begin
  IniDlgTreeView.Lit;
  IniSettings := TIniFile.Create(IniFileName);
  try
    Tmp := TreeNodesWeb.SearchNodeInt (IniSettings.ReadInteger(NomCleIniFile,'Dossier',1));
    if Tmp <> nil then
       TreeNodesWeb.Selected := Tmp;
    finally
      IniSettings.Free;
    end;

end;

procedure TdlgTreeView.FormCreate(Sender: TObject);
begin
  IniDlgTreeView.InitOwnerForm;
  NomCleIniFile := name;
end;

procedure TdlgTreeView.FormDestroy(Sender: TObject);
begin
  IniDlgTreeView.SaveOwnerForm;
  IniDlgTreeView.Ecrit;
end;

procedure TdlgTreeView.OKClick(Sender: TObject);
begin
  ModalResult := mrok;
end;

procedure TdlgTreeView.NOClick(Sender: TObject);
begin
  ModalResult := mrcancel;
end;

end.
