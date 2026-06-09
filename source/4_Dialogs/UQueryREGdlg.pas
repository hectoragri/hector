{ 16/04/2013 23:13:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/04/2013 15:18:03 (GMT+2:00) > [escriou2] checked in   }
unit UQueryREGdlg;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADLGFORM, IniManager, Vcl.ImgList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls;

type
  TQueryREGDlg = class(TADlgForm)
    QueryActive: TCheckBox;
    Label1: TLabel;
    rgTypeQuery: TRadioGroup;
    edtRechercheLibre: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtRechercheLibreKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Déclarations privées }
     FQueryActive : boolean;
     FQueryChanged : boolean;
     FFiltreProtocole : string;
     fFiltreSQL : string;
     fRechercheLibre :string;
     fTypeRechercheLibre : integer;
  public
    { Déclarations publiques }
  end;

const
  REGSectiondlg = 'QUERYREG';

implementation

{$R *.dfm}

procedure TQueryREGDlg.edtRechercheLibreKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  FQueryChanged:=true;
end;

procedure TQueryREGDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  with IniDlg do
  begin
    WriteValueAsBoolean(REGSectionDlg,'QueryActive',QueryActive.Checked);
    WriteValueAsBoolean(REGSectionDlg,'Changed',FQueryChanged);
    WriteValue(REGSectionDlg,'recherchelibre',edtRechercheLibre.lines.text);
    WriteValueAsInteger(REGSectionDlg,'typerecherchelibre',rgTypeQuery.ItemIndex);
  end;
end;

procedure TQueryREGDlg.FormShow(Sender: TObject);
begin
  edtRechercheLibre.Lines.Text := IniDlg.ReadValue(REGSectionDlg,'rechercheLibre',edtRechercheLibre.Lines.Text);
  rgTypeQuery.ItemIndex := IniDlg.readValueAsInteger(REGSectionDlg,'typerecherchelibre',rgTypeQuery.ItemIndex);
  FQueryActive := QueryActive.Checked;
  fRechercheLibre := edtRechercheLibre.Lines.Text;
  inherited;
  FQueryChanged := false;
end;

end.
