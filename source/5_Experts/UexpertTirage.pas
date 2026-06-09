unit UexpertTirage;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, StdCtrls,ObjetsBlocDefEssai;

type
  TExpertTirage = class(TAexpert)
    CheckBox1: TCheckBox;
    procedure CheckBox1Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    EssaiEnCours : TCtnDefEssai;
    
  end;

var
  ExpertTirage: TExpertTirage;

implementation

{$R *.DFM}

procedure TExpertTirage.CheckBox1Click(Sender: TObject);
begin
  inherited;
  if CheckBox1.Checked then
     btn_Ok.Enabled := true
   else
     btn_Ok.Enabled := false;
end;

end.
