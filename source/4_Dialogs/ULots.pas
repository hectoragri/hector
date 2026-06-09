{ 17/05/2004 14:27:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
{ 17/05/2004 11:10:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
{ 08/03/2002 15:47:43 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
unit ULots;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, FIBDataSet, FIBTables, HeCtn,
  CtnHecTra50Lib, ComCtrls, JvDateTimePicker, JvDBDateTimePicker,
  DBDateTime, JvExComCtrls;

type
  TFormLots = class(TForm)
    Button1: TButton;
    Memo1: TMemo;
    QryTOB: TFIBDataSet;
    Button2: TButton;
    OpenDialog: TOpenDialog;
    Label1: TLabel;
    EditAnnee: TEdit;
    JvDBDateTimePicker1: TJvDBDateTimePicker;
    CtnHECTRA501: TCtnHECTRA50;
    DataSource1: TDataSource;
    CtnDataSet1: TCtnDataSet;
    DBDateTimePicker1: TDBDateTimePicker;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure ImporteLots(l : TStringList; Annee : string);
  end;

var
  FormLots: TFormLots;

implementation

uses
  CtnConsts,CtnSysTools,CtnDbTools,Dictios,IdDictios, UMadTOB,CtnHecPro50Lib;

{$R *.DFM}

procedure TFormLots.Button1Click(Sender: TObject);
var
  L : TStringList;

begin
  if OpenDialog.FileName = '' then exit;
  Memo1.Lines.Clear;
  l := TStringList.Create;
  try
    L.LoadFromFile (OpenDialog.FileName);
    ImporteLots(l, EditAnnee.Text);
  finally
    L.SaveToFile ('lots-2001.csv');
    L.Free;
  end;
end;

procedure TFormLots.ImporteLots(l : TStringList; Annee : string);
var
  i,j : integer;
  s,t,d : string;
  l2 : TStringList;
  Obj : TCustCtnHecPro50;

begin
  l2 := TStringList.Create;
  try
    for i := 0 to L.Count-1 do
    begin
      s := l[i];
      if S <> '' then
         with MadTob do
         begin
           Lot.CtnDataSet := nil;
           Sem.CtnDataSet := nil;
           Pro.CtnDataSet := nil;
           L2.Clear;
           GetDelimitedText(L2,S);
           d := l2[0];
           if (d='02') or (d='2') then
              d := 'A'
            else
           if d='10' then
              d := 'B'
            else
           if d='14' then
              d := 'C'
            else
           if d='21' then
              d := 'D'
            else
           if d='45' then
              d := 'L'
            else
           if d='51' then
              d := 'M'
            else
           if (d='08') or (d='8') then
              d := 'M'
            else
           if d='51/08' then
              d := 'M'
            else
           if d='60' then
              d := 'O'
            else
           if d='62' then
              d := 'N'
            else
           if d='59' then
              d := 'N'
            else
           if d='76' then
              d := 'E'
            else
           if d='77' then
              d := 'I'
            else
           if (d='75') or (d='') then
              d := 'P'
            else
           if d='80' then
              d := 'S'
            else
              d := '?';

           if d = '?' then
              continue;

           Lot.ClearAllContent;
           Lot.DELEGATION := Dictionnaires.LibelleReduitToId(idDic[diDicDelegation],d,'');
           Lot.NOTICKET := Str2Int(l2[1]);
           Lot.DATEPRELEVEMENT := StrToDate (l2[2]);
           Lot.LIEU := l2[3];
           if Annee <> '' then
              Lot.Annee := Annee
            else
              Lot.Annee := YearToString (Lot.DATEPRELEVEMENT);
           Lot.IDOBJ := CreateIdCtnObject(Lot);
           Lot.IDrecord := Lot.IdObj;
           QryTOB.Close;
           QryTOB.Params[0].AsString := AnsiUpperCase(ReplaceAccentStr (l2[4]));
           QryTOB.Open;
           if QryTOB.RecordCount <> 0 then
              begin
                Lot.IDENTOBJ := QryTOB.FieldByName ('identobj').AsString;
                Sem.IdentObj := Lot.IdentObj;
                Sem.NumeroLot := l2[5];
                Sem.CodeVariete := Lot.IDENTOBJ;
                Sem.IdObjLoc := Lot.IdObj;
                t := l2[6];
                if ReplaceStrStr (t,' ','') = 'G90' then
                   begin
                     obj := LPRO.CreateAndAddCtnObject as TCustCtnHecPro50;
                     Obj.IdTypeProduit := 2400256;
                     Obj.IdProduit := 9000319;
                     Obj.Dose := 90;
                     Obj.IdUnite := 2701334;
                   end
                 else
                if ReplaceStrStr (t,' ','') = 'IMPRIMO' then
                   begin
                     obj := LPRO.CreateAndAddCtnObject as TCustCtnHecPro50;
                     Obj.IdTypeProduit := 2400256;
                     Obj.IdProduit := 39360000;
//                     Obj.Dose := 90;
//                     Obj.IdUnite := 2701334;
                   end
                 else
                if ReplaceStrStr (t,' ','') = 'C3' then
                   begin
                     obj := LPRO.CreateAndAddCtnObject as TCustCtnHecPro50;
                     Obj.IdTypeProduit := 2400256;
                     Obj.IdProduit := 7500702;
                     Obj.Dose := 3;
                     Obj.IdUnite := 2700006;
                   end
                 else
                if ReplaceStrStr (t,' ','') = 'F4' then
                   begin
                     obj := LPRO.CreateAndAddCtnObject as TCustCtnHecPro50;
                     Obj.IdTypeProduit := 2400256;
                     Obj.IdProduit := 8700640;
                     Obj.Dose := 4;
                     Obj.IdUnite := 2700006;
                   end;
                LOT.Store;
                l[i] := 'V'+l[i];
              end;
           Memo1.Lines.Add (Dictionnaires.LibelleReduitToLibelle(idDic[diDicDelegation],d,'')+' - '+
                            IntToStr(Lot.NOTICKET) +' - '+
                            DateToStr(Lot.DATEPRELEVEMENT) +' - '+
                            Lot.LIEU);
         end;
    end;
  finally
    L2.Free;
  end;
end;

procedure TFormLots.FormCreate(Sender: TObject);
begin
  CreateQuery (self,QryTOB,stAliasHector_Base,nil);
  QryTOB.Unidirectional := false;
  QryTOB.Transaction.Active := true;
end;

procedure TFormLots.Button2Click(Sender: TObject);
begin
  if OpenDialog.Execute then
     Label1.Caption := 'Fichier en cours : '+OpenDialog.FileName;
end;

end.
