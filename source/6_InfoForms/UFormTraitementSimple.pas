{ 14/05/2013 15:53:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 06/05/2013 20:11:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/04/2012 18:54:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/04/2012 23:52:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:14:31 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/12/2010 18:56:58 (GMT+1:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 11/10/2007 15:17:10 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 15:55:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:46:59 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 09/04/2003 10:07:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UFormTraitementSimple;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,
  CtnHecEnn50Lib, Db, CtnHecPro50Lib, HeCtn, CtnHecTra50Lib,
  CtnMasterHecPRO50Lib, CtnMasterHecENN50Lib, CtnMasterHecTRA50Lib,
  dbgridsVert, dbGridVertPlus, Grids, DBGrids, dbGridPlus, DictiosCtrls,
  IniManager,
  Constantes,JvDBControls,
  JPSplitr,UEditeur,UMessages, WPToolsInterface,
  PageControlEx, JvExDBGrids, JvDBGrid, Informations;

type
  TFormTraitementSimple = class(TADetInfo)
    TRA: TCtnHECTRA50;
    STRA: TDataSource;
    SetTRA: TCtnDataSet;
    CtnListPRO: TCtnObjectList;
    PRO: TCtnHECPRO50;
    SetPRO: TCtnDataSet;
    SPRO: TDataSource;
    MPRO: TMasterCtnHECPRO50;
    MTRA: TMasterCtnHECTRA50;
    PC: TPageControlEx;
    TSTraitement: TTabSheet;
    GrilleVertTra: TDBControlGridVert;
    Panel1: TPanel;
    PanelPRO: TPanel;
    GrHorPRO: TDBControlGrid;
    Panel4: TPanel;
    ToolBar1: TToolBar;
    ToolBar3: TToolBar;
    ToolButton4: TToolButton;
    AssistantPro: TToolButton;
    NAVIGPRO: TDBNavigator;
    JPSplitter1: TJPSplitter;

    procedure SetTRAAfterScroll(DataSet: TDataSet);
    procedure GrHorPROCloseUp(Sender: TObject; FieldName: String);
    procedure PCChange(Sender: TObject);
    procedure SetPROAfterInsert(DataSet: TDataSet);
    procedure AssistantProClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure VoirTexteClick(Sender: TObject);
    procedure NavigTRABeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure ToolButton4MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
    procedure CtnListTRACreateObject(Sender: TObject);
    procedure CtnListENNCreateObject(Sender: TObject);
  Protected
    procedure setlectureSeule(value:boolean); Override;
    Procedure setchildlectureSeule(Value : boolean);
  private
    { Déclarations privées}
    procedure InternalSetTRAAfterScroll(DataSet: TDataSet);
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
  UMAP,dictios,IdDictios,UExpertFormTra, UMAD;

{ TFormTRA }


procedure TFormTraitementSimple.InternalSetTRAAfterScroll(DataSet: TDataSet);
var
  Ctn : TCustomCtnObject;
  CtnTmp : TCustomCtnObject;

begin
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;
  Ctn := MTRA.ObjectItems[setTRA.recno-1];
  if Assigned (Ctn) then
     begin
       CtnTmp := Ctn.CtnObjectByClassName (MPRO.ClassName);
       if Assigned (CtnTmp) then
          begin
            TMasterCtnHecPro50(ctnTmp).IdTypeTraitement := TCustCtnHecTRA50(Ctn).IdTypeTraitement;
            MPRO.IdTypeTraitement := TCustCtnHecTRA50(Ctn).IdTypeTraitement;
//            if setPRO.ctnObject =nil then
//               setPRO.CtnObject := CtnTmp.CtnList.CtnDetail;
//            CtnTmp.CtnList.EnabledAddInsert := true;
          end;

     end;
end;

procedure TFormTraitementSimple.SetTRAAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if PC.ActivePage <> TStraitement then
     PC.ActivePage := TStraitement;
  InternalSetTRAAfterScroll(DataSet);
end;

procedure TFormTraitementSimple.GrHorPROCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
(*
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,setPRO);
*)
end;

procedure TFormTraitementSimple.PCChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  if PC.ActivePage = TStraitement then
     begin
       try
         if setTra.State in [dsEdit, dsInsert] then
            setTra.Post;
         if SetTRA.recordCount = 0 then
            AllowChange := false;
       except
       end;
     end;
end;

procedure TFormTraitementSimple.PCChange(Sender: TObject);
begin
  inherited;
  if SetTRA.recordCount <> 0 then
     setChildLectureseule(LectureSeule)
  else
   begin
     setChildlectureSeule(true);
     exit;
   end;

end;

procedure TFormTraitementSimple.SetPROAfterInsert(DataSet: TDataSet);
Var
 obj:TCustCtnHECPRO50;

begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;
//     Obj := setPRO.InsertedObject as TCustCtnHecPRO50
//    else
// Modif 30/05/2001
  if not (setPRO.State in [dsInsert,dsEdit]) then
     setPro.Edit;
//  setPRO.FieldByName ('IdTypeProduit').AsInteger := TMasterCtnHecPRO50(ctnListPRO.CtnMaster).IdTypetraitement;
// Fin modif

  Obj:=(setPRO.CtnObject.ObjectDetails[SetPRO.RecNo-1] as TCustCtnHecPRO50);
  if Assigned (Obj) then
     begin
       obj.idobjloc := TMasterCtnHecPRO50(ctnListPRO.CtnMaster).IdObjLoc;
//       Obj.IdTypeProduit := TMasterCtnHecPRO50(ctnListPRO.CtnMaster).IdTypetraitement;
     end;
end;

procedure TFormTraitementSimple.AssistantProClick(Sender: TObject);
var
 Assistant : TExpertFormTra;
 i:integer;
 tpro,pro:longint;
 IdsousDic:Longint;
 unite:longint;
 SousDic:DicIdtype;

 function GiveIdTypeProd (Aux:string):longint;far;
 begin
   Aux:=Copy(aux,1,pos('===>',aux)-1);
   Result:=Dictionnaires.libelleToId(IdDic[DiDictypeTraitement],aux,'');
 end;

 function GiveIdProd(aux:string;Const dct:dicIdType):longint;far;
 begin
    aux:=copy(Aux,pos('===>',aux)+4,255);
    result:=dictionnaires.LibelleToid(IdDic[dct],Aux,'');
 end;

 function GiveIdUnite(aux:string;Const Dct:dicIdType):longint;far;
 begin
    aux:=copy(Aux,pos('===>',aux)+4,255);
    result:=dictionnaires.LibelleToidUnite(IdDic[dct],Aux,'');
 end;

begin
  if Settra.RecordCount=0 then
     begin
       ShowMessage('Action impossible : définir d''abord un traitement.');
       exit;
     end;

  Assistant := TExpertFormTRA.Create(self);
  Assistant.showModal;
  if Assistant.ModalResult=MrOK then
     with Assistant.ChoixDefinitif Do
     begin
       if Items.Count<>0 then
          begin
            for i:=0 to items.Count-1 do
            begin
              Tpro:=giveIdTypeprod(Items[i]);
              IdSousDic:=Dictionnaires.GetIdSousDicFromID(TPro,'');
              SousDic:=GetDicIDtype(IdSousDic);
              Pro:=GiveIdprod(Items[i],SousDic);
              Unite:=GiveIdUnite(Items[i],SousDic);
              SetPro.Append;
              setPro.FieldByName('IdTypeproduit').AsInteger:=TPro;
              setPro.FieldbyName('IdProduit').AsInteger:=Pro;
              SetPro.fieldbyname('IdUnite').AsInteger:=Unite;
            end;

     end;
    end;
  Assistant.Free;
end;

procedure TFormTraitementSimple.OKClick(Sender: TObject);
begin
  //RAPPEL:Pour les infos, ce bouton ne sert à rien
  //En Runtime, il est caché :
  //VOIR DetLOC pour ce qui ccerne les validations (Btn OK de DetLOC)
  inherited;
end;

procedure TFormTraitementSimple.setlectureSeule(value:boolean);
begin
  inherited;
  if SetTRA.recordCount <> 0 then
     setChildLectureseule(Value)
   else
     setChildlectureSeule(TRUE);
end;

procedure TFormTraitementSimple.setChildLectureSeule(Value : boolean);
begin
end;

procedure TFormTraitementSimple.VoirTexteClick(Sender: TObject);
var
  Editeur:TEditeur;
  TableAff  : TAfficheur;
begin

   (* -Lignes désactivées servant au déboguage de CtnMasterHecTRA50.Doreport

    Editeur:=TEditeur.create(Self);
    editeur.caption:=Caption+' ( Rapport )';
    //pas fini : Ici l'objet fait le texte à afficher ds l'éditeur
     TableAff := TAfficheur.Create(Self);
     SendMessage(Application.MainForm.handle,WM_Ajoutepage,0,Longint(Editeur));
    try
    MTRA.DoReport(TableAff);
    if TableAff.NombreLigne <> 0 then
       TableAff.Visualise(Editeur.WPRichText);
    finally
    TableAff.Free;
    TableAff:=Nil;
    end;
   //
   *)
end;

procedure TFormTraitementSimple.NavigTRABeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  if TDBNavigator(sender).Datasource  = SPRO then
     GrHorPRO.EndEdit;

  inherited;
  case Button of
    nbInsert :
      begin
        try
          if TDBNavigator(sender).Datasource  = SPRO then
             GrHorPRO.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TFormTraitementSimple.ToolButton4MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.ObjTemp := setPRO.CtnObject as TCustCtnHecPro50;
end;

procedure TFormTraitementSimple.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := TSTraitement;
end;

procedure TFormTraitementSimple.CtnListTRACreateObject(Sender: TObject);
begin
  inherited;
  with Sender as TCustCtnHecTRA50 do
  begin
    DateRealisation := SysUtils.Date;
  end;
end;

procedure TFormTraitementSimple.CtnListENNCreateObject(Sender: TObject);
begin
  inherited;
  with Sender as TCustCtnHecENN50 do
  begin
    DateRealisation := SysUtils.Date;
  end;
end;

initialization
//  RegisterInformationForm(IDInfoConditionTraitementSimple,TFormTraitementSimple,tfGrand,'MTRA',TMasterCtnHECTRA50);
  RegisterInformationForm(IDInfoConditionTraitementSimple,TFormTraitementSimple,tfGrand,'TRA',TCtnHECTRA50);
finalization
  UnRegisterInformationForm (IDInfoConditionTraitementSimple);
end.
