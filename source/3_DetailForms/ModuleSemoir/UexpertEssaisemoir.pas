unit UexpertEssaisemoir;

interface

uses
  Windows, Messages, SysUtils,
  Classes, Graphics, Controls,
  UMAD,Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Mask;

type
  TExpertEssaiSemoir = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btn_OK: TBitBtn;
    Panel2: TPanel;
    MaskEdit1: TMaskEdit;
    Label1: TLabel;
    Panel3: TPanel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Label3: TLabel;
    procedure btn_OKClick(Sender: TObject);
    procedure MaskEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MaskEdit1Exit(Sender: TObject);
  private
    { Déclarations privées }
    function VerifieOK:Boolean;
  public
    { Déclarations publiques }


  end;


implementation

{$R *.DFM}

procedure TExpertEssaiSemoir.btn_OKClick(Sender: TObject);
begin
   MAD.Essais.Insert;
   Mad.essais.FieldByName('LIeu').asstring:=edit2.text;
   Mad.essais.FieldByName('NomEssai').asstring:=Edit1.Text;
   MAD.essais.POST;
   Close;
end;

function TExpertEssaiSemoir.VerifieOK: Boolean;
begin
  result:=false;
  if length(Maskedit1.text)<7 then exit;
  Result:=true;
end;

procedure TExpertEssaiSemoir.MaskEdit1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  btn_OK.Enabled:=VerifieOK;
end;

procedure TExpertEssaiSemoir.MaskEdit1Exit(Sender: TObject);
begin
   btn_OK.Enabled:=VerifieOK;
end;

end.
