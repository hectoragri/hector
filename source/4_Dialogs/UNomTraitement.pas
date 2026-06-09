unit UNomTraitement;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, HistoryCombo, ComCtrls, ToolWin, Wizard, ExtCtrls,
  IniManager, ImgList, AdvCombo, Lucombo;

type
  TNomTraitementDlg = class(TADlgForm)
    NomTraitement: THistoryComboBox;
    procedure NomTraitementKeyPress(Sender: TObject; var Key: Char);
    procedure NomTraitementKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

procedure TNomTraitementDlg.NomTraitementKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if Key=Chr(13) then
     begin
       key:=Chr(0);
       OKClick(Sender);
       exit;
     end;
  Key := UpperTouch(Key);
  inherited;
end;

procedure TNomTraitementDlg.NomTraitementKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ((key=13) or (key=0)) then exit;
end;

end.
