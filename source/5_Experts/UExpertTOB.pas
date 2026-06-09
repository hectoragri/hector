{ 19/03/2007 17:29:30 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 15/02/2002 15:08:28 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{ 07/02/2002 15:14:39 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 07/02/2002 15:08:18 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{$include Directives.pas}
unit UExpertTOB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnHecTob50Lib, Grids, dbgridsVert, dbGridVertPlus, StdCtrls, Mask,
  DBCtrls,UMessagesDialogs, HistoryCombo,CtnDBTools, IniManager;

type
  TExpertTOB = class(TAexpert)
    Panel2: TPanel;
    Label2: TLabel;
    TOB: TCtnHECTOB50;
    SetTOB: TCtnDataSet;
    SetTOBDateCreation: TDateField;
    SetTOBNom: TStringField;
    SetTOBNomProvisoire: TStringField;
    SetTOBIdObtenteur: TIntegerField;
    SetTOBIdDistributeur: TIntegerField;
    SetTOBIdSpecification: TIntegerField;
    SetTOBIdPloidie: TIntegerField;
    SetTOBDescription: TStringField;
    SetTOBAnneeInscription: TDateField;
    SetTOBReInscription: TDateField;
    SetTOBCodeGEVES: TStringField;
    SetTOBCodeGNIS: TStringField;
    SetTOBIdentObj: TStringField;
    SetTOBIdRecord: TIntegerField;
    SetTOBIdTypeObjet: TIntegerField;
    STOB: TDataSource;
    DBControlGridVert1: TDBControlGridVert;
    SetTOBAnneeResiliation: TDateField;
    SetTOBInternet: TBooleanField;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MaskEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure DBControlGridVert1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBControlGridVert1CloseUp(Sender: TObject; FieldName: String);
    procedure btn_forrigeClick(Sender: TObject);
    procedure DBControlGridVert1RowExit(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

uses
  CtnSysTools,UMADTOB,UMadLookup,IdDictios,Dictios;

{$R *.DFM}


procedure TExpertTOB.btn_okClick(Sender: TObject);
begin
  TOB.IdElement := Dictios.CreateNewItem (IdDic[DidicVarietes],TOB.IdElement,TOB.Nom,'',0,34,TOB.IdDistributeur,0,TOB.VisibleDictionnaire);
{$ifndef UseBDE}
  if not MADTOB.BTOB.Transaction.inTransaction then
     MADTOB.BTOB.Transaction.Active := true;
{$endif}
  MADTOB.BTOB.Append;
  TOB.TransferToDataSet(MADTOB.BTOB);
  try
//    MADTOB.BTOB.ApplyUpdates;
  except
  end;
  TOB.Store;
  MADTOB.TOB.IdentObj := TOB.IdentObj;
  MADTOB.TOB.Load;
  MadLookup.Refresh ('tob');

  inherited;
end;

procedure TExpertTOB.FormShow(Sender: TObject);
var
 st:string;

begin
  inherited;
  St := intToStr (CreateIdCtnObject(TOB));
  TOB.IdentObj := PadChRightStr(St,'0',8);
  TOB.DateCreation := Date;
  SetTOB.refresh;
end;


procedure TExpertTOB.MaskEdit1KeyPress(Sender: TObject; var Key: Char);
begin
  key:=UpperTouch(Key);
  inherited;
end;

procedure TExpertTOB.DBControlGridVert1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Trim(TOB.Nom)= '' then
     begin
       Btn_OK.enabled := false;
       exit;
     end;
  if (TOB.Nom<>'') and (TOB.IdentOBj<>'') then
     Btn_OK.Enabled := true; //Minimum requis
end;


procedure TExpertTOB.DBControlGridVert1CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if FieldName <> 'Nom' then EXIT;
  if (Sender is TDBHistoryComboBox)  then
     begin
       TOB.NOM := (Sender as TDBHistoryComboBox).text;
       if ((Trim(TOB.Nom) <> '') and (trim(tob.identObj)<>'')) then
          Btn_OK.Enabled := true
        else
          Btn_OK.Enabled:=False;
     end;
end;

procedure TExpertTOB.btn_forrigeClick(Sender: TObject);
begin
  inherited;
  TOB.ClearContent;
  SetTOB.Refresh;
  Btn_OK.Enabled := false;
  Btn_Neste.Enabled := false;
end;

procedure TExpertTOB.DBControlGridVert1RowExit(Sender: TObject);
begin
  inherited;
  if ((Trim(TOB.Nom) <> '') and (trim(tob.identObj)<>'')) then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled:=False;
end;

end.
