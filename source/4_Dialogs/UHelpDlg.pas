unit UHelpDlg;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
	Vcl.Controls, Vcl.Forms, Vcl.Dialogs,UADLGFORM, Vcl.StdCtrls, Vcl.ComCtrls;

type
	THelpDlg = class(TADlgForm)
    RichEditHelpProtocole: TRichEdit;
    procedure FormShow(Sender: TObject);
  private
		{ Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  HelpDlg: THelpDlg;

implementation

{$R *.dfm}

procedure THelpDlg.FormShow(Sender: TObject);
begin
  inherited;
	Indic.Caption := Caption;
end;

end.
