{ 03/06/2014 15:50:52 (GMT+2:00) > [escriou] checked in   }
unit uQRDepartements;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRform, QRExport, Vcl.ExtCtrls,
  IniManager, QRCtrls, QuickRpt;

type
  TqrDepartements = class(TQRform)
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  qrDepartements: TqrDepartements;

implementation

{$R *.dfm}

end.
