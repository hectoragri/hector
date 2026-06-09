unit UcreeLIS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, HeCtn, CtnHecLis50lib, StdCtrls, CheckLst, CtnCheckListBox,
  ComCtrls, ToolWin, DBCtrls, Wizard, ExtCtrls, IniManager;

type
  TCreeLIS = class(TADetSimple)
    Label1: TLabel;
    DBText2: TDBText;
    CtnCheckListBox1: TCtnCheckListBox;
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
Uses Umad;

end.
