{ 24/08/2016 18:24:54 (GMT+2:00) > [escriou3] checked in   }
{ 24/08/2016 18:06:17 (GMT+2:00) > [escriou3] checked in   }
unit UFormOUT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADETINFO, IniManager, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.DBCtrls, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls,
  Constantes,Informations,CtnHecOUTIL50Lib, HeCtn, Data.DB, JvExExtCtrls,
  JvNetscapeSplitter, Vcl.Grids, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus;

type
  TformOutils = class(TADetInfo)
    MOUT: TMasterCtnHECOUT50;
    OUT: TCtnHECOUT50;
    DUT: TCtnHECDUT50;
    setDUT: TCtnDataSet;
    LOUT: TCtnObjectList;
    LDUT: TCtnObjectList;
    setOUT: TCtnDataSet;
    sOUT: TDataSource;
    sDUT: TDataSource;
    Panel1: TPanel;
    grOUT: TDBControlGrid;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    GRDut: TDBControlGrid;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
  idDictios;

initialization
  RegisterInformationForm (idInfoOutils,TFormOutils,tfPetit,'MOUT',TMasterCtnHECOUT50);
finalization
  UnRegisterInformationForm (IDInfoRecolte);
end.
