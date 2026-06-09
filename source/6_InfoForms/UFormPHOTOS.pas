{ 07/01/2017 00:32:32 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.104)  }
{ 14/09/2016 22:41:00 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/04/2016 23:22:41 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/04/2016 22:59:42 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 26/06/2015 21:41:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 23/06/2015 23:26:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.6)  }
{ 18/05/2015 23:22:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 16/05/2015 23:59:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 13/05/2013 22:54:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/12/2012 19:33:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/12/2012 19:02:38 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/07/2010 12:51:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 28/01/2005 11:52:15 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:45:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormPHOTOS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, DBGrids,
  Constantes,JvDBControls,
  dbGridPlus, PageControlEx,
  Db, HeCtn, CtnHecPHO50Lib, DbJpegCtrls, PlanchePhoto, dbgridsVert,
  dbGridVertPlus, Informations,
  UMadPhotos,uMessages,uDetPhotos,CtnHec_INFO_PHOTOLib,
  uPhotoTree,UChoixImageAlbum, UExpertImagePho,
  JvExExtCtrls,
  JvNetscapeSplitter;

type
  TformPHOTOS = class(TADetInfo)
    MPHO_: TMasterCtnHECPHO50;
    setParamPHO: TCtnDataSet;
    SParamPHO_: TDataSource;
    ParamPHO: TCtnParamHECPHO50;
    INFO_PHOTO: TCtnHEC_INFO_PHOTO;
    dsINFO_PHOTO: TDataSource;
    setINFO_PHOTO: TCtnDataSet;
    PanelGR: TPanel;
    Gr: TDBControlGridVert;
    PanelPlanche: TPanel;
    dfsSplitter1: TJvNetscapeSplitter;
    CustCtnHECPHO_metadata1: TCustCtnHECPHO_metadata;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure GrCloseUp(Sender: TObject; FieldName: string);
  private
    { Déclarations privées }
    TreeNodesPhoto : TTreeNodePhoto;
    detPhoto : TDetPhotos;
  protected
    procedure WMToDetForm (var Msg : TMessage); message WM_TODETFORM;
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;


implementation

uses
  Jpeg,UMAP,UMAPPhoto,ObjetsStatutLib,
  ctnHecLoc50Lib,
  UMessagesDialogs,UMADLOGIN;

{$R *.DFM}


procedure TformPHOTOS.FormCreate(Sender: TObject);
begin
  inherited;

  if MADPhotos = nil then
     begin
       MadPhotos := TMADPhotos.Create(self);
       MadPhotos.ParamUser := MadLogin.Param;
       MadPhotos.Prepare;

     end;

  TreeNodesPhoto := TTreeNodePhoto.Create (nil);
  MadPhotos.CreateTreeView(TreeNodesPhoto,nil,true);


  if MAPPhoto = nil then
     begin
       MapPhoto := TMAPPhoto.Create(self);
     end;
end;

procedure TformPHOTOS.FormDestroy(Sender: TObject);
begin
  try
   if Assigned(DetPhoto) then
      begin
        DetPhoto.Free;
        DetPhoto := nil;
      end;
  except
  end;
(*
  MadPhotos.Free;
  MadPhotos := nil;
*)
  TreeNodesPhoto.Free;
  TreeNodesPhoto := nil;
  inherited;
end;

procedure TformPHOTOS.FormShow(Sender: TObject);
begin
  inherited;

  if MADPhotos = nil then
     begin
       MadPhotos := TMADPhotos.Create(self);
       MadPhotos.ParamUser := MadLogin.Param;
       MadPhotos.Prepare;
     end;

  MadPhotos.ParamUser := MadLogin.Param;
  if TreeNodesPhoto = nil then
     TreeNodesPhoto := TTreeNodePhoto.Create (nil);
  MadPhotos.CreateTreeView(TreeNodesPhoto,nil,true);

  //colle la fiche de gestion des photos dans un onglet
  if detPhoto = nil then
     begin
       Enabled := false;
       DetPhoto := TDetPhotos.Create(Application,PanelPlanche);
       detPhoto.madLogin := Madlogin;
       Enabled := true;
       detPhoto.show;
     end;
end;

procedure TformPHOTOS.GrCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;

  if (AnsiCompareText (fieldname, 'libelle') = 0) or
     (AnsiCompareText (fieldname, 'cle') = 0) then
     SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpOnChangeInfo,LongInt(LocInformation));

