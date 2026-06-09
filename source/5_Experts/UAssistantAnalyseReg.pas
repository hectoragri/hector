unit UAssistantAnalyseReg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAAssistant, JvWizard, IniManager, JvWizardRouteMapNodes,
  JvExControls, JvComponent, StdCtrls, ExtCtrls;

type
  TAssistantAnalyseREG = class(TAssistant)
    PageChoixAnalyse: TJvWizardInteriorPage;
    ChoixTypeAnalyse: TRadioGroup;
    procedure ChoixTypeAnalyseClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

procedure TAssistantAnalyseREG.ChoixTypeAnalyseClick(Sender: TObject);
begin
  inherited;
  PageChoixAnalyse.EnableButton(bkFinish,((Sender as TRadioGroup).itemIndex<>-1));
//  Btn_OK.Enabled:=((Sender as TRadioGroup).itemIndex<>-1);
end;

end.
