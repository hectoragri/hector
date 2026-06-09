{ 20/10/2016 23:52:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/10/2016 22:47:37 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/05/2016 22:56:54 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 09/09/2013 22:10:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 09/09/2013 21:39:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/09/2013 18:43:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 08/06/2013 19:23:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/04/2013 23:12:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/03/2011 19:07:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 11/07/2010 23:30:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/07/2010 23:11:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/03/2010 23:22:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/08/2004 17:06:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/05/2004 11:52:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/01/2004 12:58:15 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$INCLUDE Directives.pas}
unit UbrTEO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAForm, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, IniManager,
  DictiosCtrls,UMessagesDialogs,umessages, DragDropListBox;

type
  TBrTEO = class(TAForm)
    IniManager: TIniManager;
    Bord: TPanel;
    Wizard1: TWizard;
    Indic: TLabel;
    Commandes: TToolBar;
    Plus: TToolButton;
    SKriv: TToolButton;
    Moins: TToolButton;
    Query: TToolButton;
    Refresh: TToolButton;
    Panel1: TPanel;
    CbParametre: TDicComboBox;
    Label1: TLabel;
    Panel2: TPanel;
    Cbstation: TDicListBox;
    Cbannee: TDicListBox;
    tbImporter: TToolButton;
    OpenDialog: TOpenDialog;
    CbMois: TListBox;
    tbExporter: TToolButton;
    procedure RefreshClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CbstationMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CbParametreChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure tbImporterClick(Sender: TObject);
    procedure tbExporterClick(Sender: TObject);
    procedure QueryClick(Sender: TObject);
    procedure CbstationKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Déclarations privées }
    FQueryActive : boolean;
    FQueryChanged : boolean;
    FIdProprietaireStation : integer;
    FIdTypeStationMeteo : integer;
    OldAn,Oldmo,OldJo,OldSta,OldPmtr:Integer;
    fannee,fmois,fjoour,fstation:Integer;
    pmtr:Integer;
    function CanQuery:Boolean;
    procedure LectureDonnees;
//    procedure CalculCumuls;
  public
    { Déclarations publiques }
  protected
  end;



implementation

{$R *.DFM}

uses
  UMADTEO,UMadLogin,UMAP,Dictios,IdDictios,CtnSysTools,IniFiles,
  ControlTools,CtnDBTools,ObjetsStatutLib,
  udlgExporteMeteo,UQuerySTMdlg,
  CtnConsts,ConstantesMeteo;

function TBrTEO.CanQuery: Boolean;
begin
  result:=False;
  if ((CbMois.itemIndex=-1) or (Cbannee.ItemIndex=-1) or (cbparametre.ItemIndex=-1)) then exit;
  with Dictionnaires do
  begin
    if cbAnnee.ItemIndex >= 0 then
       fannee := StrToInt(LibelleToLibelleReduit(idDic[DidicListeAnnee],Cbannee.Items[cbannee.ItemIndex],''));
    if cbMois.ItemIndex >= 0 then
       fmois := StrToInt(libelleToLibelleReduit(IdDic[DidicListeMois],Cbmois.Items[cbMois.ItemIndex],''));
    if cbStation.ItemIndex >= 0 then
       fstation := LibelleToId(IdDic[DidicStationMeteO],Cbstation.Items[Cbstation.ItemIndex],'');
    pmtr := LibelleToId(IdDic[DidicTypeDonneesMeteo],cbparametre.Text,'');
  end;
  if ((fannee=0) or (fmois=0) or (fstation=0) or (Pmtr=0)) then exit;
  if ((fannee=OldAn) and (fmois=OldMo) and (fstation=OldSta) and (Pmtr=OldPmtr)) then exit;
  Result := true;
end;

procedure TBrTEO.RefreshClick(Sender: TObject);
begin
  LectureDonnees;
end;

procedure TBrTEO.FormDestroy(Sender: TObject);
begin
  inherited;
  IniManager.Close;
  IniManager.WriteValue('PARAMETRE',CBParametre.Text);
  if cbAnnee.ItemIndex >=0 then
     IniManager.WriteValue ('ANNEE',Cbannee.Items[cbAnnee.ItemIndex]);
  if cbMois.ItemIndex >=0 then
     IniManager.WriteValue ('MOIS',CbMois.Items[cbMois.ItemIndex]);
  if cbStation.ItemIndex >=0 then
     IniManager.WriteValue ('STATION',CbStation.Items[cbStation.ItemIndex]);

