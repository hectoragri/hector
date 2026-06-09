unit uDlgInitObsDetail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADLGFORM, IniManager, Vcl.ImgList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvSpin, JvExStdCtrls, JvCheckBox;

type
  TdlgInitObsDetail = class(TADlgForm)
    edtValeurDefaut: TJvSpinEdit;
    edtNbColonnes: TJvSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    chkDM: TJvCheckBox;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

end.
