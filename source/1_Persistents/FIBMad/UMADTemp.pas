{ 03/01/2016 23:00:09 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.43)  }
{ 13/11/2011 21:22:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/09/2007 22:41:08 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit UMADTemp;
 //Module de DONNEES TEMPORAIRES
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, HeCtn, ObjetsBlocDefEssai,pFIBDataset,
  FIBDataSet;

type
  TMADTemp = class(TDataModule)
    LCEss: TCtnDefEssai;
    SBIBTemp: TDataSource;
    SBIBREG: TDataSource;
    REGExist: TpFIBDataSet;
    BIBREG: TpFIBDataSet;
    BIBTmp: TpFIBDataSet;
    procedure BIBTempFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BTOC22FilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure TempoDonCreate(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    FiltreAnneeProtocole : string;
    FiltreAnnee : string;
  end;

 
implementation

{$R *.DFM}

uses
  CtnDBTools, ctnConsts,
  UMADLoginHector,
  uMadLogin;

procedure TMADTemp.BIBTempFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  Accept:=true;
  if not (MadLogin as TMadLoginHector).isDelegation then EXIT;
  Accept := MadLogin.HaveRight (Dataset.FieldbyName ('CodeRegion').AsString);
end;

procedure TMADTemp.BTOC22FilterRecord(DataSet: TDataSet; var Accept: Boolean);
var
   st:string;
begin
  st := DataSet.fieldByName ('Annee').AsString;
  if (Pos (st,FiltreAnnee) <> 0) then
     Accept := true
   else
     Accept:=False;
end;


procedure TMADTemp.TempoDonCreate(Sender: TObject);
begin
  //BIBTemp.Active := false;
  //BIBTemp.TableName := CreateTableName (BIBTemp.DatabaseName,'HECBIB50');
  CreateQuery (self,BIBTmp,stAliasHector_local,nil);
  BIBTmp.Transaction.Active := true;
  BIBTmp.Unidirectional := false;
  CreateQuery (self,BIBREG,stAliasHector_Base,nil);
  BIBREG.Transaction.Active := true;
  BIBREG.Unidirectional := false;
  CreateQuery (self,REGExist,stAliasHector_Base,nil);
  REGExist.Transaction.Active := true;
end;


end.
