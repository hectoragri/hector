{ 21/04/2018 16:59:23 (GMT+2:00) > [sysdba] checked in   }
{ 28/08/2013 22:23:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit uMADGis;

interface

uses
  SysUtils, Classes, DB,
  HeCtn, CtnHecSigShapesLib,
  HeGenericCtnObject,  CtnHecDrawEngineLib;

type
  TMADGis = class(TDataModule)
    DShape: TCtnHecSigShape;
    MShape: TMasterCtnHECSigShape;
    LShape: TCtnObjectList;
    ShapeInfo: TGenericCtnObject;
    setShapeInfo: TCtnDataSet;
    DrawEngine: TCtnHecDrawEngine;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
  end;

var
  MADGis: TMADGis;

implementation

{$R *.dfm}

procedure TMADGis.Prepare;
begin
end;

end.
