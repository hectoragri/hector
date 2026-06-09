{ 23/11/2016 21:47:20 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/10/2016 23:52:57 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 06/01/2015 21:31:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 03/08/2004 16:52:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/06/2003 18:08:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 14/04/2003 19:16:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UdlgExporteMeteo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecTeo50Lib, Grids, dbgridsVert, dbGridVertPlus, DictiosCtrls,
  DblListBox, IniManager;

type
  TdlgExporteMeteo = class(TADlgForm)
    MTEO: TMasterCtnHECTEO50;
    TEO: TCtnHECTEO50;
    LTEO: TCtnObjectList;
    lbStation: TDicComboBox;
    dtDebut: TDateTimePicker;
    dtFin: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    SaveDialog: TSaveDialog;
    lbVariables: TDoubleListBox;
    Label4: TLabel;
    dtCumulTemp: TDateTimePicker;
    Label5: TLabel;
    dtCumulPluvio: TDateTimePicker;
    chkTitre: TCheckBox;
    chkCopyClipboard: TCheckBox;
    rgSeparateur: TRadioGroup;
    chkJourJulien: TCheckBox;
    procedure OKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TEOAfterLoad(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}
uses
  Constantes,
  ControlTools,
  IdDictios,Dictios,
  CtnSysTools,
  IniFiles;

procedure TdlgExporteMeteo.OKClick(Sender: TObject);
var
  Variable : array of integer;
  s : string;
  sep : string;

  procedure ChargeDonnees;
  var
    i : integer;

  begin
    MTEO.IDSTATION := lbStation.ItemID;
    MTEO.DateDebut := trunc(dtDebut.Date);
    MTEO.DateFin := trunc(dtFin.Date);
    MTEO.DateDebutCumulTemp := trunc(dtCumulTemp.Date);
    MTEO.DateDebutCumulPluvio := trunc(dtCumulPluvio.Date);
    MTEO.Modified := true;
    MTEO.CtnDetail.CreateDataset := false;
    MTEO.CtnDetail.CreateDataset := true;
    MTEO.Load;
    SetLength (Variable,lbVariables.ItemsRight.Count);
    S := '';
    for i := 0 to lbVariables.ItemsRight.Count-1 do
    begin
      Variable[i] := Dictionnaires.LibelleToId (idDic[diDicTypeDonneesMeteo],lbVariables.ItemsRight[i],'');
      S := S + IntToStr (Variable[i])+';';
    end;
  end;

begin
  inherited;
  if lbStation.ItemId = 0 then exit;
  case rgSeparateur.itemIndex of
    0 : Sep := tab;
    1 : sep := ';';
  end;
  if chkCopyClipboard.Checked then
     begin
       ChargeDonnees;
       MTEO.SaveTo ('',chkTitre.Checked,chkCopyClipboard.Checked,Variable,sep,chkJourJulien.Checked);
     end
   else
     begin
       if SaveDialog.Execute then
          begin
            if SaveDialog.FileName = '' then exit;
            ChargeDonnees;
            MTEO.SaveTo (SaveDialog.FileName,chkTitre.Checked,chkCopyClipboard.Checked,Variable,sep,chkJourJulien.Checked);
          end;
     end;

  with TIniFile.Create (IniFileName) do
  try
    WriteString ('DLGTEO','variables',S);
    WriteString ('DLGTEO','station',IntToStr(MTEO.IdStation));
    WriteString ('DLGTEO','datedebut',DateToStr(dtDebut.date));
    WriteString ('DLGTEO','datefin',DateToStr(dtfin.date));
    WriteString ('DLGTEO','datedebutcumulTemp',DateToStr(dtCumulTemp.date));
    WriteString ('DLGTEO','datedebutcumulPluvio',DateToStr(dtCumulPluvio.date));
    WriteBool ('DLGTEO','titre',chkTitre.Checked);
    WriteBool ('DLGTEO','clipboard',chkCopyClipboard.Checked);
  finally
    Free;
  end;
end;

procedure TdlgExporteMeteo.FormCreate(Sender: TObject);
var
  i : integer;
  s : string;
  l : TStringList;

begin
  inherited;
  lbVariables.ItemsLeft.AddStrings (Dictionnaires.Dictionnaire (iddic[diDicTypeDonneesMeteo],''));
  with TIniFile.Create (IniFileName) do
  try
    S := ReadString ('DLGTEO','variables','');
    l := TStringList.create;
    try
      GetDelimitedText(L,S);
      for i := 0 to L.Count-1 do
      begin
        lbVariables.leftBox.Itemindex := lbVariables.ItemsLeft.Indexof (Dictionnaires.IdToLibelle (idDic[diDicTypeDonneesMeteo],StrToInt(l[i]),''));
        lbVariables.RightOneClick(nil);
      end;
    finally
      l.Free;
    end;
    lbStation.ItemId := StrToInt(ReadString ('DLGTEO','station','0'));
    dtDebut.Date := StrToDate(ReadString ('DLGTEO','datedebut',DateToStr(dtDebut.date)));
    dtFin.Date := StrToDate(ReadString ('DLGTEO','datefin',DateToStr(dtfin.date)));
    dtCumulTemp.date := StrToDate(ReadString ('DLGTEO','datedebutcumulTemp',DateToStr(dtCumulTemp.date)));
    dtCumulPluvio.date := StrToDate(ReadString ('DLGTEO','datedebutcumulPluvio',DateToStr(dtCumulPluvio.date)));
    chkTitre.Checked := ReadBool ('DLGTEO','titre',chkTitre.Checked);
    chkCopyClipboard.Checked := ReadBool ('DLGTEO','clipboard',chkCopyClipboard.Checked);
  finally
    Free;
  end;
end;

procedure TdlgExporteMeteo.TEOAfterLoad(Sender: TObject);
begin
  inherited;
  ///ShowMessage(floattostr(TEO.FFM));
end;

end.
