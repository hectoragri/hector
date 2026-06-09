{ 27/05/2003 17:15:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UExpertETI;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnHeceti50Lib, Grids, dbgridsVert, dbGridVertPlus, StdCtrls, DBCtrls,
  HistoryCombo, ObjetsBlocDefEssai, IniManager, AdvCombo, Lucombo;

type
  TExpertETI = class(TAexpert)
    GrETI: TDBControlGridVert;
    SetETI: TCtnDataSet;
    SourceETI: TDataSource;
    RadioGroupDebutNumerotation: TRadioGroup;
    Label1: TLabel;
    SelectionText: THistoryComboBox;
    Label2: TLabel;
    Label3: TLabel;
    procedure GrETICloseUp(Sender: TObject; FieldName: String);
    procedure RadioGroupDebutNumerotationClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Déclarations privées }
    function verifieChamps : boolean;
  public
    { Déclarations publiques }
    Essai:TCtnDefEssai;
  end;


implementation

{$R *.DFM}
uses CtnSysTools,ObjetsStatutLib, UMAD,WPToolsInterface,uediteur,UMessages;


function TExpertETI.VerifieChamps: boolean;
begin
  Result:=False;
  if RadioGroupDebutNumerotation.ItemIndex=-1 then exit;
  with Essai do
  begin
    if Etiquettes.IdOrdreNumerotation=0 then exit;
    if Etiquettes.nbEtiquettes=0 then exit;
    if Etiquettes.IdTypeEtiquette=0 then exit;
  end;
  Result := true;
end;

procedure TExpertETI.GrETICloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  Btn_Ok.enabled:=VerifieChamps;
end;

procedure TExpertETI.RadioGroupDebutNumerotationClick(Sender: TObject);
begin
  inherited;
  Btn_OK.Enabled:=VerifieChamps;
end;

procedure TExpertETI.btn_okClick(Sender: TObject);
begin
  //cas où on veut faire les étiquettes avec Wptools
  With Essai do
  Begin
    Etiquettes.IdDebutNumerotation := RadioGroupDebutNumerotation.ItemIndex+1;
    Etiquettes.Selection := SelectionText.Text;
    Etiquettes.IdentObj := Essai.IdentObj;
    Etiquettes.Store;
  end;
  inherited;
end;

procedure TExpertETI.FormShow(Sender: TObject);
Var
  St:String;

begin
  inherited;
  ConfirmCancel := false;
  St := '';
  With Essai do
  Begin
    If Copy(IdentObj,7,1)='$' then St:=' PROTOCOLE : '
      else
    if copy(IdentObj,8,1)='#' Then St:=' ESSAI : '
      Else
    if Copy(IdentObj,8,1)='$' Then St:=' IMPLANTATION PREVUE : ';

    Caption := ' ETIQUETTES '+St+Essai.IdentObj;

    SetEti.CtnObject:=Etiquettes;
    SetEti.Active := true;
    Etiquettes.IdentObj := IdentObj;
    Etiquettes.LOAD;
    RadioGroupDebutNumerotation.ItemIndex := Etiquettes.IdDebutNumerotation -1;
  end;
  Btn_Ok.enabled := VerifieChamps;
end;

procedure TExpertETI.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SetEti.CtnObject := nil;
  Essai := nil;
  inherited;
end;

end.
