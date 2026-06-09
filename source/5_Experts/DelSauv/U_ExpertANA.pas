unit U_ExpertANA;

interface
{ VERSION DE EXPERTANA AVEC LISTE UNIQUE. PAS DE Pb DE CONSTANTES : DiclistBox
  Peut être installé à la place de ExpertANA si on préfère.}
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard,
  ExtCtrls, StdCtrls,
  ExpertManager, HeCtn, CtnHecDna50Lib, CtnHecAna50Lib, DictiosCtrls;

type
  TExpertANA = class(TAexpert)
    ExpertManager1: TExpertManager;
    PoolChoix: TDicListBox;
    Panel2: TPanel;
    addBtn: TSpeedButton;
    delBtn: TSpeedButton;
    MonChoix: TListBox;
    procedure PhysBoxClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_okClick(Sender: TObject);
    procedure addBtnClick(Sender: TObject);
    procedure delBtnClick(Sender: TObject);
  private
    { Déclarations privées }
    Function ConditionsValidation:Boolean;
    Function ConditionsSuite:Boolean;
    Procedure remplitListeChim;
    Procedure remplitListePhys;
    Procedure remplitListeNema;
    Procedure CreateObjectsFromList(List:TListBox);
  public
    { Déclarations publiques }
     LocalANA:TCustCtnHecANA50;
  end;

implementation

{$R *.DFM}
Uses
  dictios,IdDictios;

//********************** Defilement des pages selon Option*********


procedure TExpertANA.FormShow(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;



//**************************************************************************
//                       Traitement travail
//**************************************************************************




procedure TExpertANA.delBtnClick(Sender: TObject);
VAR
 i:Integer;
begin
   If monChoix.Items.Count=0 THEN EXIT;
   FOR i:=MonChoix.Items.count-1 DownTO 0 DO
   IF MonChoix.selected[i]=TRUE THEN
   MonChoix.Items.delete(i);
   Btn_OK.Enabled:=ConditionsValidation;
end;


procedure TExpertANA.FormDestroy(Sender: TObject);
begin
  LocalANA:=NIL;
  inherited;
end;

procedure TExpertANA.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  LocalANA:=Nil;
end;

procedure TExpertANA.CreateObjectsFromList(List: TListBox);
Var
  NewDna:TCustCtnHecDNA50;
  i:integer;
  st:string;

begin
  If not assigned(List) then exit;
  If not list.Items.count>0 then exit;
  for i:=0 to list.Items.count-1 Do
  Begin
    St:=List.Items[i];//exp
    NewDna := LocalANA.CtnList.CreateAndAddCtnObject As TCustCtnHecDNA50;
    NewDna.IdTypeAnalyse:=Dictionnaires.LibelleToID(IdDic[DidicTypeAnalyseSol],St);
    NewDna.IdUnite:=Dictionnaires.LibelleToIDUnite(IdDic[DidicTypeAnalyseSol],St);
  end;
end;

procedure TExpertANA.btn_okClick(Sender: TObject);
begin
  CreateObjectsFromList(MonChoix);
  inherited; //Close usw
end;

function TExpertANA.ConditionsValidation: Boolean;
begin
   Result:=False;
   If MonChoix.items.count<>0 Then
   result:=True;
end;

procedure TExpertANA.addBtnClick(Sender: TObject);
Var
  i:integer;
  element:String;
begin
  inherited;
  FOR i:=0 TO PhysReference.Items.count-1 DO
   IF PoolChoix.selected[i]=TRUE THEN
      BEGIN
        Element:=Physreference.Items[i];
        IF MonChoix.Items.IndexOf(element)=-1 THEN
        MonChoix.Items.ADD(element);
      END;
   Btn_OK.Enabled:=ConditionsValidation;
end;


end.
