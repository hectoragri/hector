{ 16/04/2013 23:12:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UQueryENGDlg;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADLGFORM, IniManager, Vcl.ImgList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls;

type
  TQueryENGDlg = class(TADlgForm)
    edtRechercheLibre: TMemo;
    rgTypeQuery: TRadioGroup;
    QueryActive: TCheckBox;
    Label1: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtRechercheLibreKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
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
  ENRSectionDlg ='QUERYENR';

implementation

uses
  ControlTools;

{$R *.dfm}

procedure TQueryENGDlg.edtRechercheLibreKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  FQueryChanged:=true;
end;

procedure TQueryENGDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  with IniDlg do
  begin
    WriteValueAsBoolean(ENRSectionDlg,'QueryActive',QueryActive.Checked);
    WriteValueAsBoolean(ENRSectionDlg,'Changed',FQueryChanged);
    WriteValue(ENRSectionDlg,'recherchelibre',edtRechercheLibre.lines.text);
    WriteValueAsInteger(ENRSectionDlg,'typerecherchelibre',rgTypeQuery.ItemIndex);
  end;
(*
)  Inisettings:=TIniFile.create(IniFileName);
  try
    with IniSettings do
    try  {Ecriture ds INI}
      {Taille et position fenêtre}
      WriteBool('QUERYENR','QueryActive',QueryActive.Checked);
      WriteBool('QUERYENR','Changed',FQueryChanged);
      WriteString('QUERYENR','recherchelibre',edtRechercheLibre.lines.text);
      WriteInteger('QUERYENR','typerecherchelibre',rgTypeQuery.ItemIndex);
    except
    end;
  finally
    IniSettings.Free;
  end;
*)
end;

procedure TQueryENGDlg.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  ///edtRechercheLibre.ReadOnly:=not QueryActive.Checked; //pas utile

end;

procedure TQueryENGDlg.FormShow(Sender: TObject);
begin
  inherited;
    with IniDlg do
    try  {Ecriture ds INI}
      {Taille et position fenêtre}
      edtRechercheLibre.Lines.Text := ReadValue(ENRSectionDlg,'rechercheLibre',edtRechercheLibre.Lines.Text);
      rgTypeQuery.ItemIndex := readValueAsInteger(ENRSectionDlg,'typerecherchelibre',rgTypeQuery.ItemIndex);
      FQueryActive := QueryActive.Checked;
      fRechercheLibre := edtRechercheLibre.Lines.Text;
    except
    end;
  inherited;
  FQueryChanged := false;

end;

end.
