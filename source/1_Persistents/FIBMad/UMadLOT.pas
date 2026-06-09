{$include Directives.pas}
unit UMadLOT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, FIBDataSet, pFIBDataset,
//  FIBTables, 
  CtnHecPro50Lib, HeCtn, CtnHecLot50Lib,
  CtnHecSem50Lib;

type
  TMADLot = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  MADLot: TMADLot;

implementation

uses CtnDbTools,CtnConsts,UMAD;

{$R *.DFM}

procedure TMADLot.DataModuleCreate(Sender: TObject);
begin
  CreateQuery (self,LOT,stAliasHector_Base);
  LOT.Transaction.Active := true;
  LOT.Unidirectional := false;
end;

end.
