{ 20/04/2018 15:36:38 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/03/2018 16:00:02 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 19:44:56 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 01:08:56 (GMT+2:00) > [sysdba] checked in   }
unit ubrDictionnaires;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UABRFORM, IniManager, Grids, DBGrids, JvExDBGrids, JvDBGrid,
  dbGridPlus, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx,
  Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls, Data.DB, DictiosCtrls;

type
  TbrDictionnaires = class(TAbrForm)
    DBDicComboBox1: TDBDicComboBox;
    DBDicComboBox2: TDBDicComboBox;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BrGridCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
    procedure BrGridDrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure BrGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure MoinsClick(Sender: TObject);
  private
    { Déclarations privées }
    FNumero : string;
    FFamille : string;
    FSousFamille : string;
    FLibelle : string;
    fFiltreSQL : string;
  protected
    procedure DoQueryClick; override;
    procedure InterpreteMessage (WParam,Lparam:Longint); override;
    procedure PrepareQuery; override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMADLogin,uMADDic,uQueryDICDlg,
  Dictios,ctnSysTools,ControlTools;

{$R *.dfm}

procedure TbrDictionnaires.FormShow(Sender: TObject);
begin
  brGrid.DataSource := MADDic.SBDID;
  inherited;
  Acces(MADLogin.isAdministrateur);
end;


procedure TbrDictionnaires.InterpreteMessage(WParam, Lparam: Integer);
begin
  inherited;

end;


procedure TbrDictionnaires.MoinsClick(Sender: TObject);
begin
  inherited;
  if Question (' : Supression du dictionnaire '+IntToStr (madDic.DID.IdObj)+ '-'+
     GetLangRec (MadDic.did.lcid).cultureCode+' - '+
     madDic.DID.Famille+'-'+
     madDic.DID.SousFamille) then
     begin
       MadDic.did.Suppress;
       suppressCurrent;
     end;
end;

procedure TbrDictionnaires.PrepareQuery;
var
  s : string;

begin
  inherited;
  with IniManager do
  TRY  {Ecriture ds INI}
    FNumero := ReadValue(IniSection,'IdDictionnaire',FNumero);
    FFamille := ReadValue(IniSection,'Famille',FFamille);
    FSousFamille := ReadValue(IniSection,'SousFamille',FSousFamille);
    FLibelle := ReadValue(IniSection,'Libelle',FLibelle);

    s := readValue(IniSection,'filtresql','');

  finally
  end;

end;

function TbrDictionnaires.PrepareSQLCherche(const ATableName,AliasTable: string): string;
begin
  Result := '';
  if LocalChercheText= '' then Exit;

  result :=' union distinct '+
           ' select distinct did.* from hecdid50 did '+
           ' inner join hecdic50 DIC on DIC.iddictionnaire=did.idobj '+
           inherited PrepareSQLCherche (AtableName,'DIC')+' ';
  Result := inherited PrepareSQLCherche (AtableName,aliasTable)+' ';
end;

procedure TbrDictionnaires.BrGridCalcCellColors(Sender: TObject; Field: TField;
  State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
  inherited;
  if field.Dataset.fieldbyname('idobjsource').AsInteger <> 0 then
     aBrush.Color := clTeal;
  if Sametext(Field.Fieldname,'idobj') then
     begin
       if field.Dataset.fieldbyname('datemodification').AsFloat >
          field.Dataset.fieldbyname('dateexport').AsFloat then
          begin
            abrush.Color := clRed;
          end;
     end;

end;

procedure TbrDictionnaires.BrGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  oldColor : TColor;
  s : string;
  r : TRect;

begin
  inherited;
exit;
  if Sametext(Column.Fieldname,'idobj') then
     begin
       if BrGrid.datasource.Dataset.fieldbyname('datemodification').AsFloat >
          BrGrid.datasource.Dataset.fieldbyname('dateexport').AsFloat then
          begin
            oldColor := BrGrid.Canvas.Brush.Color;
            BrGrid.Canvas.Brush.Color := clRed;
            BrGrid.Canvas.FillRect (Rect);
//            s := field.DisplayText;
            r.Create(rect);
            BrGrid.Canvas.TextRect (R,s,[]);
            BrGrid.Canvas.Brush.Color := oldColor;


          end;
     end;

end;

procedure TbrDictionnaires.BrGridDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
var
  oldColor : TColor;
  s : string;
  r : TRect;

begin
  inherited;
exit;
  if Sametext(Field.Fieldname,'idobj') then
     begin
       if field.Dataset.fieldbyname('datemodification').AsFloat >
          field.Dataset.fieldbyname('dateexport').AsFloat then
          begin
            oldColor := BrGrid.Canvas.Brush.Color;
            BrGrid.Canvas.Brush.Color := clRed;
            BrGrid.Canvas.FillRect (Rect);
            s := field.DisplayText;
            r.Create(rect);
            BrGrid.Canvas.TextRect (R,s,[]);
            BrGrid.Canvas.Brush.Color := oldColor;
          end;
     end;
end;

procedure TbrDictionnaires.DoQueryClick;
var
  QDlg : TQueryDICDlg;
  Et_ou : Integer;

begin
 //  inherited;
  QDlg := TQueryDICDlg.Create (self);
  try
    QDlg.QueryActive.Checked := FQueryActive;
    QDlg.ChkFiltre.Checked   := FFiltreActive;

    GetDelimitedText(QDlg.FiltreComboBox.Items,MadLogin.Param.DroitRegion);

    if (QDlg.ShowModal = mrOk) then
       begin
         FQueryActive :=  QDlg.QueryActive.Checked;
         FFiltreActive := QDlg.ChkFiltre.Checked;
         //FRechercheLibre := QDlg.edtRechercheLibre.Lines.Text;
         Et_ou := QDlg.rgTypeQuery.ItemIndex;
         PrepareQuery;

         ExecuteChercheLocal;
       end;
  finally
    QDlg.Free;
  end;
end;

procedure TbrDictionnaires.ExecuteChercheLocal;
begin
  inherited;
  madDic.PrepareQueryDiD(QueryChanged, True,PrepareSQLCherche('HECDID50', 'DID'),FSQLWhereClause , fTypeRechercheLibre, InternalPrepareSQLCherche);
  QueryChanged := False;
end;

procedure TbrDictionnaires.FormCreate(Sender: TObject);
begin
  IniSection := 'QUERYDIC';
  if Maddic = nil then
     begin
       Application.CreateForm(TMADDic, MADDic);
       MADdic.Prepare;
     end;
  inherited;
end;

end.
