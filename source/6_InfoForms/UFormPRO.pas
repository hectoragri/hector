unit UFormPRO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETINFO, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecPro50Lib, CtnMasterHecPRO50Lib,umessages, Grids, DBGrids,
  dbGridPlus, dbgridsVert, dbGridVertPlus, DictiosCtrls,
  SplitterPanel, JPSplitr, IniManager, Informations, JvExDBGrids, JvDBGrid;
  

type
  TFormPRO = class(TADetInfo)
    CtnList: TCtnObjectList;
    PRO: TCtnHECPRO50;
    SetPRO: TCtnDataSet;
    SPRO: TDataSource;
    MPRO: TMasterCtnHECPRO50;
    Gr2: TDBControlGridVert;
    Panel1: TPanel;
    Gr1: TDBControlGrid;
    NAVIG: TDBNavigator;
    JPSplitter1: TJPSplitter;
  
  Protected
      Procedure SetLectureSeule(Value:Boolean);Override;
    
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

USES
 UMAP,Informations;
 { TFormPRO }

procedure TFormPRO.SetLectureSeule(Value: Boolean);
begin
  Inherited;
  Navig.Enabled:=Not value;
end;


initialization
//  RegisterInformationForm (IDInfoconditionTraitement,TFormPRO,tfPetit,'MPRO',TMasterCtnHECPRO50);
end.
