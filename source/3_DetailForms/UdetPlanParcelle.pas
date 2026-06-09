{ 30/08/2005 11:23:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2005 17:14:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2005 11:11:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit UdetPlanParcelle;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  uaForm,Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, PageControlEx, Grids, CtnGrids, DBGrids, JvExDBGrids,
  Constantes,JvDBGrid, dbGridPlus,Informations,Umessages;

type
  TdetPlanParcelle = class(TADetSimple)
    btnAgrandir: TToolButton;
    PC: TPageControlEx;
    TSPlan: TTabSheet;
    TSEssais: TTabSheet;
    Grid: TCtnDrawGrid;
    grEssais: TDBControlGrid;
    procedure btnAgrandirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure PCChange(Sender: TObject);
  private
    { Déclarations privées }
  protected
    function GetModified : boolean; override;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

procedure TdetPlanParcelle.btnAgrandirClick(Sender: TObject);
begin
  inherited;
  If FormatFiche = TfPetit then
     FormatFiche := TfGrand
   Else
    FormatFiche := TfPetit;

end;

procedure TdetPlanParcelle.FormShow(Sender: TObject);
begin
  inherited;
  formatFiche:=Tfpetit;
  PC.ActivePage := TSPlan;
end;

procedure TdetPlanParcelle.PCChange(Sender: TObject);
begin
  inherited;
  IF (Sender as TPageControl).ActivePage = TsEssais Then
     begin
       IF (FormatFiche <> TfPetit) Then FormatFiche := TfPetit;
     end

end;

function TdetPlanParcelle.GetModified : boolean;
begin
//  Result := madREG.REG.OneModified;
end;

end.
