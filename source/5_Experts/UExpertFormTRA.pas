unit UExpertFormTRA;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, JPSplitr,
  StdCtrls, DictiosCtrls, DragDropListBox, IniManager;

type
  TExpertFormTra = class(TAexpert)
    ChoixDefinitif: TListBox;
    Panel2: TPanel;
    ChoixTypeProd: TDicListBox;
    Choixprod: TDicListBox;
    ToolBar2: TToolBar;
    Ajouter: TToolButton;
    retirer: TToolButton;
    ToutAjouter: TToolButton;
    Vider: TToolButton;
    Label1: TLabel;
    Label2: TLabel;
    procedure ViderClick(Sender: TObject);
    procedure RetirerClick(Sender: TObject);
    procedure ToutAjouterClick(Sender: TObject);
    procedure AjouterClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }

  end;


implementation
{$R *.DFM}
CONST
   Separateur='===>';


procedure TExpertFormTra.ViderClick(Sender: TObject);
var
  Aux:string;
begin
  inherited;
  Aux:='Recommencer complètement une nouvelle sélection?';
  If MessageDlg(Aux,Mtconfirmation,[MbYes,MbNo],0)=MrNo then exit;
  ChoixDefinitif.Clear;
  Btn_OK.enabled:=False;
end;



procedure TExpertFormTra.RetirerClick(Sender: TObject);
var
  i,aux:integer;
begin
   If ChoixDefinitif.Items.Count=0 THEN EXIT;//Vide
   Aux:=ChoixDefinitif.Items.count-1;
   FOR i:=Aux DownTO 0 DO
   IF ChoixDefinitif.selected[i]=TRUE THEN
   choixDefinitif.Items.delete(i);
   if ChoixDefinitif.Items.count=0 then btn_OK.Enabled:=False
   else btn_OK.enabled:=True;
end;

procedure TExpertFormTra.ToutAjouterClick(Sender: TObject);
Var
  i:integer;
  element,aux:string;
begin
   If choixProd.items.count=0 then exit;
   FOR i:=0 TO Choixprod.Items.count-1 DO
   begin
        aux:=Choixtypeprod.Items[Choixtypeprod.itemindex];
        Element:=Aux+separateur+Choixprod.Items[i];
        IF Choixdefinitif.Items.IndexOf (element)=-1 THEN
         If trim(choixprod.items[i])<>'' then
          Choixdefinitif.Items.ADD(element);
    END;
   if ChoixDefinitif.Items.count=0 then btn_OK.Enabled:=False
   else Btn_OK.enabled:=TRUE;
end;

procedure TExpertFormTra.AjouterClick(Sender: TObject);
Var
  i:integer;
  element,aux:string;
begin
   FOR i:=0 TO Choixprod.Items.count-1 DO
   IF Choixprod.selected[i] THEN
    BEGIN
        aux:=Choixtypeprod.Items[Choixtypeprod.itemindex];
        Element:=Aux+separateur+Choixprod.Items[i];
        IF Choixdefinitif.Items.IndexOf (element)=-1 THEN
           If trim(choixprod.items[i])<>'' then //attention, il y a des blancs ds les dictionnaires
             Choixdefinitif.Items.ADD(element);
    END;
   if ChoixDefinitif.Items.count=0 then btn_OK.Enabled:=False
   else Btn_OK.enabled:=TRUE;
end;

end.
