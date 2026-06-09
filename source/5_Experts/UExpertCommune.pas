{ 28/09/2016 19:15:52 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/10/2015 18:42:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 27/05/2014 18:52:56 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 03/09/2013 23:57:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 09/06/2013 16:29:00 (GMT+2:00) > [escriou2] checked in   }
unit UExpertCommune;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, HeCtn, CtnCommunesLib, Data.DB,
  Vcl.Grids, dbgridsVert, dbGridVertPlus, uFrrameGoogleMap;

type
  TExpertCommune = class(TAexpert)
    setCommune: TCtnDataSet;
    dsCommune: TDataSource;
    Commune: TCtnCommunes;
    grCommune: TDBControlGridVert;
    tsGoogleMap: TTabSheet;
    frmGoogleMap: TframeGoogleMap;
    procedure grCommuneCloseUp(Sender: TObject; FieldName: string);
    procedure btn_okClick(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure ChargeGoogleMap;
  public
    { Déclarations publiques }
  end;

implementation

{$R *.dfm}
  uses
    uMadCommunes,CtnSysTools;

procedure TExpertCommune.btn_nesteClick(Sender: TObject);
begin
  inherited;
  ChargeGoogleMap;
end;

procedure TExpertCommune.btn_okClick(Sender: TObject);
begin
  frmGoogleMap.ChangeLatLongParcelle(setCommune);
  sendMessage(self.Handle,WM_NEXTDLGCTL,0,0);
  grCommune.EndEdit;

  if MadCommunes.Commune.Locate('codeinsee',VarArrayOf([Commune.CodeInsee])) then
     begin
       ShowMessage (_('La commune existe déjà dans la base Communes.'));
       exit;
     end;
  Commune.Store;

  inherited;

  try
      MADCommunes.BCommunes.close;
      MADCommunes.bCommunes.Open;
      MADCommunes.bCommunes.locate('codeinsee',commune.codeinsee,[]);
      MADCommunes.Commune.CodeInsee := commune.codeinsee;
      MADCommunes.Commune.Load;
  except
  end;


end;

procedure TExpertCommune.ChargeGoogleMap;
begin
  frmGoogleMap.ChargeGoogleMap(setCommune,commune.Latitude,
                               Commune.Longitude,
                               13,
                               Commune.Nom,
                               Commune.Insee,
                               Commune.Nom,true,false);
end;

procedure TExpertCommune.grCommuneCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if (Commune.CodeInsee <> 0) and (Commune.Nom <> '') then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled := false;
     Btn_Neste.Enabled:=Btn_ok.Enabled;
end;

procedure TExpertCommune.PCChange(Sender: TObject);
begin
  inherited;
(*
  if PC.ActivePage = TSGoogleMap then
     begin
       ChargeGoogleMap;
     end;
*)
end;

initialization
end.
