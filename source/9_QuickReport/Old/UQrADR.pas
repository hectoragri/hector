unit UQrADR;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms;

type
  TQRADR = class(TForm)
    procedure QRLabel1Print(sender: TObject; var Value: String);
  private

  public

  end;


implementation

{$R *.DFM}
USES UMadAdr;

procedure TQRADR.QRLabel1Print(sender: TObject; var Value: String);
begin
   value:=FormatDateTime('dd/mm/yyyy',Now);
end;

end.
