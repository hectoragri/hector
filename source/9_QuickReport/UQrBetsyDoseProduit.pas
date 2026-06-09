{ 18/11/2011 21:43:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UQrBetsyDoseProduit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRform, QRCtrls, QuickRpt, ExtCtrls, DB,
  FIBDataSet,
  QRDBDicText, QRExport, IniManager;

type
  TQRBetsyDoseProduit = class(TQRform)
    QRLabel2: TQRLabel;
    QRCompositeReport1: TQRCompositeReport;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    ChildBand1: TQRChildBand;
    QRDBText2: TQRDBText;
    ChildBand2: TQRChildBand;
    QRDBText3: TQRDBText;
    ChildBand3: TQRChildBand;
    procedure QRBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses CtnDbTools, CtnConsts, uMadDesh;

{$R *.dfm}

procedure TQRBetsyDoseProduit.QRBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  inherited;
  //
 //  childband1.Color := clBlue;
end;

end.
