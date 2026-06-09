{ 14/10/2015 18:43:41 (GMT+2:00) > [escriou2] checked in   }
{ 13/10/2015 20:04:28 (GMT+2:00) > [escriou2] checked in   }
{ 18/06/2014 15:47:41 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 17/06/2014 11:41:27 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 04/06/2014 16:03:20 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 03/09/2013 23:57:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:27 (GMT+2:00) > [escriou2] checked in   }
unit uDetCommunes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADETFORM, IniManager, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.DBCtrls, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx,
  Vcl.Grids, dbgridsVert, dbGridVertPlus, uFrrameGoogleMap;

type
  TdetCommunes = class(TADetSimple)
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    TSGoogleMap: TTabSheet;
    grCommune: TDBControlGridVert;
    frmGoogleMap: TframeGoogleMap;
    procedure OKClick(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure ChargeGoogleMap;
  protected
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;



implementation

{$R *.dfm}

uses
  uMadCommunes,UMessages;

procedure TdetCommunes.InterpreteMessage(WParam, Lparam: Integer);
begin
  inherited;
  case wparam of
  wpRefresDetail :
     if PC.ActivePage = TSGoogleMap then
        begin
          ChargeGoogleMap;
        end;
  end;
end;

procedure TdetCommunes.NOClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.setActiveGMDragging (false);

end;

procedure TdetCommunes.OKClick(Sender: TObject);
begin
  inherited;
  with madCommunes do
  begin
    Commune.TransferToDataSet(BCommunes);
    frmGoogleMap.ChangeLatLongParcelle(setCommune,true);
    Commune.Store;
  end;
  frmGoogleMap.setActiveGMDragging (false);
end;

procedure TdetCommunes.PCChange(Sender: TObject);
begin
  inherited;
  if PC.ActivePage = TSGoogleMap then
     begin
       ChargeGoogleMap;
     end;

end;

procedure TdetCommunes.SkrivClick(Sender: TObject);
begin
  inherited;
  frmGoogleMap.setActiveGMDragging (true);

end;

procedure TdetCommunes.ChargeGoogleMap;
begin
  frmGoogleMap.Dataset := MadCommunes.BCommunes;
  frmGoogleMap.Latitude := madCommunes.Commune.Latitude;
  frmGoogleMap.Longitude := madCommunes.Commune.Longitude;
  frmGoogleMap.Zoom := madCommunes.Commune.Zoom;
  frmGoogleMap.Adresse := madCommunes.Commune.Nom;
  frmGoogleMap.CodeInsee := madCommunes.Commune.Insee;
  frmGoogleMap.Nom := madCommunes.Commune.Nom;
  frmGoogleMap.ChargeGoogleMap(0,0);
end;


end.
