{ 29/10/2016 14:55:01 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 26/02/2016 00:04:23 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 13/11/2014 23:11:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 23/08/2005 16:37:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 29/07/2005 18:31:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 24/06/2005 11:41:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 24/06/2005 11:38:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:43:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 09/01/2004 17:32:40 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit uFormGeo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  uaForm,Dialogs, UADetInfo,UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, DBGrids,
  Constantes,JvDBControls,
  dbGridPlus, Grids,
  dbgridsVert, dbGridVertPlus, DB, HeCtn, CtnHecGeo50Lib, JvExDBGrids,
  JvDBGrid, PageControlEx, GISReadWrite, ExtDlgs, Menus,
  ImgList, Informations, OleCtrls,
  SHDocVw, uFramSig, uFrrameGoogleMap, JvExExtCtrls, JvNetscapeSplitter;

type
  TformGEO = class(TADetInfo)
    GEO: TCtnHECGEO50;
    DEO: TCtnHECDEO50;
    LDEO: TCtnObjectList;
    dsGEO: TDataSource;
    dsDEO: TDataSource;
    setGEO: TCtnDataSet;
    setDEO: TCtnDataSet;
    PC: TPageControlEx;
    TSCoordonnees: TTabSheet;
    Panel1: TPanel;
    grDEO: TDBControlGrid;
    NavigDEO: TDBNavigator;
    Gr: TDBControlGridVert;
    TSCarte: TTabSheet;
    TSGoogleMap: TTabSheet;
    frmSig: TframeSig;
    frmGoogleMap: TframeGoogleMap;
    JPSplitter1: TJvNetscapeSplitter;
    procedure NavigDEOBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GEOAfterLoad(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure frmSigbtnImportGoogleMapClick(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure InterpreteMessage(Wparam, LParam: Integer);override;
  public
    { Déclarations publiques }
    procedure ChargeInfoGIS;
  end;


implementation

{$R *.dfm}

Uses
  ctnsystools,InternetTools,uMap,UMessages, uMADGis;

procedure TformGEO.FormDestroy(Sender: TObject);
begin
  frmSig.ShapesObject := nil;
  frmSig.ShapeInfo := nil;
  frmsig.GisReadWrite.DataSet:= nil;
  inherited;
end;

procedure TformGEO.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := self.TSGoogleMap;
  ChargeInfoGIS;
end;

procedure TformGEO.frmSigbtnImportGoogleMapClick(Sender: TObject);
begin
  inherited;
  frmSig.btnImportGoogleMapClick(Sender);

end;

procedure TformGEO.InterpreteMessage(Wparam, LParam: Integer);
begin
  case wParam of
   WpValidate : OkClick(Ok);
   WpCancel : NoClick(NO);
   wpEdit : SkrivClick(Skriv);
  end;
end;

procedure TformGEO.GEOAfterLoad(Sender: TObject);
begin
  inherited;
  ChargeInfoGis;
end;


procedure TformGEO.SkrivClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.setActiveGMDragging (true);
  frmSig.ReadOnly := false;

end;

procedure TformGEO.NavigDEOBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrDEO.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TformGEO.NOClick(Sender: TObject);
begin
  inherited;
  frmGooglemap.setActiveGMDragging (false);
  frmSig.ReadOnly := true;

end;

procedure TformGeo.ChargeInfoGIS;
var
  s,s1 : string;

begin
  if PC.ActivePage = TSCarte then
     begin
       frmsig.GisReadWrite.DataSet:= MADGis.setShapeInfo;
       frmSig.ShapesObject := madGis.MShape;
       frmSig.ShapeInfo := madGis.ShapeInfo;
       frmSig.IdentObj := GEO.IdentObj;
       frmSig.IdObjLoc := GEO.IDOBJLOC;
       frmSig.ShowGisImage;
     end
   else
  if PC.ActivePage = TSGoogleMap then
     begin
       frmGoogleMap.CodeInsee := GEO.CodeInsee;
       frmGoogleMap.Adresse := GEO.Commune;
       frmGoogleMap.Latitude := GEO.Latitude;
       frmGoogleMap.Longitude := geo.Longitude;
       frmGoogleMap.Zoom := geo.Zoom;
       frmGoogleMap.ChargeGoogleMap(0,0);
     end;
end;


procedure TformGEO.OKClick(Sender: TObject);
begin
  frmGoogleMap.ChangeLatLongParcelle(setGeo);
  frmGoogleMap.setActiveGMDragging (false);
  inherited;
  if frmSig.identobj <> '' then
  with MadGis do
  begin
    if (MShape.IdentObj = frmsig.IdentObj) and
       (MShape.IdObjLoc = frmsig.IdObjLoc) then
       begin
         MShape.modified := true;
         try
           MShape.StoreFromGIS(frmsig.GISReadWrite,ShapeInfo);
           MShape.Store;
         except
         end;
       end;
  end;

end;

procedure TformGEO.PCChange(Sender: TObject);
begin
  inherited;
  ChargeInfoGIS;
end;

initialization
  RegisterInformationForm (IDInfoGeoReferencement,TFormGEO,tfPetit,'GEO',TCtnHecGEO50);
finalization
  UnRegisterInformationForm (IDInfoGeoReferencement);
end.
