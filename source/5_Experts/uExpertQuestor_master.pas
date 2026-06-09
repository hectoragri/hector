{ 21/12/2011 00:37:06 (GMT+1:00) > [escriou2] checked in   }
unit uExpertQuestor_master;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, Vcl.Grids, dbgridsVert,
  dbGridVertPlus, Data.DB, HeCtn, ctnQuestor_masterLib;

type
  TExpertQuestor_master = class(TAexpert)
    MQuestor: TCtnQuestor_Master;
    setMQuestor: TCtnDataSet;
    DSMQuestor: TDataSource;
    DBControlGridVert1: TDBControlGridVert;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure DBControlGridVert1CloseUp(Sender: TObject; FieldName: string);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
  ctnsystools,uMadLogin;

procedure TExpertQuestor_master.btn_okClick(Sender: TObject);
begin
  mQuestor.store;
  inherited;
end;

procedure TExpertQuestor_master.DBControlGridVert1CloseUp(Sender: TObject;
  FieldName: string);
begin
  inherited;
  //------------------------------------
   btn_ok.Enabled:=( mQuestor.IdUsage>0);
  //------------------------------------

end;

procedure TExpertQuestor_master.FormShow(Sender: TObject);
begin
  inherited;
  mquestor.IdentObj := PadChLeftStr(intToStr(mQuestor.GetNewId),'0',8);
  mQuestor.DateModification := now;
  mQuestor.idauteur := MadLogin.Param.IdUtilisateur;
  Btn_OK.enabled := true;
end;

end.
