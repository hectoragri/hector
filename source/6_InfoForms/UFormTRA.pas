{ 26/09/2016 22:54:04 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/05/2013 15:52:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 06/05/2013 20:11:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/05/2013 15:14:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/04/2012 22:17:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 23:26:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/10/2007 15:17:10 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 15:55:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:46:59 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 09/04/2003 10:07:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UFormTRA;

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
  TFormTRA = class(TADetInfo)
    CtnListTRA: TCtnObjectList;
    TRA: TCtnHECTRA50;
    STRA: TDataSource;
    SetTRA: TCtnDataSet;
    CtnListPRO: TCtnObjectList;
    CtnListENN: TCtnObjectList;
    PRO: TCtnHECPRO50;
    ENN: TCtnHECENN50;
    SetPRO: TCtnDataSet;
    SETENN: TCtnDataSet;
    SPRO: TDataSource;
    SENN: TDataSource;
    MPRO: TMasterCtnHECPRO50;
    MENN: TMasterCtnHECENN50;
    MTRA: TMasterCtnHECTRA50;
    PC: TPageControlEx;
    TSTraitement: TTabSheet;
    TSEnnemis: TTabSheet;
    GrilleVertenn: TDBControlGridVert;
    GrilleVertTra: TDBControlGridVert;
    Panel1: TPanel;
    Panel3: TPanel;
    JPSplitter3: TJPSplitter;
    GrHorENN: TDBControlGrid;
    Panel5: TPanel;
    NavigENN: TDBNavigator;
    ToolBar2: TToolBar;
    AssistantEnn: TToolButton;
    PanelPRO: TPanel;
    GrHorPRO: TDBControlGrid;
    Panel4: TPanel;
    ToolBar1: TToolBar;
    ToolBar3: TToolBar;
    ToolButton4: TToolButton;
    AssistantPro: TToolButton;
    NAVIGPRO: TDBNavigator;
    PanelTRA: TPanel;
    NavigTRA: TDBNavigator;
    GrHorTRA: TDBControlGrid;
    JPSplitter4: TJPSplitter;
    JPSplitter1: TJPSplitter;

    procedure SetTRAAfterScroll(DataSet: TDataSet);
    procedure GrHorPROCloseUp(Sender: TObject; FieldName: String);
    procedure PCChange(Sender: TObject);
    procedure SetPROAfterInsert(DataSet: TDataSet);
    procedure AssistantProClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure AssistantEnnClick(Sender: TObject);
    procedure VoirTexteClick(Sender: TObject);
    procedure NavigTRABeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure ToolButton4MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
    procedure CtnListTRACreateObject(Sender: TObject);
    procedure CtnListENNCreateObject(Sender: TObject);
    procedure SETENNAfterScroll(DataSet: TDataSet);
    procedure SetTRAAfterInsert(DataSet: TDataSet);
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


procedure TFormTRA.InternalSetTRAAfterScroll(DataSet: TDataSet);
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
             setPRO.CtnObject := CtnTmp.CtnList.CtnDetail;
            CtnTmp.CtnList.EnabledAddInsert := true;
          end;

       CtnTmp := Ctn.CtnObjectByClassName (MENN.ClassName);
       if Assigned (CtnTmp) then
          begin
            setENN.CtnObject := CtnTmp.CtnList.CtnDetail;
            CtnTmp.CtnList.EnabledAddInsert := true;
          end;
     end;
end;

procedure TFormTRA.SetTRAAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormTRA.SetTRAAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if PC.ActivePage <> TStraitement then
     PC.ActivePage := TStraitement;
  InternalSetTRAAfterScroll(DataSet);
end;

procedure TFormTRA.GrHorPROCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,setPRO);
end;

procedure TFormTRA.PCChanging(Sender: TObject; var AllowChange: Boolean);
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

procedure TFormTRA.PCChange(Sender: TObject);
begin
  inherited;
  if SetTRA.recordCount <> 0 then
     setChildLectureseule(LectureSeule)
  else
   begin
     setChildlectureSeule(true);
     exit;
   end;

(*
  if PC.ActivePage = TSProduits then
     begin
       try
         if setTra.State in [dsEdit, dsInsert] then
            setTra.Post;
       except
       end;
       InternalSetTRAAfterScroll(setTRA);
       if setPRO.Recno < 1 then
          if setPro.RecordCount > 0 then
             setPro.Recno := 1;
     end
   else
*)
  if PC.ActivePage = TSEnnemis then
     begin
       try
         if setTra.State in [dsEdit, dsInsert] then
            setTra.Post;
       except
       end;
       InternalSetTRAAfterScroll(setTRA);
       if setEnn.Recno < 1 then
          if setEnn.RecordCount > 0 then
             setEnn.Recno := 1;
     end
   else
  if PC.ActivePage = TStraitement then
     begin
     end;
end;

