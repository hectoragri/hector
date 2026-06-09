unit UExpertMeteO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, StdCtrls, DictiosCtrls, ComCtrls, Spin, ExtCtrls, Buttons,
  ToolWin, Wizard;

type
  TExpertMeteO = class(TAexpert)
    RadioGroup2: TRadioGroup;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    SpinEdit2: TSpinEdit;
    Label9: TLabel;
    DateTimePicker1: TDateTimePicker;
    Label7: TLabel;
    DateTimePicker2: TDateTimePicker;
    Label8: TLabel;
    SpinEdit3: TSpinEdit;
    Label10: TLabel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ListeStations: TDicListBox;
    ListeAnnees: TDicListBox;
    ListeMois: TDicListBox;
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
  private
    { Déclarations privées }
    Function CanValidate:Boolean;
  public
    { Déclarations publiques }
  end;



implementation

{$R *.DFM}

procedure TExpertMeteO.btn_nesteClick(Sender: TObject);
begin
  inherited;
    btn_Neste.Enabled:=CanValidate;
    If PC.activePage=tabSheet3 Then Btn_OK.Enabled:=True
   else btn_OK.Enabled:=False;
end;

procedure TExpertMeteO.btn_forrigeClick(Sender: TObject);
begin
  inherited;
  Btn_OK.Enabled:=false;
end;

function TExpertMeteO.CanValidate: Boolean;
begin
   result:=False;
   IF ListeStations.selCount=0 THEN Exit;
   IF ListeAnnees.selCount=0 THEN Exit;
   IF ListeMois.selCount=0 THEN Exit;
   result:=true;
end;

end.
