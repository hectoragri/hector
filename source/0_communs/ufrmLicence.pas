unit ufrmLicence;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvComponentBase, JvSerialMaker, StdCtrls, ExtCtrls, Buttons;

type
  TfrmLicence = class(TForm)
    JvSerialMaker1: TJvSerialMaker;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtAutorisation: TEdit;
    Label15: TLabel;
    Label14: TLabel;
    CancelBtn: TBitBtn;
    Panel1: TPanel;
    OKBtn: TBitBtn;
    edtUsername: TEdit;
    Label4: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  frmLicence: TfrmLicence;

implementation

{$R *.dfm}

procedure TfrmLicence.FormCreate(Sender: TObject);
begin
{$ifdef UseGnuGetText}
  TranslateComponent(self);
{$endif}
end;

end.
