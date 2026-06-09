unit UExpertTEO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, StdCtrls, DictiosCtrls, ComCtrls, Spin, ExtCtrls, Buttons,
  ToolWin, Wizard,ObjetsCalculMeteo, DragDropListBox, IniManager;

type
  TExpertTEO = class(TAexpert)
    ChoixRapport: TRadioGroup;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Seuil: TSpinEdit;
    Label9: TLabel;
    Debut: TDateTimePicker;
    Label7: TLabel;
    Fin: TDateTimePicker;
    Label8: TLabel;
    DegresJour: TSpinEdit;
    Label10: TLabel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ListeStations: TDicListBox;
    ListeAnnees: TDicListBox;
    ListeMois: TDicListBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure ListeStationsMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ListeStationsKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
    Function CanValidate:Boolean;
  public
    { Déclarations publiques }
    Texte:string;
    ParamMeteo : TParamAnalyse;
  end;



implementation

{$R *.DFM}
USES
 CtnSysTools,UMAD,dictios,IdDictios,ObjetsStatutLib;

procedure TExpertTEO.btn_nesteClick(Sender: TObject);
begin
   Inherited;
   If PC.ActivePage=tabSheet3 then Btn_Neste.enabled:=False
    else
   btn_Neste.Enabled:=CanValidate;
    If PC.activePage=tabSheet3 Then Btn_OK.Enabled:=True
   else btn_OK.Enabled:=False;

end;

procedure TExpertTEO.btn_forrigeClick(Sender: TObject);
begin
  inherited;
  Btn_OK.Enabled:=false;
end;

function TExpertTEO.CanValidate: Boolean;
begin
   result:=False;
   IF ListeStations.selCount=0 THEN Exit;
   IF ListeAnnees.selCount=0 THEN Exit;
   IF ListeMois.selCount=0 THEN Exit;
   result:=true;
end;

procedure TExpertTEO.btn_okClick(Sender: TObject);
begin
  Texte := ChoixRapport.Items[ChoixRapport.ItemIndex];
  with ParamMeteo do
  begin
    SelectionsStation := GetMultiSelRec (ListeStations);        
    SelectionsAnnee := GetMultiSelRec (ListeAnnees);
    SelectionsMois := GetMultiselRec (ListeMois);
    SelectionAnnee := 1998;
    SelectionMois := 1;
    Calendrier.Debut := Debut.Date;
    Calendrier.Fin := Fin.Date;
    Calendrier.NbJours := IntToStr (trunc (Fin.Date-Debut.Date)+1);
    NewBase.Valeur := Seuil.Value;
    NewBase.Seuil := DegresJour.Value;
    NewBaseConv (NewBase);
    AnaALancer := ChoixRapport.ItemIndex;
//    SynALancer :=;
    if AnaALancer in [0,1] then
       begin
         if StrToInt (Calendrier.NbJours) = 0 then
            begin
              MessageErreur ('Les dates du début et fin du calendrier ne sont pas correctes');
              exit;
            end;
       end;
  end;
  inherited;
end;

procedure TExpertTEO.ListeStationsMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  btn_Neste.Enabled:=CanValidate;
end;

procedure TExpertTEO.ListeStationsKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  btn_Neste.Enabled:=CanValidate;
end;

procedure TExpertTEO.FormCreate(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
  ParamMeteo := TParamAnalyse.Create;
end;

procedure TExpertTEO.FormDestroy(Sender: TObject);
begin
  inherited;
  ParamMeteo.Free;
end;

procedure TExpertTEO.FormShow(Sender: TObject);
begin
  inherited;
  with ParamMeteo do
  begin
    Calendrier.Debut := Now;
    Calendrier.Fin := Now;
  end;
end;

end.
