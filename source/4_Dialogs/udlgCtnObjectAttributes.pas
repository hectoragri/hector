unit udlgCtnObjectAttributes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, uFrameChampSup;

type
  TdlgCtnObjectAttributes = class(TADlgForm)
    ChampSup: TframeChampSup;
    btnAjouter: TToolButton;
    btnSupprimer: TToolButton;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;



implementation

{$R *.dfm}

end.
