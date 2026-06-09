{ 06/01/2004 17:45:28 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UQrBib2;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQRBib2 = class(TQuickRep)
    PageHeaderBand1: TQRBand;
    TitleBand1: TQRBand;
    Titre: TQRLabel;
    QRLabel1: TQRLabel;
    PageFooterBand1: TQRBand;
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
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure QuickRepPreview(Sender: TObject);
  private

  public

  end;


implementation

{$R *.DFM}

uses
  UMad;

procedure TQRBib2.QRLabel1Print(sender: TObject; var Value: String);
begin
  value:=FormatDateTime('dd/mm/yyyy',Now);
end;

procedure TQRBib2.QuickRepPreview(Sender: TObject);
begin
//  MadReportBib := TMadReportBIB.Create(self);
//  MadReportBib.Prepare;
end;

end.
