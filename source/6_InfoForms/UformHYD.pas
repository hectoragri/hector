{ 04/05/2013 15:15:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2005 15:39:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:44:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UformHYD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaform,UADETINFO,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  DBGrids, Db, HeCtn, CtnHecMrl50Lib, CtnHecDrl50Lib, dbGridPlus,
  dbgridsVert, dbGridVertPlus,UMessages, CtnHecAna50Lib, IniManager,
  Constantes,JvDBControls,
  JPSplitr, JvExDBGrids, JvDBGrid, Informations;

type
  TFormHYD = class(TADetInfo)
    DRL: TCtnHECDRL50;
    List: TCtnObjectList;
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
    SetMRLUtile: TBooleanField;
    SetMRLCoefUtile: TFloatField;
    SDRL: TDataSource;
    SMRL: TDataSource;
    Hyd: TCtnHECHYD50;
    ANA: TCtnHECANA50;
    Panel2: TPanel;
    Gr2: TDBControlGrid;
    NAVIG: TDBNavigator;
    Gr1: TDBControlGridVert;
    JPSplitter1: TJPSplitter;
    procedure FormResize(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

 USES UMap;

{ TFormHYD }
procedure TFormHYD.FormResize(Sender: TObject);
begin
  inherited;
//  GR1.width:=TRUNC(Width/2);
end;

procedure TFormHYD.NAVIGBeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  Gr2.EndEdit;
  inherited;
  case Button of
    nbInsert :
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
  RegisterInformationForm (IDInfoProfilHydrique,TFormHYD,tfGrand,'DRL',TCtnHecDRL50);
finalization
  UnRegisterInformationForm (IDInfoProfilHydrique);
end.
