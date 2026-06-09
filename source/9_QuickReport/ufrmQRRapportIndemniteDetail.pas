{ 08/07/2015 22:55:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 03/01/2014 17:44:23 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
unit ufrmQRRapportIndemniteDetail;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QRform,ExtCtrls, QuickRpt, Db,
  Qrctrls, QRDBDicText, pFibDataset,FIBDataSet, FIBDatabase, IniManager,
  QRExport, qrpctrls, HeCtn, CtnHecInd50Lib;

type
  TfrmQRRapportIndemniteDetail = class(TQRform)
    QIndemnite: TpFIBDataSet;
    QIndemniteDENOMINATION: TStringField;
    QIndemniteNOM: TStringField;
    QIndemnitePRENOM: TStringField;
    QIndemniteCODEPOSTAL: TStringField;
    QIndemniteCOMMUNE: TStringField;
    QIndemniteCODEPROTOCOLE: TStringField;
    QIndemniteCODEIMPLANTATION: TStringField;
    QIndemniteCODEREGION: TStringField;
    QIndemniteTYPEEXPERIMENTATION: TStringField;
    QIndemniteTYPEESSAI: TStringField;
    QIndemniteIDMODERECEPTION: TIntegerField;
    QIndemniteIDMODERECOLTE: TIntegerField;
    QIndemniteINDEMPROP: TFloatField;
    QIndemniteINDEMPAYE: TFloatField;
    QIndemniteNBPARC: TFloatField;
    QIndemniteNBECHANT: TFloatField;
    QIndemniteNomPrenom: TStringField;
    QIndemniteExperimentation: TStringField;
    QIndemniteCodeEssai: TStringField;
    QIndemniteCodePttCommune: TStringField;
    QIndemniteANNEE: TStringField;
    QIndemniteINFOADRESSE: TMemoField;
    QRBand7: TQRBand;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel2: TQRLabel;
    QRBand8: TQRBand;
    QRExpr7: TQRExpr;
    QRLabel3: TQRLabel;
    QRExpr8: TQRExpr;
    QIndemniteidentobjex: TStringField;
    QRDBDicText7: TQRDBDicText;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand2: TQRBand;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBDicText5: TQRDBDicText;
    QRDBText13: TQRDBText;
    QRDBDicText6: TQRDBDicText;
    QRDBText14: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    QIndemniteidobjloc: TIntegerField;
    QIndemniteidentobj: TStringField;
    QRDBDicText1: TQRDBDicText;
    QRDBDicText2: TQRDBDicText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QDetailIndemnite: TpFIBDataSet;
    DSIndemnite: TDataSource;
    QRPLabel1: TQRPLabel;
    QRPLabel2: TQRPLabel;
    QRPLabel3: TQRPLabel;
    QRPLabel4: TQRPLabel;
    QRPLabel5: TQRPLabel;
    QRPLabel6: TQRPLabel;
    QRPShape2: TQRPShape;
    QRPShape3: TQRPShape;
    QRPShape1: TQRPShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    procedure QIndemniteCalcFields(DataSet: TDataSet);
		procedure QRDBDicText3Print(sender: TObject; var Value: String);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
	private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare; override;
  end;


implementation

{$R *.DFM}

uses
  IdDictios,Dictios,UMad,CtnDbTools,CtnConsts,SqlTxtRtns;



  
procedure TfrmQRRapportIndemniteDetail.Prepare;
var
  Parser:TSQLParser;
  s : string;
  i,j:integer;

begin
 //QIndemnite
	CreateQuery (self,QIndemnite,stAliasHector_Base,nil);
	QIndemnite.Unidirectional := false;
	TransactionActive (QIndemnite.Transaction);
	with QIndemnite do
	begin
		Active := false;
		Parser := TSQLParser.Create(Mad.BBIB.SelectSQL.Text);
		try
			s := parser.MainWhereClause(i,j);
			Parser.SQLText := SelectSQL.Text;
			SelectSQL.text := parser.SetWhereClause(0,s);
			//Requête SQL sur le rapport 2011.11.16
//			SelectSQL.SaveToFile('C:\Users\lemaire\Desktop\SQL_Qindemnite.sql');
		finally
		 Parser.Free
		end;
		QIndemnite.Prepare;
		Active := true;
	end;
	//QDetailIndemnite
	CreateQuery (self,QDetailIndemnite,stAliasHector_Base,nil);
	QDetailIndemnite.Unidirectional := false;
	TransactionActive (QDetailIndemnite.Transaction);
	with QDetailIndemnite do
	begin
		Active := false;
		SelectSQL.Clear;
		SelectSQL.Add ('select * from hecope50 where identobj=:identobj and idobjloc=:idobjloc');
		QDetailIndemnite.Prepare;
		Active := true;
	end;
end;


procedure TfrmQRRapportIndemniteDetail.QIndemniteCalcFields(DataSet: TDataSet);
var
	s : string;
begin
  QIndemniteCodePTTCommune.AsString := QIndemniteCodePostal.AsString+' '+QIndemniteCommune.AsString;
  S := '';

  if QIndemniteDenomination.AsString <> '' then
     S := QIndemniteDenomination.AsString;
  if QIndemniteNom.AsString <> '' then
     S := S + ' '+QIndemniteNom.AsString;
  if QIndemnitePrenom.AsString <> '' then
		 S := S + ' '+QIndemnitePrenom.AsString;
  QIndemniteNomPrenom.AsString := S;
  QIndemniteCodeEssai.AsString := QIndemniteCodeProtocole.AsString+
                              QIndemniteCodeImplantation.AsString+
                              QIndemniteCodeRegion.AsString;
  QIndemniteExperimentation.AsString := QIndemniteTypeExperimentation.AsString+ ' - '+
                                    QIndemniteTypeEssai.AsString;
end;

procedure TfrmQRRapportIndemniteDetail.QRDBDicText3Print(sender: TObject; var Value: String);
begin
  Value := Dictionnaires.LibelleReduitToLibelle (iddic [diDicDelegation],Value,'');
end;

procedure TfrmQRRapportIndemniteDetail.QRSubDetail1BeforePrint( Sender: TQRCustomBand; var PrintBand: Boolean);
begin
	inherited;
	PrintBand := (QDetailIndemnite.RecordCount<>0);
end;

end.
