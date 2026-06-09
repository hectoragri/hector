{ 24/08/2005 15:51:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:43:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormDRL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaform,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecMrl50Lib, CtnHecDrl50Lib, DBGrids, dbGridPlus, Grids,
  dbgridsVert, dbGridVertPlus,UMessages, CtnHecAna50Lib, IniManager,
  Constantes,JvDBControls,
  JPSplitr, JvExDBGrids, JvDBGrid, Informations;

type
  TFormDRL = class(TADetInfo)
    DRL: TCtnHECDRL50;
    LMRL: TCtnObjectList;
    MRL: TCtnHECMRL50;
    SetDRL: TCtnDataSet;
    SetMRL: TCtnDataSet;
    SetMRLIdentObj: TStringField;
    SetMRLIdObjLoc: TIntegerField;
    SetMRLIdObj: TWordField;
    SetMRLIdRecord: TIntegerField;
    SetMRLHorizon: TStringField;
    SetMRLDebutHorizon: TWordField;
    SetMRLFinHorizon: TWordField;
    SetMRLProf: TWordField;
    SetMRLDenApp: TFloatField;
    SetMRLPoidsHum: TFloatField;
    SetMRLPoidsSec: TFloatField;
    SetMRLHumidite: TFloatField;
    SetMRLNNO3: TFloatField;
    SetMRLNNH4: TFloatField;
    SetMRLUtile: TBooleanField;
    SetMRLCoefUtile: TFloatField;
    SDRL: TDataSource;
    SMRL: TDataSource;
    ANA: TCtnHECANA50;
    Panel1: TPanel;
    SetDRLIdentObj: TStringField;
    SetDRLIdObjLoc: TIntegerField;
    SetDRLIdRecord: TIntegerField;
    SetDRLVL0: TFloatField;
    SetDRLDenApp: TFloatField;
    SetDRLPoidsEchant: TFloatField;
    SetDRLSaisieMgParL2: TBooleanField;
    SetDRLDateRealisation: TDateField;
    SetDRLIdLaboratoire: TIntegerField;
    SetDRLUtile: TWordField;
    SetDRLCoefUtile: TFloatField;
    Panel2: TPanel;
    Navig: TDBNavigator;
    Gr2: TDBControlGrid;
    Gr1: TDBControlGridVert;
    Gr3: TDBControlGridVert;
    JPSplitter1: TJPSplitter;
    JPSplitter2: TJPSplitter;
    procedure NavigBeforeAction(Sender: TObject; Button: TNavigateBtn);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

USES UMAP;


procedure TFormDRL.NavigBeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  inherited;
  case Button of
    DBCtrls.nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

initialization
  RegisterInformationForm (IdInfoMesureReliquat,TFormDRL,tfGrand,'DRL',TCtnHecDRL50);
finalization
  UnRegisterInformationForm (IDInfoMesureReliquat);
end.
