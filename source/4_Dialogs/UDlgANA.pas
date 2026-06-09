unit UDlgANA;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, DictiosCtrls;

type
  TDlgANA = class(TADlgForm)
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    DicComboBox1: TDicComboBox;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;



implementation

{$R *.DFM}

end.