end;

procedure TBrTEO.FormShow(Sender: TObject);
begin
  inherited;
  IniManager.Open;
  CBParametre.Text := IniManager.ReadValue(IniManager.NomSection ,'PARAMETRE','');
  CBParametre.ItemIndex := CbParametre.Items.IndexOf(IniManager.ReadValue (IniManager.NomSection ,'PARAMETRE',''));
  cbannee.ItemIndex := CBAnnee.Items.IndexOf(IniManager.ReadValue (IniManager.NomSection ,'ANNEE',''));
  cbMois.ItemIndex := CbMois.Items.IndexOf(Inimanager.ReadValue (IniManager.NomSection ,'MOIS',''));
  CbStation.ItemIndex := CbStation.Items.IndexOf(Inimanager.ReadValue (IniManager.NomSection ,'STATION',''));

  if CBParametre.ItemIndex = 0 then
     CBParametre.ItemIndex := LRT;

  Refresh.Enabled := CanQuery;;
  Update;
  LectureDonnees;
end;

procedure TBrTEO.LectureDonnees;
begin
  if not CanQuery then Exit;//pas fini de saisir
  MadTeo.LectureDonnees(fannee,fmois,fstation);
(*
  with MadTEO.Bteo do
  begin
    Close;
{$ifdef UseFIBFibplus}
    with Params do
    begin
      ByName['Annee'].asInteger:=fannee;
      ByName['Mois'].Asinteger:=fmois;
      ByName['Station'].AsInteger:=fStation;
      ByName['heure'].AsInteger:=0;
    end;
{$endif}
    Open;
    CalculCumuls;
  end;
*)
  OldAn:=fannee;
  Oldmo:=fMois;
  Oldsta:=fStation;
  OldPmtr:=Pmtr;
  SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpFillGrid,0);
  SendMessage (Application.MainForm.Handle,WM_TODETFORM,WPDrawGraph,Pmtr);
end;

procedure TBrTEO.QueryClick(Sender: TObject);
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
//         MADTeo.PrepareQuerySTM (MADTeo.BTeo,QueryChanged,FQueryActive,nil);
       end;
  finally
    QDlg.Free;
  end;
end;

(*
procedure TBrTeo.CalculCumuls;
var
  T1,T2 : double;

begin
  with MadTEO.BTEO do
  begin
    First;
    T2 := 0;
    while not eof do
    begin  //chps calculés
      T1 := FieldByname('Temp').AsFloat;
      if T1 > 0 then
         T2 := T1+T2;
      FieldByname('CumulTemp0').AsFloat := T2;
      Next;
    end;
  end;
end;
*)

procedure TBrTEO.CbstationKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  Refresh.enabled := CanQuery;
  LectureDonnees;
end;

procedure TBrTEO.CbstationMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  Refresh.enabled := CanQuery;
  LectureDonnees;
end;

procedure TBrTEO.CbParametreChange(Sender: TObject);
begin
  inherited;
  Refresh.enabled := CanQuery;
  LectureDonnees;
end;

procedure TBrTEO.tbImporterClick(Sender: TObject);
begin
  inherited;
//  if not MadLogin.Param.isAdministrateur then exit;
  if not MadLogin.Param.isITB then exit;
  OpenDialog.FilterIndex := IniManager.ReadValueAsInteger (IniManager.NomSection ,'IMPORTFILTERINDEX',1);

  if not OpenDialog.Execute then exit;
  IniManager.WriteValueAsInteger(IniManager.NomSection ,'IMPORTFILTERINDEX',OpenDialog.FilterIndex);

  case OpenDialog.FilterIndex of
    1 : if not MadTeo.Importer (OpenDialog.FileName,true,nil,',',false) then
           MadTeo.Importer (OpenDialog.FileName,true,nil,';',false);
    2 : MadTeo.ImporterCSV(OpenDialog.FileName,true,nil,';',false);
    3 : MadTeo.ImporterCosumar (OpenDialog.FileName,true,nil,#9,false);
  end;

end;

procedure TBrTEO.tbExporterClick(Sender: TObject);
begin
  inherited;
  with TdlgExporteMeteo.Create(self) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

end.
