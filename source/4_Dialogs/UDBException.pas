unit UDBException;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Wizard;

type
  TDBException = class(TForm)
    Memo1: TMemo;
    BitBtn1: TBitBtn;
    Wizard1: TWizard;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

end.
