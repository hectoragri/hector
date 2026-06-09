{ 07/01/2004 18:24:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/12/2003 13:06:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit ufrmRapport;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Db, Qrctrls, DBTables, QRDBDicText, pFibDataset,FIBDataSet, FIBDatabase;

type
  TfrmRapport = class(TForm)
    Report: TQuickRep;
    QRBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    DataSource1: TDataSource;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBDicText1: TQRDBDicText;
    QRSysData1: TQRSysData;
    QRDBText4: TQRDBText;
    QRDBDicText2: TQRDBDicText;
    QRDBText5: TQRDBText;
    QRBand5: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel1: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel2: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel3: TQRLabel;
    QRBand6: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel4: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBDicText3: TQRDBDicText;
    QRExpr4: TQRExpr;
    QRDBText8: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBDicText4: TQRDBDicText;
    QRDBText6: TQRDBText;
    FIBDatabase1: TFIBDatabase;
    Query2: TpFIBDataSet;
    Query2DENOMINATION: TStringField;
    Query2NOM: TStringField;
    Query2PRENOM: TStringField;
    Query2CODEPOSTAL: TStringField;
    Query2COMMUNE: TStringField;
    Query2CODEPROTOCOLE: TStringField;
    Query2CODEIMPLANTATION: TStringField;
    Query2CODEREGION: TStringField;
    Query2TYPEEXPERIMENTATION: TStringField;
    Query2TYPEESSAI: TStringField;
    Query2IDMODERECEPTION: TIntegerField;
    Query2IDMODERECOLTE: TIntegerField;
    Query2INDEMPROP: TFloatField;
    Query2INDEMPAYE: TFloatField;
    Query2NBPARC: TFloatField;
    Query2NBECHANT: TFloatField;
    Query2NomPrenom: TStringField;
    Query2Experimentation: TStringField;
    Query2CodeEssai: TStringField;
    Query2CodePttCommune: TStringField;
    Query2ANNEE: TStringField;
    Query2INFOADRESSE: TMemoField;
    procedure Query2CalcFields(DataSet: TDataSet);
    procedure QRDBDicText3Print(sender: TObject; var Value: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  frmRapport: TfrmRapport;

implementation

{$R *.DFM}

uses
  IdDictios,Dictios;

procedure TfrmRapport.Query2CalcFields(DataSet: TDataSet);
var
  s : string;
begin
  Query2CodePTTCommune.AsString := Query2CodePostal.AsString+' '+Query2Commune.AsString;
  S := '';
  if Query2Denomination.AsString <> '' then
     S := Query2Denomination.AsString;
  if Query2Nom.AsString <> '' then
     S := S + ' '+Query2Nom.AsString;
  if Query2Prenom.AsString <> '' then
     S := S + ' '+Query2Prenom.AsString;
  Query2NomPrenom.AsString := S;// +' - '+Query1CodePTTCommune.AsString;
  Query2CodeEssai.AsString := Query2CodeProtocole.AsString+
                              Query2CodeImplantation.AsString+
                              Query2CodeRegion.AsString;
  Query2Experimentation.AsString := Query2TypeExperimentation.AsString+ ' - '+
                                    Query2TypeEssai.AsString;
end;

procedure TfrmRapport.QRDBDicText3Print(sender: TObject; var Value: String);
begin
  Value := Dictionnaires.LibelleReduitToLibelle (iddic [diDicDelegation],Value,'');
end;

end.
