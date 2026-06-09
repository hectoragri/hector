{ 25/11/2011 22:54:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit URaveBIB;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UARaveDatamodule, RpRenderPrinter, RpRenderCanvas, RpRenderPreview,
  RpRender, RpRenderRTF, RpDefine, RpRave, DB, FIBDataSet, RpCon, RpConDS,
  pFIBDataSet,IdDictios,Dictios, RpBase, RpSystem, Datasnap.Provider,
  Datasnap.DBClient, FIBQuery, FIBDatabase, pFIBDatabase;

type
  TRaveBIB = class(TARaveDM)
    dsBIB: TDataSource;
    QBIB: TpFIBDataSet;
    RvBIB: TRvDataSetConnection;
    dsTYP: TDataSource;
    QTYP: TpFIBDataSet;
    RvTYP: TRvDataSetConnection;
    dsLOC: TDataSource;
    QLOC: TpFIBDataSet;
    RvLOC: TRvDataSetConnection;
    QLOCIDENTOBJ: TFIBStringField;
    QLOCIDOBJLOC: TFIBIntegerField;
    QLOCDATEMODIFICATION: TFIBDateTimeField;
    QLOCDESCRIPTION: TFIBStringField;
    QLOCIDLOCALISATION: TFIBIntegerField;
    QLOCPROPRIETAIRE: TFIBStringField;
    QLOCCALCREPORT: TStringField;
    QLOCLIBTYPEINFO: TStringField;
    QLOCIDINFORMATION: TIntegerField;
    QTYPIDENTOBJ: TFIBStringField;
    QTYPDATEREALISATION: TFIBDateTimeField;
    QTYPNOM: TFIBStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure RvBIBValidateRow(Connection: TRvCustomConnection;var ValidRow: Boolean);
    procedure QLOCCalcFields(DataSet: TDataSet);
  private
    { Déclarations privées }
  protected
    function  GetrequeteBrForm: String; Override;
  public
    { Déclarations publiques }
    procedure preparerapport(nom:string=''); override;
  end;


implementation

{$R *.dfm}
uses
    UMad,
    CtnDbTools,
    CtnConsts,
    SqlTxtRtns; //Ajouter le nom de l'unité du browse


procedure TRaveBIB.DataModuleCreate(Sender: TObject);
begin
    inherited;
    FMasterOne:=QBIB;//ajt desc
    FNomRapport:='RvBIB';//Nom du rapport à imprimer si plusieurs.
end;

function TRaveBIB.GetrequeteBrForm: String;
begin
   //Va chercher la requête du browser dans le module de départ.
   //FibBRdataset.selectSql.text;
   result:=mad.BBIB.SelectSQL.Text;
end;

//nom contient le nom du rapport en question. Nom ne sert pas pour l'instant
procedure TRaveBIB.preparerapport(nom: string='');
begin
   FNomRapport:='RvBIB';
   inherited;
end;


procedure TRaveBIB.QLOCCalcFields(DataSet: TDataSet);
var
  value:String;
begin
     Value := Dictionnaires.IDToLibelle(iddic[diDicLocalisationMesure], QLOC.FieldByname ('idlocalisation').asInteger,stAliasHector_base)
      + ' - '+QLOC.FieldByName ('Proprietaire').AsString;
     Qloc.FieldByName('CALCREPORT').AsString:=Value;
     //--------Ajout pour rave : Information en toutes lettres ----------------
     value:= Dictionnaires.IDToLibelle(iddic[diDicTypeInformation], QLOC.FieldByname ('idInformation').asInteger,stAliasHector_base);
     QLoc.FieldByName('LibTypeInfo').AsString:=value;
end;



procedure TRaveBIB.RvBIBValidateRow(Connection: TRvCustomConnection;var ValidRow: Boolean);
begin
   //Fin Ajt 15h11
    inherited;
   // self.rafraichitDetails;   A approfondir si possible
    if (QBIB.FieldByName('IdentObj').AsString='') then validRow:=false;
    if (QBIB.eOf) then validRow:=false;
    if (QBIB.isEmpty) then validRow:=false;
   //BIB : IdentObj,Annee,CODEPROTOCOLE,LieuEssai,Rubrique,DateSemis,DateRecolte,Parcelle
   //TYP   : dateRealisation,nom,identObj
   //LOC :
   //Ajt 15h11

    if validRow then
    begin
   (* QLoc.Close;
    QTYP.Close;
    QLoc.SelectSQL.Text:='SELECT IdentObj,IDObjLOC,DATEMODIFICATION,IDINFORMATION,DESCRIPTION,IDLOCALISATION,PROPRIETAIRE FROM HECLOC50 WHERE IDENTOBJ='''+QBIB.FieldByName('IdentObj').AsString+'''';
    QTYP.SelectSQL.Text:='SELECT IdentObj,dateRealisation,nom FROM HECTYP50 WHERE IDENTOBJ='''+QBIB.FieldByName('IdentObj').AsString+'''';
    QLoc.OPEN;
    Application.Processmessages;
    QTYP.OPEN;
    Application.Processmessages;
    end;   *)
    Qloc.Close;
    QTyp.Close;
    //QLoc.ParamByName('IDENTOBJ').AsString:=QBIB.FieldByName('IdentObj').AsString;
    // QTYP.ParamByName('IDENTOBJ').AsString:=QBIB.FieldByName('IdentObj').AsString;
    QLoc.Open;
    QTyp.Open;
    end;


end;

end.



