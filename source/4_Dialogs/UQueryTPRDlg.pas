unit UQueryTPRDlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, StdCtrls, IniManager, ImgList, ComCtrls, ToolWin, Wizard,
  ExtCtrls;

type
  TQueryTPRDlg = class(TADlgForm)
    QueryActive: TCheckBox;
    edtRechercheLibre: TMemo;
    rgTypeQuery: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  TPRSectiondlg = 'QUERYTPR';

implementation

uses
  ControlTools,inifiles;

{$R *.dfm}

procedure TQueryTPRDlg.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Inisettings:TIniFile;

begin
  inherited;
  Inisettings:=TIniFile.create(IniFileName);
  try
    with IniSettings do
    try  {Ecriture ds INI}
      {Taille et position fenêtre}
      WriteBool('QUERYTPR','QueryActive',QueryActive.Checked);
      WriteBool('QUERYTPR','Changed',FQueryChanged);
      WriteString('QUERYTPR','recherchelibre',edtRechercheLibre.lines.text);
      WriteInteger('QUERYTPR','typerecherchelibre',rgTypeQuery.ItemIndex);
    except
    end;
  finally
    IniSettings.Free;
  end;
end;

procedure TQueryTPRDlg.FormShow(Sender: TObject);
var
  Inisettings:TIniFile;

begin
  inherited;
  Inisettings:=TIniFile.Create(IniFileName);
  try
    with IniSettings do
    try  {Ecriture ds INI}
      {Taille et position fenêtre}
      edtRechercheLibre.Lines.Text := ReadString('QUERYTPR','rechercheLibre',edtRechercheLibre.Lines.Text);
      rgTypeQuery.ItemIndex := readInteger('QUERYTPR','typerecherchelibre',rgTypeQuery.ItemIndex);

      FQueryActive := QueryActive.Checked;
      fRechercheLibre := edtRechercheLibre.Lines.Text;
    except
    end;
  finally
    IniSettings.Free;
  end;
  inherited;
  FQueryChanged := false;

end;

end.
