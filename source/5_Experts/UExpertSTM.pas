{ 28/09/2016 20:13:19 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 28/09/2016 20:11:00 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/05/2016 21:54:44 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/03/2014 19:21:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/09/2013 11:02:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 07/04/2010 20:55:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2003 13:23:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 15:19:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include Directives.pas}
unit UExpertSTM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, HeCtn,
  CtnHecStm50Lib, Db, Grids, dbgridsVert, dbGridVertPlus, StdCtrls,
  IniManager, uFrrameGoogleMap;

type
  TExpertSTM = class(TAexpert)
    STMTemp: TCtnHECSTM50;
    SetSTMTemp: TCtnDataSet;
    SSTMTemp: TDataSource;
    gr: TDBControlGridVert;
    SetSTMTempIDSTATION: TIntegerField;
    SetSTMTempIDRECORD: TIntegerField;
    SetSTMTempNOM: TStringField;
    SetSTMTempCOMMUNE: TStringField;
    SetSTMTempIDTYPE: TIntegerField;
    SetSTMTempIDGESTIONNAIRE: TIntegerField;
    SetSTMTempPROPRIETAIRE: TStringField;
    SetSTMTempAltitude: TIntegerField;
    SetSTMTempLongitude: TFloatField;
    SetSTMTempLatitude: TFloatField;
    SetSTMTempLambertx: TIntegerField;
    SetSTMTempLamberty: TIntegerField;
    SetSTMTempCodeInsee: TStringField;
    SetSTMTempVariables_disponibles: TStringField;
    SetSTMTempDateDebut: TDateField;
    SetSTMTempDateFin: TDateField;
    SetSTMTempIdAuteur: TIntegerField;
    SetSTMTempIdTypeAcces: TIntegerField;
    TSGoogleMap: TTabSheet;
    frmGoogleMap: TframeGoogleMap;
    procedure grExit(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
  private
    { Déclarations privées }
    function CanValidate : boolean;
    procedure ChargeGoogleMap;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

Uses
  dictios,CtnDbTools,IdDictios, UMADTemp, UMADTEO;

{ TExpertSTM }

function TExpertSTM.CanValidate: Boolean;
begin
  result := false;
  with STMTemp DO
  begin
    if trim(Nom)='' then exit;
//    if trim(Commune)= '' then exit;     // pas de commune pour le Maroc !
    if IdType=0 then exit;
//    if Trim(Proprietaire)='' then exit;
  end;
  result := true;
end;

procedure TExpertSTM.grExit(Sender: TObject);
begin
  inherited;
  Btn_OK.enabled := CanValidate;
end;

procedure TExpertSTM.btn_nesteClick(Sender: TObject);
begin
  inherited;
  ChargeGoogleMap;
end;

procedure TExpertSTM.btn_okClick(Sender: TObject);
begin
  frmGoogleMap.ChangeLatLongParcelle(setStmTemp);
  sendMessage(self.Handle,WM_NEXTDLGCTL,0,0);
 {1° ajoute à dic et met un numéro}
  if StmTemp.IdStation = 0 then
     StmTemp.IdStation := Dictios.CreateNewItem (IdDic[DidicStationMeteo],0,StmTemp.Nom,'')
   else
     StmTemp.IdStation := Dictios.CreateNewItem (IdDic[DidicStationMeteo],StmTemp.IdStation,StmTemp.Nom,'');

  StmTemp.Store;

 {2° ajoute à la base stations météo}

 TransactionActive(MADTEO.BSTM.Transaction);

  MADTEO.BSTM.Insert;
  STMTemp.TransferToDataSet(MADTEO.BSTM);
  try
//    MADTEO.BSTM.ApplyUpdates;
  except
     Exit;
  end;
  MADTEO.BSTM.Transaction.CommitRetaining;
  inherited;
end;

procedure TExpertSTM.FormCreate(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;

procedure TExpertSTM.ChargeGoogleMap;
begin
  frmGoogleMap.ChargeGoogleMap(setSTMTemp,STMTemp.Latitude,
                               STMTemp.Longitude,
                               13,
                               STMTemp.Nom,
                               STMTemp.codeInsee,
                               STMTemp.Nom,true,false);
end;

end.
