{ 07/01/2004 18:39:06 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit ufrmQRAdr;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRform, QRCtrls, QuickRpt, ExtCtrls, QRExport, IniManager;

type


  TfrmQRAdr = class(TQRform)
    ColumnHeaderBand1: TQRBand;
    QRLabel2: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBRichText1: TQRDBRichText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText4: TQRDBText;
    procedure QRLabel3Print(sender: TObject; var Value: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses UMADADR;

{$R *.dfm}

procedure TfrmQRAdr.QRLabel3Print(sender: TObject; var Value: String);
begin
  inherited;
  Value := QR.Dataset.fieldbyname('nom').asString+' '+
           QR.Dataset.fieldbyname('prenom').asString;
end;

end.
