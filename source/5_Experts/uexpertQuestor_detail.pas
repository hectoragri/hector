{ 10/01/2012 22:25:52 (GMT+1:00) > [escriou2] checked in   }
{ 08/01/2012 23:04:12 (GMT+1:00) > [escriou2] checked in   }
{ 05/01/2012 23:53:43 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/12/2011 19:10:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/12/2011 00:36:48 (GMT+1:00) > [escriou2] checked in   }
unit uexpertQuestor_detail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids,
  JvExDBGrids, JvDBGrid, dbGridPlus, dbgridsVert, dbGridVertPlus, Data.DB,
  HeCtn, ctnQuestor_masterLib;

type
  TexpertQuestor_detail = class(TAexpert)
    grDestination: TDBControlGrid;
    grSource: TDBControlGrid;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    DBControlGridVert1: TDBControlGridVert;
    MQuestor: TCtnQuestor_Master;
    DQuestor: TCtnQuestor_Detail;
    LQuestor: TCtnObjectList;
    setMQuestor: TCtnDataSet;
    setDQuestor: TCtnDataSet;
    DSMQuestor: TDataSource;
    DSDQuestor: TDataSource;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure RemplitListeDestination;
  public
    { Déclarations publiques }
  end;


implementation

uses
  UdmQuestor,CtnHecLoc_Class,Dictios,IdDictios,Informations;

{$R *.dfm}

procedure TexpertQuestor_detail.btn_okClick(Sender: TObject);
begin
  inherited;
  mQuestor.store;
end;

procedure TexpertQuestor_detail.FormShow(Sender: TObject);
begin
  inherited;
  dmQuestor.MLoc_classe.modified := true;
  dmQuestor.MLoc_classe.load;
  MQuestor.IdentObj := dmQuestor.MQuestor.IdentObj;
  MQuestor.Load;
  Btn_OK.enabled := true;
end;

procedure TexpertQuestor_detail.RemplitListeDestination;
var
  Obj : TCustCtnHECLoc_Class;
  Obj2 :   TCustCtnQuestor_detail;
  i : integer;

begin
  if mQuestor.countElement > 0 then
     begin
(*
       for i := 0 to dmQuestor.mQuestor.CountElement-1 do //vérifie s'il n'y est pas déjà
        if (dmQuestor.mQuestor.ObjectItems[i] as TCustCtnQuestor_detail).idObjessai = St then
           exit;
*)
     end;

  Obj2 := MQuestor.LCreateAndAddCtnObject as TCustCtnQuestor_detail;
  Obj2.CreateCtnLink := true;
  Obj2.IdentObj := MQuestor.IdentObj;
  obj2.idObj := MQuestor.CtnDetail.GetNewId;
  obj2.idRecord := obj2.IdObj;
//  obj2.IdObjLoc := 0;
//  Obj.IdRecord := 0;
//  Obj2.IdObjLoc := GrSource.DataSource.DataSet.fieldByName('Idobjloc').Asinteger;

  Obj2.IdInformation := GrSource.DataSource.DataSet.fieldByName('Idobjloc').Asinteger;
  i := Dictios.Dictionnaires.IDToIndex(idDic[diDicTypeInformation] ,Obj2.IdInformation,'');
  if i > 0 then
     Obj2.IdProprietaire := idPropParcelle //idDic[diDicTypeInformation]
    else
      begin
        i := Dictios.Dictionnaires.IDToIndex(idDic[diDicInfoExploitation] ,Obj2.IdInformation,'');
        if i > 0 then
           Obj2.IdProprietaire := idPropExploitation; //idDic[diDicInfoExploitation];
      end;
  obj2.CtnObjectClassName := GrSource.DataSource.DataSet.fieldByName('classname').AsString;
  obj2.IdObjLocParentNode := GrSource.DataSource.DataSet.fieldByName('IdObjLocParentNode').AsInteger;
  obj2.IdObjLocParentList := GrSource.DataSource.DataSet.fieldByName('IdObjLocParentList').AsInteger;
  obj2.Description := GrSource.DataSource.DataSet.fieldByName('description').AsString;
  Obj2.datemodification := now;
  Obj2.Modified := true;
end;

procedure TexpertQuestor_detail.SpeedButton1Click(Sender: TObject);
var
 i:Integer;

begin
  if GRsource.selectedRows.Count = 0 then
     begin
       RemplitListeDestination;
     end
   else
     begin
       for i := 0 to Grsource.selectedRows.count-1 do
       begin
         Grsource.DataSource.DataSet.bookMark := Grsource.SelectedRows.Items[i];
         RemplitListeDestination;
       end;
     end;
   Btn_Neste.Enabled:=((MQuestor.CountElement<>0)=TRUE);
end;

procedure TexpertQuestor_detail.SpeedButton2Click(Sender: TObject);
begin
  grDestination.SelectedRows.delete;
  Btn_Neste.Enabled:=((mQuestor.CountElement<>0)=TRUE);
end;

procedure TexpertQuestor_detail.SpeedButton5Click(Sender: TObject);
var
 i:Integer;

begin
  {Toute la liste}
  while not dmQuestor.setDLOC_classe.EOF do
  begin
    RemplitListeDestination;
    dmQuestor.setDLOC_classe.Next;
  end;
  //  SetIDE.REFRESH;
  Btn_Neste.Enabled:=((mQuestor.CountElement<>0)=TRUE);
end;

procedure TexpertQuestor_detail.SpeedButton6Click(Sender: TObject);
var
  i:Integer;

begin
  i := mQuestor.CountElement;
  if i=0 then exit;
  grDestination.SelectedRows.Clear;
  repeat
    Dec(i);
    mQuestor.Suppress(mQuestor.ObjectItems[i]);
  until i<=0;
  Btn_Neste.enabled := false;
end;

end.
