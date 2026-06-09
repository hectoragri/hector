unit UcodarbitrDLG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, Mask, ComCtrls, ToolWin, Wizard, ExtCtrls,
  IniManager, ImgList;

type
  TCodeArbitrDLG = class(TADlgForm)
    MaskEdit1: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure OKClick(Sender: TObject);
    procedure MaskEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

procedure TCodeArbitrDLG.OKClick(Sender: TObject);
var
 st:String;
begin
  st:=Copy(FormatDateTime('yyyy',Now),3,2)+Maskedit1.text;
  if length(st)<5 then
  Begin
       IF (messageDlg('Code incomplet. Abandonner?',
       MtConfirmation,[MbYes,MbNo],0)<>MrYes) then
       EXIT else
             Begin
                Maskedit1.text:='';
                Noclick(sender);
             End;
  end//Code complet
  ELSE
  modalResult:=MrOK;
  Close;
end;

procedure TCodeArbitrDLG.MaskEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
   If (key=13) Then
   Begin
     Key:=0;
     OKClick(Sender);
   End;
end;

end.
