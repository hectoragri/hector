unit uExpertChoixDossierPhoto;

interface

uses
{$ifdef useGnuGetText}
  Jvgnugettext,
{$endif}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  VirtualTrees,UPhotoTree, StdCtrls;

type
  TExpertChoixDossierPhoto = class(TAexpert)
    TSChoixDossier: TTabSheet;
    ToolBarTV: TToolBar;
    btnOk: TToolButton;
    btnCancel: TToolButton;
    btnAjouterDossier: TToolButton;
    TVDossier: TVirtualStringTree;
    Label1: TLabel;
    Label2: TLabel;
    procedure btnAjouterDossierClick(Sender: TObject);
    procedure TVDossierKeyPress(Sender: TObject; var Key: Char);
    procedure TVDossierMouseMove(Sender: TObject; Shift: TShiftState; X,Y: Integer);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TVDossierDblClick(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure TVDossierEdited(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
    procedure TVDossierEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
  private
    { Déclarations privées }
    TreeNodesPhoto : TTreeNodePhoto;
    NodeSource : TTreeNodePhoto;
    FCleAlbum : string;
  public
    { Déclarations publiques }
    NomCleIniFile : string;
    procedure CreateTreeView;
    procedure InitTreeView;
    procedure SauveDossierEnCours;
  end;

function ExpertSelectDossierPhoto (AOwner : TComponent; TV : TTreeNodePhoto; NomCle : string) : integer;


implementation

{$R *.dfm}
uses
  ControlTools,HeCtn,IniFiles,CtnSysTools,ctnConsts,
  uMessages,uMadPhotos, UMapPhoto;

function ExpertSelectDossierPhoto (AOwner : TComponent; TV : TTreeNodePhoto; NomCle : string) : integer;
var
  TVTmp : TVirtualStringTree;
  SelectedTmp : TTreeNodePhoto;

begin
  Result := -1;
  TVTmp := TV.VirtualTreeView;
  SelectedTmp := TV.Selected;
  with TExpertChoixDossierPhoto.Create (AOwner) do
  try
    TreeNodesPhoto := TV;
    NodeSource := TV.Selected;
    NomCleIniFile := NomCle;
    TVDossier.TreeOptions := TreeNodesPhoto.VirtualTreeView.TreeOptions;
    TVDossier.ScrollBarOptions := TreeNodesPhoto.VirtualTreeView.ScrollBarOptions;
    TreeNodesPhoto.VirtualTreeView := TVDossier;
    TVDossier.RootNodeCount := TVTmp.RootNodeCount;

    if ShowModal = mrOk then
       begin
         if TV.Selected <> nil then
            begin
              Result := TV.Selected.CleDossier;
              SauveDossierEnCours;
            end;
       end;
  finally
    TV.VirtualTreeView := TVTmp;
    TVTmp.Invalidate;
    if Result = -1 then
       TV.Selected := SelectedTmp;
    Free;
  end;
  Application.ProcessMessages;
end;

procedure TExpertChoixDossierPhoto.SauveDossierEnCours;
var
  Inisettings : TIniFile;
  Data : TTreeNodePhoto;

begin
  IniSettings := TIniFile.Create(IniFileName);
  try
    with IniSettings do
    try  {Ecriture ds INI}
      if TVDossier.FocusedNode <> nil then
         begin
           Data := TreeNodesPhoto.Selected;
           if Data <> nil then
              WriteString (NomCleIniFile,stDossier,Data.CleDossierStr);
         end;
    except
    end;
  finally
    IniSettings.Free;
  end;
end;

procedure TExpertChoixDossierPhoto.btn_nesteClick(Sender: TObject);
begin
  inherited;
  InitTreeview;
end;

procedure TExpertChoixDossierPhoto.CreateTreeView;
begin
  MadPhotos.CreateTreeView(TreeNodesPhoto,TVDossier,true);
end;

procedure TExpertChoixDossierPhoto.InitTreeView;
begin
  MadPhotos.InitTreeView(TreeNodesPhoto,fCleAlbum);
end;

procedure TExpertChoixDossierPhoto.btnAjouterDossierClick(Sender: TObject);
begin
  inherited;
  MADPhotos.CreerNouveauDossier (TreeNodesPhoto.Selected.DossierLocal, TVDossier,'',TreeNodesPhoto.Selected,true);
  SendMessage (Application.MainForm.handle,WM_TODETFORM, WpRefreshTreeNodePhoto,0);
end;

procedure TExpertChoixDossierPhoto.FormActivate(Sender: TObject);
begin
  inherited;
  InitTreeView;
end;

procedure TExpertChoixDossierPhoto.FormDestroy(Sender: TObject);
begin
  inherited;
  IniManager.SaveOwnerForm;
end;

procedure TExpertChoixDossierPhoto.FormShow(Sender: TObject);
var
  IniSettings : TInifile;
  Tmp : TTreeNodePhoto;

begin
  inherited;
  IniManager.Lit;
{$ifdef UseGnuGetText}
  TranslateComponent(self);
{$endif}

  IniSettings := TIniFile.Create(IniFileName);
  try
    fCleAlbum :=PadChLeftStr(IniSettings.ReadString(NomCleIniFile,stDossier,NodeSource.CleDossierStr),'0',8);
  finally
    IniSettings.Free;
  end;

//  PC.ActivePage := self.TSChoixDossier;
//  PC.ActivePage := self.TabSheet1;
end;

procedure TExpertChoixDossierPhoto.PCChange(Sender: TObject);
begin
  inherited;
  if PC.ActivePage= TSChoixDossier  then
     begin
       btn_forrige.enabled := true;
       btn_neste.enabled := false;
     end
   else
  if PC.ActivePage= TSParametres  then
     begin
       btn_forrige.enabled := false;
       btn_neste.enabled := true;
       btn_ok.Enabled := false;
     end;
end;

procedure TExpertChoixDossierPhoto.TVDossierDblClick(Sender: TObject);
begin
  inherited;
  btnAjouterDossier.Enabled := TreeNodesPhoto.Selected.CanEditDossier;
  btn_ok.Enabled := (TreeNodesPhoto.Selected <> nil) and (TreeNodesPhoto.Selected.CanEditDossier);
end;

procedure TExpertChoixDossierPhoto.TVDossierEdited(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
var
  Data : PNodePhotoData;

begin
  inherited;
  data := sender.GetNodeData (node);
  with Data.Node do
  begin
    Modified := true;
    try
      MadPhotos.ChangerNomDossier (Data.Node.DossierLocal, CleDossierStr,NomDossier);
      SendMessage (Application.MainForm.handle,WM_TODETFORM, WpRefreshTreeNodePhoto,0);
      SendMessage (Application.MainForm.handle,WM_TODETFORM, WpTreeViewChange,Longint(Data.Node));
    except
    end;
  end;
end;

procedure TExpertChoixDossierPhoto.TVDossierEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
var
  Data : PNodePhotoData;

begin
  inherited;
  data := sender.GetNodeData (node);
  with (Data.Node) do
  begin
    Allowed := CanEditDossier;
  end;
end;

procedure TExpertChoixDossierPhoto.TVDossierKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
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

procedure TExpertChoixDossierPhoto.TVDossierMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  NodeDestination : TTreeNodePhoto;
  Tmp : PNodePhotoData;
  CurrentTop : integer;

begin
  inherited;
  tmp := TVDossier.getNodedata(TVDossier.GetNodeAt (x,y,true,CurrentTop));
  if Tmp = nil then
     begin
       TVDossier.Cursor := crDefault;
       exit;
     end;

  NodeDestination := tmp.Node;
//  if NodeSource.CanDragOverDossier(NodeDestination,[]) then
  if (NodeDestination.CanEditDossier) or (NodeDestination.IsRacineDistant) or (NodeDestination.IsRacineLocal) then
     TVDossier.Cursor := crDefault
   else
     TvDossier.Cursor := crNoDrop;

end;

end.
