{ 30/03/2011 18:58:21 (GMT+2:00) > [escriou2] checked in   }
unit UQuerySTMdlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  ExtCtrls, DictiosCtrls;

type
  TQuerySTMDLG = class(TADlgForm)
    QueryActive: TCheckBox;
    lbObtenteur: TDicComboBox;
    Label13: TLabel;
    Label15: TLabel;
    lbDistributeur: TDicComboBox;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    FQueryActive : boolean;
    FQueryChanged : boolean;
    FIdProprietaireStation : integer;
    FIdTypeStationMeteo : integer;
  end;


implementation

{$R *.dfm}

end.
