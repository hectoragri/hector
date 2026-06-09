{ 26/09/2016 22:46:28 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/02/2014 19:52:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/06/2004 17:42:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UExpertANA;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard,
   ExtCtrls, StdCtrls,
  ExpertManager, HeCtn, CtnHecDna50Lib, CtnHecAna50Lib, DictiosCtrls,
  DragDropListBox, IniManager;

type
  TExpertANA = class(TAexpert)
    PhysBox: TCheckBox;
    ChimBox: TCheckBox;
    NemaBox: TCheckBox;
    AllBox: TCheckBox;
    TabSheet5: TTabSheet;
    PoolChoix: TDicListBox;
    MonChoix: TListBox;
    Panel9: TPanel;
    AddBtn: TSpeedButton;
    DelBtn: TSpeedButton;
    Panel10: TPanel;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_okClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure AllBoxClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
  private
    { Déclarations privées }
    Function ConditionsValidation:Boolean;
    Function ConditionsSuite:Boolean;
    Procedure CreateObjectsFromList(List:TListBox);
  public
    { Déclarations publiques }
     LocalANA:TCustCtnHecANA50;
  end;
(*
           diDicTypeAnalyseSol   ,                //28
					 diDicAnalyseSolPhysique, 	 						//1185
					 diDicAnalyseSolChimique, 	 						//1186
					 diDicAnalyseSolBioAgresseur,						//1187
*)


implementation

{$R *.DFM}
uses
  CtnConsts,dictios,IdDictios;

//********************** Defilement des pages selon Option*********

procedure TExpertANA.FormShow(Sender: TObject);
begin
  inherited;
  PoolChoix.Items.Clear;
  Monchoix.Items.Clear;
  ConfirmCancel := false;
end;

function TExpertANA.ConditionsSuite: Boolean;
begin
  Result:=False;
  TSParametres.tag:=0;
  If Physbox.checked then Result:=True;
  If ChimBox.checked then result:=true;
  IF NemaBox.checked then result:=true;
  IF allbox.Checked then Result:=True;
  if result then TSParametres.Tag:=1;
end;

//**************************************************************************
//                       Traitement travail
//**************************************************************************


procedure TExpertANA.FormDestroy(Sender: TObject);
begin
  LocalANA := NIL;
  inherited;
end;

procedure TExpertANA.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  LocalANA := Nil;
end;

procedure TExpertANA.CreateObjectsFromList(List: TListBox);
Var
  NewDna:TCustCtnHecDNA50;
  i:integer;
  st:string;

begin
  If not assigned(List) then exit;
  If list.Items.count=0 then exit;
  for i:=0 to list.Items.count-1 Do
  Begin
    St := List.Items[i];//exp
    NewDna := LocalANA.CtnList.CreateAndAddCtnObject As TCustCtnHecDNA50;
    NewDna.IdTypeAnalyse := Dictionnaires.LibelleToID(IdDic[DidicTypeAnalyseSol],St,stAliasHector_base);
    NewDna.IdUnite := Dictionnaires.LibelleToIDUnite(IdDic[DidicTypeAnalyseSol],St,stAliasHector_base);
  end;
end;

procedure TExpertANA.btn_forrigeClick(Sender: TObject);
begin
  Btn_Neste.Enabled := ConditionsSuite;
  inherited;
end;

procedure TExpertANA.btn_nesteClick(Sender: TObject);
begin
  // remplit les listes
  PoolChoix.Items.Clear;
  Monchoix.Items.Clear;

  If Physbox.checked then
     PoolChoix.Items.AddStrings(Dictionnaires.Dictionnaire (IdDic[DidicAnalyseSolPhysique],'') );
  If ChimBox.checked then
     PoolChoix.Items.AddStrings(Dictionnaires.Dictionnaire (IdDic[DidicAnalyseSolChimique],'') );
  IF NemaBox.checked then
     PoolChoix.Items.AddStrings(Dictionnaires.Dictionnaire (IdDic[DidicAnalyseSolBioAgresseur],'') );
  IF allbox.Checked then
     begin
       PoolChoix.Items.Clear;
       PoolChoix.Items.AddStrings(Dictionnaires.Dictionnaire (IdDic[DidicTypeAnalyseSol],'') );
     end;
  inherited;
end;

procedure TExpertANA.btn_okClick(Sender: TObject);
begin
  CreateObjectsFromList(MonChoix);
  inherited; //Close usw
end;

function TExpertANA.ConditionsValidation: Boolean;
begin
  Result := False;
  If MonChoix.items.count <>0 Then
     result:=True;
end;

procedure TExpertANA.DelBtnClick(Sender: TObject);
VAR
 i,j:Integer;
 element : string;

begin
  If MonChoix.Items.Count=0 THEN EXIT;
  FOR i:=MonChoix.Items.count-1 DownTO 0 DO
    IF MonChoix.selected[i] THEN
       begin
         Element := MonChoix.Items[i];
         MonChoix.Items.delete(i);

         IF PoolChoix.Items.IndexOf(element)=-1 THEN
            PoolChoix.Items.ADD(element);
       end;
  Btn_OK.Enabled := ConditionsValidation;
end;


procedure TExpertANA.AddBtnClick(Sender: TObject);
Var
  i,j:integer;
  element:String;

begin
  inherited;
   FOR i:=0 TO PoolChoix.Items.count-1 DO
    IF PoolChoix.selected[i] THEN
       BEGIN
         Element:=PoolChoix.Items[i];
         IF MonChoix.Items.IndexOf(element)=-1 THEN
            MonChoix.Items.ADD(element);
       END;

   FOR i:=PoolChoix.Items.count-1 DOwnto 0 do
    IF PoolChoix.selected[i] THEN
       BEGIN
         Element := PoolChoix.Items[i];
         j := PoolChoix.Items.IndexOf(element);
         if j <>-1 THEN
            PoolChoix.Items.Delete(j);
       END;

   Btn_OK.Enabled:=ConditionsValidation;
end;

procedure TExpertANA.AllBoxClick(Sender: TObject);
begin
  inherited;
  Btn_Neste.Enabled := ConditionsSuite;
  Btn_OK.Enabled := ConditionsValidation;
end;

end.