procedure TFormTRA.SetPROAfterInsert(DataSet: TDataSet);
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
   setPRO.FieldByName ('IdTypeProduit').AsInteger := TMasterCtnHecPRO50(ctnListPRO.CtnMaster).IdTypetraitement;
// Fin modif

  Obj:=(setPRO.CtnObject.ObjectDetails[SetPRO.RecNo-1] as TCustCtnHecPRO50);
  if Assigned (Obj) then
     begin
       obj.idobjloc := TMasterCtnHecPRO50(ctnListPRO.CtnMaster).IdObjLoc;
       Obj.IdTypeProduit := TMasterCtnHecPRO50(ctnListPRO.CtnMaster).IdTypetraitement;
     end;
end;

procedure TFormTRA.AssistantProClick(Sender: TObject);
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

procedure TFormTRA.OKClick(Sender: TObject);
begin
  //RAPPEL:Pour les infos, ce bouton ne sert à rien
  //En Runtime, il est caché :
  //VOIR DetLOC pour ce qui ccerne les validations (Btn OK de DetLOC)
  inherited;
end;

procedure TFormTRA.setlectureSeule(value:boolean);
begin
  inherited;
  if SetTRA.recordCount <> 0 then
     setChildLectureseule(Value)
   else
     setChildlectureSeule(TRUE);
end;

procedure TFormTRA.AssistantEnnClick(Sender: TObject);
 var
   assistant:TexpertFormTra;
   i:integer;
   Tenn,Enn:longint;
   IdsousDic:Longint;
   SousDic:DicIdtype;

 Function GiveIdTypeEnn(aux:string):longint;far;
 Begin
   Aux:=Copy(aux,1,pos('===>',aux)-1);
   Result:=Dictionnaires.libelleToId(IdDic[DiDictypeEnnemi],aux,'');
 end;

 Function GiveIdEnn(aux:string;Const dct:dicIdType):longint;far;
 Begin
    aux:=copy(Aux,pos('===>',aux)+4,255);
    result:=dictionnaires.LibelleToid(IdDic[dct],Aux,'');
 end;


begin
  if Settra.RecordCount=0 then
    begin
       ShowMessage('Action impossible : définir d''abord un traitement.');
       exit;
    end;
    assistant:=TExpertFormTRA.Create(self);
    assistant.label1.Caption:='Type d''Ennemi';
    assistant.label2.Caption:='Choisir les ennemis dans la liste';
    assistant.choixTypeProd.Dictionary:=didicTypeEnnemi;
    Assistant.caption:='Assistant choix des Ennemis';
    Assistant.showModal;
    If assistant.ModalResult=MrOK then
    with assistant.ChoixDefinitif Do
    Begin
       If items.count<>0 then
       Begin
      
       For i:=0 TO items.Count-1 DO
       begin
         TEnn:=giveIdTypeEnn(Items[i]);
         IdSousDic:=Dictionnaires.GetIdSousDicFromID(TEnn,'');
         SousDic:=GetDicIDtype(IdSousDic);
         Enn:=GiveIdEnn(Items[i],SousDic);
         SetEnn.Append;
         setEnn.FieldByName('IdTypeEnnemi').asinteger:=TEnn;
         setEnn.FieldbyName('IdEnnemi').asinteger:=Enn;
       end;
     end;
   end;
  Assistant.Free;
end;

procedure TFormTRA.setChildLectureSeule(Value : boolean);
begin
  Grillevertenn.readOnly:=Value;
  GrHorEnn.readOnly:=value;
end;

procedure TFormTRA.SETENNAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormTRA.VoirTexteClick(Sender: TObject);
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

procedure TFormTRA.NavigTRABeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  GrHorPRO.EndEdit;
  GrHorTRA.EndEdit;
  GrHorENN.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          if TDBNavigator(sender).Datasource  = STRA then
             GrHorTRA.UnselectAll
           else
          if TDBNavigator(sender).Datasource  = SPRO then
             GrHorPRO.UnselectAll
           else
          if TDBNavigator(sender).Datasource  = SENN then
             GrHorENN.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TFormTRA.ToolButton4MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.ObjTemp := setPRO.CtnObject as TCustCtnHecPro50;
end;

procedure TFormTRA.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := TSTraitement;
end;

procedure TFormTRA.CtnListTRACreateObject(Sender: TObject);
begin
  inherited;
  with Sender as TCustCtnHecTRA50 do
  begin
    DateRealisation := SysUtils.Date;
  end;
end;

procedure TFormTRA.CtnListENNCreateObject(Sender: TObject);
begin
  inherited;
  with Sender as TCustCtnHecENN50 do
  begin
    DateRealisation := SysUtils.Date;
  end;
end;

initialization
  RegisterInformationForm(IDInfoConditionTraitement,TFormTRA,tfGrand,'MTRA',TMasterCtnHECTRA50);
finalization
  UnRegisterInformationForm (IDInfoConditionTraitement);
end.
