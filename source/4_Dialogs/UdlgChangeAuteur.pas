unit UdlgChangeAuteur;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, DictiosCtrls;

type
  TdlgChangerAuteur = class(TADlgForm)
    chkPropageDossier: TCheckBox;
    chkPropagePhotos: TCheckBox;
    edtAuteur: TDicComboBox;
    Label1: TLabel;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

end.
