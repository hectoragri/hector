unit UExpertAnalyseREG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, StdCtrls, HeCtn,
  CtnHecReg50Lib, IniManager;

type
  TExpertAnalyseReg = class(TAexpert)
    ChoixTypeAnalyse: TRadioGroup;
    Label1: TLabel;
    procedure ChoixTypeAnalyseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }

  end;



implementation

{$R *.DFM}

procedure TExpertAnalyseReg.ChoixTypeAnalyseClick(Sender: TObject);
begin
  Btn_OK.Enabled:=((Sender as TRadioGroup).itemIndex<>-1);
end;

procedure TExpertAnalyseReg.FormCreate(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;

end.
