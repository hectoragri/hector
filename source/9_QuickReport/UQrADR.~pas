{ 06/01/2004 17:45:28 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UQrADR;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQRADR = class(TQuickRep)
    ColumnHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    TitleBand1: TQRBand;
    Titre: TQRLabel;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
    PageFooterBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBRichText1: TQRDBRichText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure QRLabel3Print(sender: TObject; var Value: String);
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

procedure TQRADR.QRLabel3Print(sender: TObject; var Value: String);
begin
  Value := Dataset.fieldbyname('nom').asString+' '+
           Dataset.fieldbyname('prenom').asString;
end;

end.
