unit UseekDLG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, HistoryCombo;

type
  TSeekDLG = class(TADlgForm)
    Label1: TLabel;
    CodeRecherche: THistoryComboBox;
    procedure OKClick(Sender: TObject);
    procedure CodeRechercheKeyPress(Sender: TObject; var Key: Char);
    procedure CodeRechercheKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;

implementation

{$R *.DFM}

procedure TSeekDLG.OKClick(Sender: TObject);
begin
  inherited;
  modalResult:=MrOK;
end;

procedure TSeekDLG.CodeRechercheKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=Chr(13) then
     begin
       key:=Chr(0);
       OKClick(Sender);
       exit;
     end;
  Key:=UpperTouch(Key);
  Inherited;
end;

procedure TSeekDLG.CodeRechercheKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
VAR
  i:integer;
  st:string;

begin
  If ((key=13) or (key=0)) then EXIT;
  St:=CodeRecherche.text;
  FOr i:=1 TO Length(st) DO
    IF st[i] <> ' ' THEN
       st[i]:=upcase(st[i]);
  CodeRecherche.Text := st;
end;

procedure TSeekDLG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  CodeRecherche.UpdateStringList;
end;

end.
