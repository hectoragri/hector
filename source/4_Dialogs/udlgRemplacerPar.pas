unit udlgRemplacerPar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADLGFORM, IniManager, Vcl.ImgList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvSpin;

type
  TdlgRemplacerPar = class(TADlgForm)
    Label1: TLabel;
    edtValeurDefaut: TJvSpinEdit;
    Label2: TLabel;
    edtPar: TJvSpinEdit;
    rbComparaison: TRadioGroup;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  dlgRemplacerPar: TdlgRemplacerPar;

implementation

{$R *.dfm}

end.
