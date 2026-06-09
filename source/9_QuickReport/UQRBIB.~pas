unit UQRBIB;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQRBIB = class(TQuickRep)
    TitleBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    Titre: TQRLabel;
    QRLabel1: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRSubDetail2: TQRSubDetail;
    QRDBText6: TQRDBText;
    QRSubDetail3: TQRSubDetail;
    PageFooterBand1: TQRBand;
    QRSysData1: TQRSysData;
    procedure QRLabel1Print(sender: TObject; var Value: String);
  private

  public

  end;


implementation

{$R *.DFM}

uses
  UMad;

procedure TQRBIB.QRLabel1Print(sender: TObject; var Value: String);
begin
  value:=FormatDateTime('dd/mm/yyyy',Now);
end;

end.
