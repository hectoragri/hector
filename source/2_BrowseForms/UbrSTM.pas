{ 23/10/2016 00:41:43 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/10/2016 23:52:52 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/05/2016 19:27:27 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 26/11/2015 22:49:03 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 11/02/2014 21:19:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/09/2013 18:43:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 08/06/2013 19:23:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2011 22:53:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 23/06/2011 23:30:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 13/08/2010 22:15:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/03/2010 23:23:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 30/03/2006 17:34:18 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:47:43 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:35:03 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{$include Directives.pas}
unit UbrSTM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, db,DBGrids, dbGridPlus, ComCtrls, ToolWin,
  StdCtrls, Wizard, ExtCtrls, UMessages,
  JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, Menus, DictiosCtrls, AdvCombo, Lucombo,
  HistoryCombo, Vcl.DBCtrls, QuickRpt, QRCtrls, QRDBDicText;

type
  TBrSTM = class(TAbrForm)
    btnImporter: TToolButton;
    OpenDialog: TOpenDialog;
    edtIdTypeStation: TDBDicComboBox;
    btnExportSHP: TToolButton;
    btnImporterNasa: TToolButton;
    procedure MoinsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnImporterClick(Sender: TObject);
    procedure BrGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure QueryClick(Sender: TObject);
    procedure btnExportSHPClick(Sender: TObject);
    procedure btnImporterNasaClick(Sender: TObject);
  protected
    procedure InterpreteMessage(WParam,LParam:Integer); override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

uses
  UMad,UMADLookup,UMadTEO,
  UQuerySTMdlg,DateUtils,
  idDictios,dictios,
  UdlgImportNASA;

procedure Tbrstm.InterpreteMessage(WParam,Lparam:integer);
var
 St : string;
 Mark : TBookMark;
 D : TDataset;

begin
  St := string (LParam);
  if Trim (st) = '' then exit; //vide
  if Wparam <> WpChercheEnregistrement then exit;
  if not (st[1] in ['0'..'9']) then
     begin
       FindStr := St;
       FindKeyFields := 'nom';
       try
         D := BrGrid.Datasource.Dataset;
       except
         exit;
       end;
       D.DisableControls;
       Mark := D.GetBookMark;
       D.First;
       if not FindBrowseRecord then
          begin
            D.GotoBookmark (Mark);
            D.FreeBookmark (Mark);
            D.EnableControls;
          end;
     end
   else
     begin
       D.locate('Identobj',St,[LoPartialKey]);
       D.EnableControls;
       D.AfterScroll(D);
     end;
end;

procedure TBrSTM.MoinsClick(Sender: TObject);
begin
  inherited;
  with MADTEO do
  begin
    if not Question(STM.Nom) then exit;
    if MadLookup.GetSTMExistforIdStation (STM.idStation) then
       ShowMessage ('La station est utilisée. Impossible de la supprimer.')
     else
       Mad.SuppressLocal(STM,BSTM);
  end;
end;

function TBrSTM.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TBrSTM.QueryClick(Sender: TObject);
var
  QDlg : TQuerySTMDlg;

begin
//  inherited;
  QDlg := TQuerySTMDlg.Create (self);
  try
    QDlg.QueryActive.Checked := FQueryActive;
    if QDlg.ShowModal = mrOk then
       begin
         FQueryActive := QDlg.QueryActive.Checked;
         PrepareQuery;
         ExecuteChercheLocal;
       end;
  finally
    QDlg.Free;
  end;
end;

procedure TBrSTM.FormCreate(Sender: TObject);
begin
  IniSection := 'QUERYSTM';
  inherited;
  edtIdTypeStation.Datasource := MADTEO.SBSTM;
  edtIdTypeStation.datafield := 'idtype';
end;

procedure TBrSTM.FormShow(Sender: TObject);
begin
  inherited;
  BRGrid.DataSource := MADTEO.SBSTM;
end;

procedure TBrSTM.BrGridDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  inherited;
  //But : colorie la 4ieme colonne(#3) qui ne contient pas de données (n'a pas de liaison avec datasource)
  //les cellule de la colonne se colorie en fonction d'une colonne cachée contenant IDType des stations
  //pour afficher la fonctionnalitée mettre BrGrid.Columns.Items[3].Visible := True

  BrGrid.Columns.Items[3].Visible := False;
  if DataCol = 3 then
  begin
    case BrGrid.Fields[2].AsInteger of
    0 : BRGrid.Canvas.Brush.Color:=clMaroon;
    31512961 : BRGrid.Canvas.Brush.Color:=clAqua;
    31503155 : BRGrid.Canvas.Brush.Color:=clRed;
    end;
    BRGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;


end;

procedure TBrSTM.btnExportSHPClick(Sender: TObject);
var
  oldActive : boolean;

begin
  inherited;
  oldActive := MADTEO.BSTM.Active;
  try
    MadTEO.ExportListeStationsSHP (MadTEO.BSTM);
  finally
  end;
end;

procedure TBrSTM.btnImporterClick(Sender: TObject);
begin
  inherited;
//  if not MadLoginHector.Param.isAdministrateur then exit;
  if not OpenDialog.Execute then exit;
//  MadTeo.ImporterBSK (OpenDialog.FileName,true,nil,',',false);
  MadTeo.ImporterCSV (OpenDialog.FileName,true,nil,',',false);
end;

procedure TBrSTM.btnImporterNasaClick(Sender: TObject);
var
  dlgImportNASA: TdlgImportNASA;
  l,l1 : TStringList;
  url : string;
  p : string;
  dDebut : string;
  dFin : string;
  s,s1,s2 : string;

begin
  inherited;
//http://power.larc.nasa.gov/cgi-bin/agro.cgi?email=&step=1&lon=4.316667&lat=48.966667&ms=1&ds=1&ys=2010&me=12&de=31&ye=2016&p=swv_dwn&p=T2M&p=T2MN&p=T2MX&p=RH2M&p=DFP2M&submit=Submit
//http://power.larc.nasa.gov/cgi-bin/agro.cgi?email=&step=1&lat=48.966667&lon=4.316667&ms=1&ds=1&ys=2016&me=12&de=31&ye=2016
//&submit=Yes&p=toa_dwn&p=swv_dwn&p=lwv_dwn&p=T2M&p=T2MN&p=T2MX&p=RH2M&p=DFP2M&p=RAIN&p=WS10M
//&submit=Yes&p=toa_dwn&p=swv_dwn&p=lwv_dwn&p=T2M&p=T2MN&p=T2MX&p=RH2M&p=DFP2M&p=RAIN&p=WS10M

  dlgImportNASA := TdlgImportNASA.Create(self);
  try
    if dlgImportNASA.ShowModal = mrOk then
       begin
         l := TStringList.Create;
         l1 := TStringList.Create;
         try
           l.AddStrings (dlgImportNASA.lbLiaison.Items);
           p := '&submit=Yes&p=toa_dwn&p=swv_dwn&p=lwv_dwn';
           for s in l do
           begin
             s1 := copy (s,1,pos(':',s)-1);
             s2 := Dictionnaires.LibelleToLibelleReduit (idDic[diDicTypeDonneesMeteoNASA],s1,'');
             p := p+'&p='+S2;
             l1.Add (s2);
           end;
           p := p+'&p=WS10M';

           dDebut := '&ms='+IntToStr(MonthOf(dlgImportNASA.dtDebut.Date))+'&ds='+IntToStr(DayOf(dlgImportNASA.dtDebut.Date))+'&ys='+IntToStr(YearOf(dlgImportNASA.dtDebut.Date));
           dFin := '&me='+IntToStr(MonthOf(dlgImportNASA.dtFin.Date))+'&de='+IntToStr(DayOf(dlgImportNASA.dtFin.Date))+'&ye='+IntToStr(YearOf(dlgImportNASA.dtFin.Date));
           url := 'http://power.larc.nasa.gov/cgi-bin/agro.cgi?email=&step=1';
           url := url+'&lon='+FloattoStr(MadTEO.stm.Longitude)+'&lat='+FloatToStr(madteo.stm.Latitude)+dDebut+dFin+p;
           l1.Add('WEYR');
           l1.Add('WEDAY');
           l1.Add('POSTE');
           MadTEO.ImporterNASA (MadTeo.STM.IDSTATION, url,l1,true,nil,';',false);
         finally
           l.Free;
           l1.Free;
         end;
       end;
  finally
    dlgImportNASA.Free;
  end;
end;

procedure TBrSTM.ExecuteChercheLocal;
begin
  inherited;
  MADTeo.PrepareQuerySTM (QueryChanged, FQueryActive, PrepareSQLCherche('HECSTM50', 'STM'));
end;

end.
