{ 16/05/2015 23:59:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 19/09/2005 17:46:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 19/09/2005 15:02:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 09/05/2005 17:25:51 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 19/07/2004 19:07:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 25/04/2003 19:22:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 17/05/2002 16:53:03 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
unit UExpertImagePho;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  UChoixImageAlbum, HeCtn, CtnHecPho50Lib, VirtualTrees;

type
  TExpertImagePho = class(TAexpert)
    Panel2: TPanel;
    ChoixImageAlbum: TChoixImageAlbum;
    PHOALBUM: TCustCtnHECPHOALBUM;
    btn_ajouteDossier: TSpeedButton;
    procedure ChoixImageAlbumDBPlancheClick(Sender: TObject);
    procedure ChoixImageAlbumDBPlancheDblClick(Sender: TObject);
    procedure ChoixImageAlbumTVAlbumChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure ChoixImageAlbumDBPlancheImageSelect(Sender: TObject; idx: Integer);
    procedure ChoixImageAlbumTVAlbumClick(Sender: TObject);
    procedure btn_ajouteDossierClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure SetIdRecordAlbum (value : longint);
    function GetIdRecordAlbum : integer;
    function GetAlbumName: string;
    function GetCleAlbum: string;
    procedure SetCleAlbum(const Value: string);
    function GetIdAuteurAlbum: integer;
    procedure SetIdAuteurAlbum(const Value: integer);
    procedure setAlbumName(const Value: string);
    procedure setFreeTreeNode(const Value: boolean);
  protected
    PROCEDURE InterpreteMessage(Wparam,Lparam:Longint);override;
  public
    { Déclarations publiques }
    choixDossier : boolean;
    property freeTreeNode : boolean write setFreeTreeNode;
    property IdRecordAlbum : longint read GetIdRecordAlbum write SetIdRecordAlbum;
    property AlbumName : string read GetAlbumName write setAlbumName;
    property CleAlbum : string read GetCleAlbum write SetCleAlbum;
    property IdAuteurAlbum : integer read GetIdAuteurAlbum write SetIdAuteurAlbum;
  end;


implementation

uses
  uMessages,CtnSysTools,ControlTools,UMADPhotos,UPhotoTree;

{$R *.DFM}

procedure TExpertImagePho.FormShow(Sender: TObject);
begin
  inherited;
  ChoixImageAlbum.InitTreeView;
  ChoixImageAlbum.PC.ActivePage := ChoixImageAlbum.TSPlanche;

  if ChoixImageAlbum.TreeNodesPhoto.Selected <> nil then
      EnableControls ([Btn_OK, Btn_ajouteDossier],true);
end;


procedure TExpertImagePho.InterpreteMessage(Wparam,Lparam:Longint);
begin
(*
  case wparam of
    WpGetTreeNodePhoto :
      SendMessage (Application.MainForm.handle,WM_TODETFORM, WpGetTreeNodePhoto,self.handle);
    WpSetTreeNodePhoto :
      begin
        ChoixImageAlbum.TreeNodesPhoto := TTreeNodePhoto(LParam);
      end;

  end;
*)
end;

procedure TExpertImagePho.SetCleAlbum(const Value: string);
begin
  ChoixImageAlbum.fCleAlbum := value;
end;

procedure TExpertImagePho.setFreeTreeNode(const Value: boolean);
begin
  ChoixImageAlbum.FreeTreeNode := value;
end;

procedure TExpertImagePho.SetIdAuteurAlbum(const Value: integer);
begin
  ChoixImageAlbum.FIdauteurAlbum := Value;
end;

procedure TExpertImagePho.SetIdRecordAlbum (value : longint);
begin
  ChoixImageAlbum.FIdRecordAlbum := value;
end;

function TExpertImagePho.GetAlbumName: string;
begin
  Result := ChoixImageAlbum.fAlbumName;
end;

function TExpertImagePho.GetCleAlbum: string;
begin
  Result := ChoixImageAlbum.fCleAlbum;
end;

function TExpertImagePho.GetIdAuteurAlbum: integer;
begin
  Result := ChoixImageAlbum.fIdAuteurAlbum;
end;

function TExpertImagePho.GetIdRecordAlbum : integer;
begin
  Result := ChoixImageAlbum.FIdRecordAlbum;
end;

procedure TExpertImagePho.setAlbumName(const Value: string);
begin
  ChoixImageAlbum.FAlbumName := value;
end;

procedure TExpertImagePho.ChoixImageAlbumDBPlancheClick(Sender: TObject);
begin
  inherited;
//  ChoixImageAlbum.DBPlancheClick(Sender);
//  idRecordAlbum := MadPhotos.IdRecordAlbum;
//  Btn_OK.Enabled:= true;

  with MadPhotos.PHO_DESC do
    Haut0.Caption := ' id : '+{IntToStr (MadPhotos.IdRecordAlbum)}_clephoto+' - '+_(sdlTitre)+' : '+Description+' - '
                       +_(sdlAuteurImage)+' : '+Auteur;
end;

procedure TExpertImagePho.ChoixImageAlbumDBPlancheDblClick(Sender: TObject);
begin
  inherited;
  ChoixImageAlbum.DBPlancheClick(Sender);
  idRecordAlbum := MadPhotos.IdRecordAlbum;
  inherited btn_okClick(Sender);
end;

procedure TExpertImagePho.ChoixImageAlbumTVAlbumChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
begin
  inherited;
  ChoixImageAlbum.TVAlbumChange(Sender, Node);
  EnableControls ([Btn_ajouteDossier],ChoixImageAlbum.TreeNodesPhoto.Selected.CanEditDossier);
  EnableControls ([Btn_OK],true);
end;

procedure TExpertImagePho.ChoixImageAlbumTVAlbumClick(Sender: TObject);
begin
  inherited;
  EnableControls ([Btn_ajouteDossier],ChoixImageAlbum.TreeNodesPhoto.Selected.CanEditDossier);
  EnableControls ([Btn_OK],true);
end;

procedure TExpertImagePho.btn_ajouteDossierClick(Sender: TObject);
begin
  inherited;
  with ChoixImageAlbum do
    MADPhotos.CreerNouveauDossier (TreeNodesPhoto.Selected.DossierLocal, TVAlbum,'',TreeNodesPhoto.Selected,true);
  SendMessage (Application.MainForm.handle,WM_TODETFORM, WpRefreshTreeNodePhoto,0);
end;

procedure TExpertImagePho.btn_okClick(Sender: TObject);
begin
  ChoixImageAlbum.SauveDossierEnCours;
//  SendMessage (Application.MainForm.handle,WM_TODETFORM, WpSetTreeNodePhoto,longint(ChoixImagealbum.TreeNodesPhoto));
  inherited;
end;

procedure TExpertImagePho.ChoixImageAlbumDBPlancheImageSelect(Sender: TObject; idx: Integer);
begin
  inherited;
  ChoixImageAlbum.DBPlancheClick(Sender);
  EnableControls ([Btn_OK,  Btn_ajouteDossier],true);
end;

end.
