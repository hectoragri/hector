{ 26/08/2015 08:36:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.58)  }
{ 13/11/2011 21:22:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UMADPHO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn, CtnHecPho50Lib, Db, 
//  FIBTables,
  FIBDataSet,pFIBDataset; 

type
  TMadPHO = class(TDataModule)
    SBPHO: TDataSource;
    PHO_DESC: TCustCtnHECPHO_metadata;
    SetPHODESC: TCtnDataSet;
    SPHODESC: TDataSource;
    PHO_VUE: TCtnParamHECPHO50;
    setPHO_VUE: TCtnDataSet;
    SPHO_VUE: TDataSource;
    BPHO: TpFIBDataSet;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  MadPHO: TMadPHO;

implementation

{$R *.DFM}

end.
