{ 25/11/2011 22:54:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit URaveIND;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UARaveDatamodule, RpRave, RpRenderPrinter, RpRenderCanvas,
  RpRenderPreview, RpDefine, RpRender, RpRenderRTF, DB, FIBDataSet, pFIBDataSet,
  RpCon, RpConDS, RpBase, RpSystem;

type
  TRaveIND = class(TARaveDM)
    RvIND: TRvDataSetConnection;
    DsIndemnite: TDataSource;
    dsDetIND: TDataSource;
    QdetIND: TpFIBDataSet;
    QdetINDDENOMINATION: TFIBStringField;
    QdetINDNOM: TFIBStringField;
    QdetINDPRENOM: TFIBStringField;
    QdetINDCODEPOSTAL: TFIBStringField;
    QdetINDCOMMUNE: TFIBStringField;
    QdetINDCODEPROTOCOLE: TFIBStringField;
    QdetINDANNEE: TFIBStringField;
    QdetINDCODEIMPLANTATION: TFIBStringField;
    QdetINDCODEREGION: TFIBStringField;
    QdetINDLIEUESSAI: TFIBStringField;
    QdetINDRUBRIQUE: TFIBStringField;
    QdetINDTYPEEXPERIMENTATION: TFIBStringField;
    QdetINDTYPEESSAI: TFIBStringField;
    QdetINDIDENTOBJEX: TFIBStringField;
    QdetINDIDMODERECEPTION: TFIBIntegerField;
    QdetINDIDMODERECOLTE: TFIBIntegerField;
    QdetINDINDEMPROP: TFIBFloatField;
    QdetINDINDEMPAYE: TFIBFloatField;
    QdetINDcodeEssai: TStringField;
    QdetINDCodepttCommune: TStringField;
    QdetINDModeRecolte: TStringField;
    QdetINDStation: TStringField;
    QdetINDExperimentation: TStringField;
    RvDetIND: TRvDataSetConnection;
    QIndemnite: TpFIBDataSet;
    QIndemniteDENOMINATION: TStringField;
    QIndemniteNOM: TStringField;
    QIndemnitePRENOM: TStringField;
    QIndemniteCODEPOSTAL: TStringField;
    QIndemniteCOMMUNE: TStringField;
    QIndemniteNomPrenom: TStringField;
    QIndemniteExperimentation: TStringField;
    QIndemniteCodeEssai: TStringField;
    QIndemniteCodePttCommune: TStringField;
    QIndemniteINFOADRESSE: TMemoField;
    QIndemniteidentobjex: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure RvINDValidateRow(Connection: TRvCustomConnection;
      var ValidRow: Boolean);
    procedure QdetINDCalcFields(DataSet: TDataSet);
    procedure QIndemniteCalcFields(DataSet: TDataSet);
  private
    { Déclarations privées }
  protected
     function  GetrequeteBrForm: String; Override;
     procedure PlaceRequetes;override;//Met les requêtes variables dans les datasets
  public
    { Déclarations publiques }
     { Déclarations publiques }
    procedure preparerapport(nom:string=''); override;
  end;


implementation

{$R *.dfm}
uses
    UMad,CtnDbTools,CtnConsts,SqlTxtRtns,idDictios; //Ajouter le nom de l'unité du browse

{ TARaveDM1 }

procedure TRaveIND.DataModuleCreate(Sender: TObject);
begin
    inherited;
    FMasterOne:=QIndemnite;//ajt desc
    FNomRapport:='RvIndemnite';//Nom du rapport à imprimer si plusieurs.
end;

function TRaveIND.GetrequeteBrForm: String;
begin
   //Va chercher la requête du browser dans le module de départ.
   //FibBRdataset.selectSql.text;
   //result:=mad.BBIB.SelectSQL.Text; //TODO A mettre
end;

procedure TRaveIND.PlaceRequetes;
var
  Parser:TSQLParser;
  s : string;
  i,j:integer;
begin
  with QIndemnite do
  begin
    Active := false;
    Parser:=TSQLParser.Create(Mad.BBIB.SelectSQL.Text);
    try
      s := parser.MainWhereClause(i,j);
      Parser.SQLText := SelectSQL.Text;
      SelectSQL.text := parser.SetWhereClause(0,s);
      //Requête SQL pur le rapport 2011.11.16
    finally
     Parser.Free
    end;
    QIndemnite.Prepare;
    Active := true;
    QIndemnite.SelectSQL.saveToFile('c:\doc\requeteIndemnite.txt');
  end;
  //Debug 18.04.2012

  //---- Détail des essais mis explicitement -----------------------------------
  with QDetInd do
  begin
    Active := false;
    Parser:=TSQLParser.Create(Mad.BBIB.SelectSQL.Text);
    try
      s := parser.MainWhereClause(i,j);
      Parser.SQLText := SelectSQL.Text;
      SelectSQL.text := parser.SetWhereClause(0,s);
    finally
     Parser.Free
    end;
    QdetIND.Prepare;
    Active := true;
  end;
end;

procedure TRaveIND.preparerapport(nom: string);
begin
   FNomRapport:='RvIndemnite';
   inherited;
end;

procedure TRaveIND.QdetINDCalcFields(DataSet: TDataSet);
begin
  inherited;
  //juste Pour table "détail" en fait...Peut aussi se faire au niveau du report...
  QDetINDCodeEssai.AsString := QDetINDCodeProtocole.AsString+
                               QDetINDCodeImplantation.AsString+
                               QDetINDCodeRegion.AsString;

  QDetINDExperimentation.AsString := QDetINDTypeExperimentation.AsString+ ' - '+
                                     QDetINDTypeEssai.AsString;
  //----------------------------------------------------------------------------
  //Champs calculés pour afficher les valeurs données par des Id
  QDetINDModeRecolte.AsString := GetTextFromID(QDetINDIDMODERECOLTE.AsInteger,diDicModeRecolte);
  QDetINDStation.AsString := GetTextFromID(QDetINDIDmodeReception.asInteger,diDicModeReception);
end;

procedure TRaveIND.QIndemniteCalcFields(DataSet: TDataSet);
  var
  s : string;
begin
  inherited;
  QIndemniteCodePTTCommune.AsString := QIndemniteCodePostal.AsString+' '+QIndemniteCommune.AsString;
  S := '';
  
  if QIndemniteDenomination.AsString <> '' then
     S := QIndemniteDenomination.AsString;
  if QIndemniteNom.AsString <> '' then
     S := S + ' '+QIndemniteNom.AsString;
  if QIndemnitePrenom.AsString <> '' then
     S := S + ' '+QIndemnitePrenom.AsString;
  QIndemniteNomPrenom.AsString := S;// +' - '+Query1CodePTTCommune.AsString;
end;


procedure TRaveIND.RvINDValidateRow(Connection: TRvCustomConnection; var ValidRow: Boolean);
begin
    inherited;
    self.rafraichitDetails;
end;

end.

