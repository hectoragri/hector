{ 07/05/2014 22:19:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/06/2004 17:44:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/01/2004 18:40:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UfrmQRBib;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRform, QRCtrls, DB, FIBDataSet,pfibdataset,
  QuickRpt, ExtCtrls,
  QRDBDicText, IniManager, QRExport;

type
  TfrmQRBib = class(TQRform)
    DSBIB: TDataSource;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    QRDBText6: TQRDBText;
    QRBand2: TQRBand;
    QRLabel7: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRSubDetail2: TQRSubDetail;
    QRBand3: TQRBand;
    QRLabel8: TQRLabel;
    QRDBDicText1: TQRDBDicText;
    QRDBText10: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel4: TQRLabel;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QBIB: TpFIBDataSet;
    QTYP: TpFIBDataSet;
    QLOC: TpFIBDataSet;
    procedure QRLabel5Print(sender: TObject; var Value: String);
    procedure QRSubDetail2BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare; override;
  end;


implementation

uses CtnDbTools,CtnConsts,UMAD,IdDictios,Dictios;

{$R *.dfm}

procedure TfrmQRBib.FormCreate(Sender: TObject);
begin
  inherited;
  application.processmessages;
end;

procedure TfrmQRBib.Prepare;
begin
  //QBIB
  CreateQuery (self,QBIB,stAliasHector_Base,nil);
  QBIB.Unidirectional := false;
  TransactionActive (QBIB.Transaction);
  QBIB.SelectSQL.Text := Mad.BBIB.SelectSQL.Text;
  QBIB.Active := true;
  //QTYP
  CreateQuery (self,QTYP,stAliasHector_Base,nil);
  QTYP.Unidirectional := false;
  TransactionActive (QTYP.Transaction);
  with QTYP do
  begin
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hectyp50 where identobj=:identobj ');
    SelectSQL.Add ('order by clefichier');
//    InternalPrepare;
    Prepare;
    Active := true;
  end;
  //QLOC
  CreateQuery (self,QLOC,stAliasHector_Base,nil);
  QLOC.Unidirectional := false;
  TransactionActive (QLOC.Transaction);
  with QLOC do
  begin
//    InternalPrepare;
    Prepare;
    Active := true;
  end;
end;

procedure TfrmQRBib.QRLabel5Print(sender: TObject; var Value: String);
begin
  inherited;
  Value := Dictionnaires.IDToLibelle(iddic[diDicLocalisationMesure], QLOC.FieldByname ('idlocalisation').asInteger,stAliasHector_base)
   + ' - '+QLOC.FieldByName ('Proprietaire').AsString;
end;

procedure TfrmQRBib.QRSubDetail2BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  inherited;
//  QLOC.First;
  PrintBand := (QLOC.RecordCount <> 0);
end;

procedure TfrmQRBib.QRSubDetail1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  inherited;
//  QTYP.First;
  PrintBand := (QTYP.RecordCount<>0);
end;

end.
