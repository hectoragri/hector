{ 03/01/2014 23:47:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/01/2014 17:43:33 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 13/11/2012 21:55:23 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/01/2004 18:24:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/12/2003 13:06:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit ufrmQRRapportIndemnite;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QRform,ExtCtrls, QuickRpt, Db,
  Qrctrls, QRDBDicText, pFibDataset,FIBDataSet, FIBDatabase, IniManager,
  QRExport;

type


  TfrmQRRapportIndemnite = class(TQRform)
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
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel4: TQRLabel;
    procedure QIndemniteCalcFields(DataSet: TDataSet);
    procedure QRDBDicText3Print(sender: TObject; var Value: String);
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



  
procedure TfrmQRRapportIndemnite.Prepare;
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
    Parser:=TSQLParser.Create(Mad.BBIB.SelectSQL.Text);
    try
      s := parser.MainWhereClause(i,j);
      Parser.SQLText := SelectSQL.Text;
      SelectSQL.text := parser.SetWhereClause(0,s);
      //Requête SQL pur le rapport 2011.11.16
//      SelectSQL.SaveToFile('C:\Users\rossi\Desktop\RapportIndemnite.sql');
    finally
     Parser.Free
    end;
    QIndemnite.Prepare;
    Active := true;
  end;
end;




procedure TfrmQRRapportIndemnite.QIndemniteCalcFields(DataSet: TDataSet);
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
  QIndemniteNomPrenom.AsString := S;// +' - '+Query1CodePTTCommune.AsString;
  QIndemniteCodeEssai.AsString := QIndemniteCodeProtocole.AsString+
                              QIndemniteCodeImplantation.AsString+
                              QIndemniteCodeRegion.AsString;
  QIndemniteExperimentation.AsString := QIndemniteTypeExperimentation.AsString+ ' - '+
                                    QIndemniteTypeEssai.AsString;
end;

procedure TfrmQRRapportIndemnite.QRDBDicText3Print(sender: TObject; var Value: String);
begin
  Value := Dictionnaires.LibelleReduitToLibelle (iddic [diDicDelegation],Value,'');
end;

end.
