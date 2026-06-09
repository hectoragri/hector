{ 28/01/2005 12:45:24 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
{ 27/01/2005 18:25:24 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit UExpertEtiquette;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard,
  ExtCtrls, HeCtn, CtnHecTPR50Lib, StdCtrls, DictiosCtrls, Spin, JvEdit,
  JvSpin, ImgList, Vcl.Mask, JvExMask;

type
  TExpertEtiquette = class(TAexpert)
    Label1: TLabel;
    Label2: TLabel;
    edtUnite: TDicComboBox;
    edtCommentaire: TMemo;
    Label3: TLabel;
    edtVolume: TJvSpinEdit;
    edtNbEtiquettes: TJvSpinEdit;
    ImageList: TImageList;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

end.
