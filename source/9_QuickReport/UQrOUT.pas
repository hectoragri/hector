{ 12/06/2014 10:24:48 (GMT+2:00) > [escriou] checked in   }
unit UQrOUT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRform, QRExport, Vcl.ExtCtrls,
  IniManager, QRCtrls, QuickRpt;

type
  TQROUT = class(TQRform)
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  QROUT: TQROUT;

implementation

{$R *.dfm}

end.
