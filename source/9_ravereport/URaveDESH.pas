{ 25/11/2011 22:54:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit URaveDESH;

interface

 {------------------------------------------------------------------------------


 -------------------------------------------------------------------------------}


uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UARaveDatamodule, RpRave, RpRenderPrinter, RpRenderCanvas,
  RpRenderPreview, RpDefine, RpRender, RpRenderRTF, RpCon, RpConDS, DB,
  FIBDataSet, pFIBDataSet, FIBDatabase, pFIBDatabase;

type


  TRaveDESH = class(TARaveDM)
    dsDESH: TDataSource;
    QDESH: TpFIBDataSet;
    RvDESH: TRvDataSetConnection;
    QDESHIDENTOBJ: TFIBStringField;
    QDESHIDTRIBU: TFIBIntegerField;
    QDESHIDTYPDES: TFIBIntegerField;
    QDESHIDTRAITEMENT: TFIBIntegerField;
    QDESHIDSTADEMIN: TFIBIntegerField;
    QDESHIDSTADEMAX: TFIBIntegerField;
    QDESHMELRED: TFIBStringField;
    QDESHEFFICACITE: TFIBFloatField;
    QDESHSELECTIVITE: TFIBFloatField;
    QDESHSELECTED: TFIBStringField;
    QDESHIDRECORD: TFIBIntegerField;
    QDESHPROFILCOMPO: TFIBIntegerField;
    QDESHIDOBJLOC: TFIBIntegerField;
    QDESHCOMMENTAIRE: TFIBMemoField;
    QDESHlibStadeMax: TStringField;
    QDESHlibStadeMin: TStringField;
    QDESHlibTraitement: TStringField;
    QDESHTribu: TStringField;
    QDESHNiveauTraitement: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QDESHCalcFields(DataSet: TDataSet);
  private
    { Déclarations privées }
  protected
     function  GetrequeteBrForm: String; Override;
     procedure PlaceRequetes;override;//Met les requêtes variables dans les datasets
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
 uses
    UMadDESH,CtnDbTools,CtnConsts,SqlTxtRtns,
    IdDictios,Dictios; //Ajouter le nom de l'unité du browse


procedure TRaveDESH.DataModuleCreate(Sender: TObject);
begin
    inherited;
    FMasterOne:=QDESH;//ajt desc
    FNomRapport:='RvDESH';//Nom du rapport à imprimer si plusieurs.
end;

function TRaveDESH.GetrequeteBrForm: String;
begin
   result := MadDESH.FIBDSDoseProduit.SelectSQL.Text;
end;

//----------------------- Partie très spécifique -------------------------------
procedure TRaveDESH.PlaceRequetes;
begin
  inherited;
end;

procedure TRaveDESH.QDESHCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
  begin
    FieldByName ('Tribu').AsString := IDToLibelle (idDic [diDicTribu],
                                                        FieldByName ('IdTribu').AsInteger,stAliasHector_base);
    FieldByName ('NiveauTraitement').AsString := IDToLibelle (idDic [diDicNiveauDesherbage],
                                                        FieldByName ('IdTraitement').AsInteger,stAliasHector_base);

    //stademin stade max à déterminer  -----------------------------------------
    FieldByName ('LibStadeMin').AsString :=FieldByName ('IdStadeMin').AsString;
    FieldByName ('LibStadeMax').AsString :=FieldByName ('IdStadeMax').AsString;

                                                               //diDicStadeAdventices diDicStadeBetterave
    FieldByName ('LibStadeMin').AsString := IDToLibelle (idDic [diDicStadesAdventices],
                                                        FieldByName ('IdStadeMin').AsInteger,stAliasHector_base);
    FieldByName ('LibStadeMax').AsString := IDToLibelle (idDic [diDicStadesAdventices],
                                                        FieldByName ('IdStadeMax').AsInteger,stAliasHector_base);
  end;
end;

end.

