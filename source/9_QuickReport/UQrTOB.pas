{ 12/06/2014 10:19:38 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
unit UQrTOB;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRform, QRExport, Vcl.ExtCtrls,
  IniManager, QRCtrls, QuickRpt;

type
  TQRTOB = class(TQRform)
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  QRTOB: TQRTOB;

implementation

{$R *.dfm}

end.
