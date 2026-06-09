unit UAncestor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls;

type
  TABrForm = class(TForm)
    Bord: TPanel;
    Wizard1: TWizard;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées}
    
  public
    { Déclarations publiques}
  end;

var
  ABrForm: TABrForm;

implementation

{$R *.DFM}
 USES UMap;



procedure TABrForm.FormCreate(Sender: TObject);
begin
  Titre.Caption:=Caption;
end;

end.
