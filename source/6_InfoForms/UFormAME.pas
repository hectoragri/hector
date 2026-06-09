{ 16/05/2013 22:28:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/05/2013 21:43:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 04/05/2013 15:14:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/04/2007 17:38:57 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 15:06:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:41:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormAME;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uAform,UADETFORM, UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, HeCtn,
  CtnHecDnr50Lib, CtnHecENR50Lib, Db, CtnHecAME50Lib, CtnHecDme50Lib,
  DBGrids, dbGridPlus, Grids, dbgridsVert, dbGridVertPlus,uMessages,
  DictiosCtrls, IniManager, JPSplitr, CtnHecEng50Lib, CtnHecDng50Lib,
  Constantes,JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, Informations;

type
  TFormAME = class(TADetInfo)
    PC: TPageControlEx;
    TSApports: TTabSheet;
    TSContenu: TTabSheet;
    SetAME: TCtnDataSet;
    SAME: TDataSource;
    SDME: TDataSource;
    SetDME: TCtnDataSet;
    SetENG: TCtnDataSet;
    SETDNG: TCtnDataSet;
    SENG: TDataSource;
    SDNG: TDataSource;
    DME: TCtnHECDME50;
    CtnListENG: TCtnObjectList;
    CtnListDME: TCtnObjectList;
    AME: TCtnHECAME50;
    Panel2: TPanel;
    Gr4: TDBControlGrid;
    Panel9: TPanel;
    Label2: TLabel;
    ToolBar2: TToolBar;
    JPSplitter2: TJPSplitter;
    PanelSaisie: TPanel;
    Gr2: TDBControlGrid;
    PanelCalcul: TPanel;
    JPSplitter1: TJPSplitter;
    Panel6: TPanel;
    GrilleCalcul: TDBControlGridVert;
    DNG: TCtnHECDNG50;
    ENG: TCtnHECENG50;
    Navig: TDBNavigator;
    NavigENG: TDBNavigator;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    Gr3: TDBControlGridVert;
    btnReference: TToolButton;
    procedure Gr2CloseUp(Sender: TObject; FieldName: String);
    procedure PCChange(Sender: TObject);
    procedure SetAMEAfterScroll(DataSet: TDataSet);
    procedure BtnReferenceClick(Sender: TObject);
    procedure NavigClick(Sender: TObject; Button: TNavigateBtn);
    procedure NavigENGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure Gr4CloseUp(Sender: TObject; FieldName: String);
    procedure SetAMEAfterInsert(DataSet: TDataSet);
    procedure SETDNGAfterInsert(DataSet: TDataSet);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
  ObjetsStatutLib, Dictios,UMAP;

{ TFormAME }

procedure TFormAME.Gr2CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if UpperCase(FieldName) = 'IDENGRAIS' then
     FillIdUnite (Sender,setAME);
end;

procedure TFormAME.Gr4CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if UpperCase(FieldName) = 'IDELEMENT' then
     FillIdUnite (Sender,setDNG);
end;

procedure TFormAME.PCChange(Sender: TObject);
begin
  inherited;
  if PC.ActivePage = TSContenu then
     begin
       SetAMEAfterScroll(SetAME);
     end;
end;

procedure TFormAME.SetAMEAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormAME.SetAMEAfterScroll(DataSet: TDataSet);
var
  Ctn : TCustomCtnObject;
  CtnENG : TCustomCtnObject;
  CtnDNG : TCustomCtnObject;
  ObjectDME : TCustomCtnObject ;

begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

  ObjectDME := (dataset as TCtnDataSet).CtnObject.CtnMasterSource;
  Ctn := ObjectDME.ObjectItems[setAME.recno-1];
  if Assigned (Ctn) then
     begin
       CtnENG := Ctn.CtnObjectByClassName (ENG.ClassName);
       CtnDNG := Ctn.CtnObjectByClassName (DNG.ClassName);
       if Assigned (CtnENG) then
          begin
//            setENG.CtnObject := CtnENG;
            with CtnENG as TCustCtnHecENG50 do
            begin
              // Modif 30/05/2001
              if not (setENG.State in [dsInsert,dsEdit]) then
                 setENG.Edit;
              setENG.FieldByName ('IdTypeAmendement').AsInteger := AME.IdTypeAmendement;
              setENG.FieldByName ('IdEngrais').AsInteger := AME.IdEngrais;
              // Fin modif

              IdTypeAmendement := AME.IdTypeAmendement;
              IdEngrais := AME.IdEngrais;
//              IdAmendement := AME.IdObj;
            end;
            SetENG.CtnObject := ctnENG;
            if Assigned (CtnDNG) then
               begin
                 setDNG.CtnObject := CtnENG.CtnList.CtnDetail;
                 CtnENG.CtnList.EnabledAddInsert := true;
               end;
          end;
     end;
  DME.CalculeTeneurElement;
end;


procedure TFormAME.SETDNGAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormAME.BtnReferenceClick(Sender: TObject);
begin
  inherited;
  if setENG.CtnObject is TCustCtnHecEng50 then
     with TCustCtnHecEng50 (setENG.CtnObject) do
     begin
       IdEngrais := AME.IdEngrais;
       if CountElement <> 0 then
          begin
            if Confirme ('Voulez-vous remplacer les teneurs déjà renseignées ?') then
               InitialiseReference;
          end
         else
          InitialiseReference;
       Refresh;
     end;
end;

procedure TFormAME.NavigClick(Sender: TObject; Button: TNavigateBtn);
begin
  Gr2.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TFormAME.NavigENGBeforeAction(Sender: TObject;Button: TNavigateBtn);
begin
  Gr4.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr4.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;


initialization
  RegisterInformationForm (IDInfoAmendement,TFormAME,tfGrand,'DME',TCtnHecDME50);
finalization
  UnRegisterInformationForm (IDInfoAmendement);
end.
