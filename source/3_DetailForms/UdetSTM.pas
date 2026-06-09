{ 18/02/2016 23:40:17 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/09/2013 22:56:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/03/2006 15:48:04 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 22/02/2006 11:54:43 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:22:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 31/05/2005 17:07:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 06/01/2005 16:58:44 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 22/07/2004 19:08:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/06/2003 15:53:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 15:23:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UdetSTM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls,Grids, dbgridsVert, dbGridVertPlus, OleCtrls, SHDocVw,
  PageControlEx,UMessages, uFrrameGoogleMap;

type
  TDetSTM = class(TADetSimple)
    PCStm: TPageControlEx;
    TSParametres: TTabSheet;
    TSRDNE: TTabSheet;
    WebRNDE: TWebBrowser;
    gr: TDBControlGridVert;
    tsGoogleMap: TTabSheet;
    frmGooglemap: TframeGoogleMap;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure PCStmChange(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure WmTodetForm (var msg:TMessage); message WM_TODETFORM;
    procedure ChargeGoogleMap;
  protected
    function GetModified : boolean; override;
  public
    { Déclarations publiques }
  end;



implementation

uses
  CtnSysTools,IdDictios,Dictios,UMadTeo;

{$R *.DFM}

procedure TdetSTM.WmTodetForm (var msg:TMessage);
var                                                                               
  s : string;

begin
  inherited;
  case msg.WParam of
    WpUpdateNodeSTM :
      begin
        ChargeGoogleMap;
(*
        s := 'http://www.rnde.tm.fr/francais/ba/bnde/Fiches_BNDE/ProduitPL/html/PLV_'+LeftPadCh(IntToStr(MadTeo.STM.IDSTATION),'0',8)+'.html';
//        s := 'http://sandre.eaufrance.fr/REF/PLUVIO/'+LeftPadCh(IntToStr(MadTeo.STM.IDSTATION),'0',8);
        if s <> WebRNDE.locationUrl then
           WebRNDE.Navigate(s);
*)
      end;
  end;
end;
//http://www.rnde.tm.fr/francais/ba/bnde/Fiches_BNDE/ProduitPL/html/PLV_21473001.html

function TdetSTM.GetModified : boolean;
begin
  Result := MadTeo.STM.OneModified;
end;

procedure TDetSTM.NOClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.setActiveGMDragging (false);
end;

procedure TDetSTM.OKClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.ChangeLatLongParcelle(MadTEO.setSTM);
  frmGoogleMap.setActiveGMDragging (false);

  if MADTEo.STM.Modified then
     begin
       MADTEO.STM.TransferToDataset (MADTEO.BSTM);
     end;
  MADTEO.STM.Store;
  Dictios.CreateNewItem (IdDic[DidicStationMeteo],MADTEO.STM.IdStation,MADTEO.STM.Nom,'');
end;

procedure TDetSTM.PCStmChange(Sender: TObject);
begin
  inherited;
  IF PCStm.ActivePage = TsGoogleMap Then
     begin
       ChargeGoogleMap;
     end;
end;

procedure TDetSTM.SkrivClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.setActiveGMDragging (true);
end;

procedure TDetSTM.ChargeGoogleMap;
begin
  frmGoogleMap.ChargeGoogleMap(MadTEO.setSTM,
                               MadTEO.STM.Latitude,
                               MadTEO.STM.Longitude,
                               MadTEO.STM.Zoom,
                               MadTEO.STM.Commune,
                               MadTEO.STM.CodeInsee,
                               MadTEO.STM.Nom);
end;

procedure TDetSTM.FormShow(Sender: TObject);
begin
  inherited;
  PCStm.ActivePage := TSParametres;
end;

end.
