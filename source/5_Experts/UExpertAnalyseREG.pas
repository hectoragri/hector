{ 14/11/2016 23:29:29 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 22/11/2015 22:06:48 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.63.82)  }
{ 16/05/2014 17:28:01 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 22/12/2009 00:27:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/05/2005 21:16:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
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
    chkSauveRapport: TCheckBox;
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
