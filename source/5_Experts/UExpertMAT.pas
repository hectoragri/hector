{$include Directives.pas}
unit UExpertMAT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecMat50Lib, Grids, dbgridsVert, dbGridVertPlus;

type
  TExpertMAT = class(TAexpert)
    GR: TDBControlGridVert;
    MAT: TCtnHECMAT50;
    setMAT: TCtnDataSet;
    sMAT: TDataSource;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GRRowExit(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses UMADTPR,IdDictios,Dictios,CtnDBTools;

{$R *.DFM}

procedure TExpertMAT.btn_okClick(Sender: TObject);
var
 IdDico : longint;

begin
  inherited;
//  MAT.IdentObj := CreateIdCtnObject(MAT);
  MAT.IdentObj := Dictios.CreateNewItem (IdDic[diDicMatiereActive],MAT.Identobj,MAT.Nom,'');
  MAT.DateCreation := Date;
(*
  if not MADTPR.BMAT.Transaction.inTransaction then
     MADTPR.BMAT.Transaction.Active := true;
*)

  TransactionActive (MADTPR.BMAT.Transaction);
  //Met l'affichage et le TQuery "AUX" à jour
  MADTPR.BMAT.Insert;
  setMAT.TransferToDataset (MADTPR.BMAT);
  try
//    MADTPR.BMAT.ApplyUpdates;
  except
  end;
{$ifdef UseBDE}
  MADTPR.BMAT.CommitUpdates;
{$else}
  MADTPR.BMAT.Transaction.CommitRetaining;
{$endif}
  MAT.Store;
  MADTPR.MAT.IdentObj := MAT.IdentObj;
  MADTPR.MAT.Load;
end;

procedure TExpertMAT.FormShow(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;

procedure TExpertMAT.GRRowExit(Sender: TObject);
begin
  inherited;
  if MAT.Nom <> '' then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled := false;
end;

end.