end;

procedure TformPhotos.WMToDetForm (var Msg : TMessage);
var
  data : TTreeNodePhoto;

begin
  case Msg.WParam of
    wpTreeViewChange :
      begin
        data := TTreeNodephoto(msg.lparam);
        if data <> nil then
           begin
             MadPhotos.InitTreeView(TreeNodesPhoto,data.CleDossierStr,false);
             data := TreeNodesPhoto.SearchNodeStr(data.CleDossierStr,false);
(*
        if data = nil then
           begin
             TreeNodesPhoto.LoadFromDatabase (self.INFO_PHOTO.Cle);
             TreeNodesPhoto.DoSort;
             data := TreeNodesPhoto.SearchNodeStr(self.INFO_PHOTO.Cle,false);
          end;
*)

             if detPhoto<> nil then
                SendMessage (detPhoto.handle,WM_TODETFORM, WpTreeViewChange,longint(data));
           end;
      end;

    WpOnChangeInfo :
      begin
        LocInformation := tCustCtnHecLoc50(msg.lparam);
        if LocInformation is TCustctnHecLoc50 then
           if locInformation.IdInformation <> IDInfoPhotos then exit;

        MadPhotos.InitTreeView(TreeNodesPhoto,self.INFO_PHOTO.Cle,false);
        data := TreeNodesPhoto.SearchNodeStr(self.INFO_PHOTO.Cle,false);
(*
        if data = nil then
           begin
             TreeNodesPhoto.LoadFromDatabase (self.INFO_PHOTO.Cle);
             TreeNodesPhoto.DoSort;
             data := TreeNodesPhoto.SearchNodeStr(self.INFO_PHOTO.Cle,false);
          end;
*)
        if data.ClePhoto<>-999 then
          MadPhotos.ChargePlanche(data,Application.MainForm)
        else
          begin
            data := TreeNodesPhoto.SearchNodeInt(-1234567,false);
            MadPhotos.ChargePlanche(data,Application.MainForm);
//            MadPhotos.ChargePlanche(MADPhotos.GetDossierPoubelle(data),Application.MainForm);
          end;

        if detPhoto <> nil then
          if data <> nil then
           SendMessage (detPhoto.handle,WM_TODETFORM, WpTreeViewChange,longint(data));
      end;

    WpRefreshTreeNodePhoto :
      begin
        MadPhotos.RefreshTreeView(TreeNodesPhoto,nil);
      end;

    wpLoadPlanchePhoto :
      if detPhoto <> nil then
         SendMessage (detPhoto.handle,WM_TODETFORM,WpLoadPlanchePhoto,0);
    else
      if detPhoto <> nil then
         SendMessage (detPhoto.handle,WM_TODETFORM,msg.WParam,msg.lparam);

  end;
end;



procedure TFormPhotos.InterpreteMessage(WParam,Lparam:Longint);
begin
(*
  case wparam of
    WpOnChangeInfo : DBPlanche.Refresh;
  end;
*)
end;

procedure TformPHOTOS.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;



procedure TformPHOTOS.OKClick(Sender: TObject);
var
  data : TTreeNodePhoto;

begin
  inherited;
end;


initialization
  RegisterInformationForm (IDInfoPhotos,TFormPHOTOS,tfpetit,'INFO_PHOTO',TCtnHEC_INFO_PHOTO);
finalization
  UnRegisterInformationForm (IDInfoPhotos);
end.
