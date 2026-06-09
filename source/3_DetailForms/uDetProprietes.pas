{ 12/04/2016 22:52:47 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/05/2011 22:58:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 20/12/2004 11:50:31 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit uDetProprietes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, JvFullColorSpaces, JvFullColorCtrls, JvExStdCtrls,
  JvCombobox, JvColorCombo, JvFullColorDialogs, DrawComboBox, JvExControls,
  JvColorTrackbar, JvPanel, JvOfficeColorPanel, JvExExtCtrls, JvExtComponent,
  JvOfficeColorButton, JvColorBox, JvColorButton, Data.DB, HeCtn, Vcl.Grids,
  dbgridsVert, dbGridVertPlus, HeGenericCtnObject;

type
  TdetProprietes = class(TADetSimple)
    PanelProprietes: TPanel;
    edtcolorGrid: TJvOfficeColorButton;
    Label1: TLabel;
    Proprietes_: TGenericCtnObject;
    grProprietes: TDBControlGridVert;
    setProprietes: TCtnDataSet;
    sProprietes: TDataSource;
    procedure OKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
    procedure SauveProprietes;
    procedure ChargeProprietes;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
  IniFiles,constantes,Controltools,
  uMadLogin,uMadLoginHector;

procedure TdetProprietes.FormCreate(Sender: TObject);
begin
  inherited;
  ChargeProprietes;
end;

procedure TdetProprietes.OKClick(Sender: TObject);
begin
  inherited;
  SauveProprietes;
end;

procedure TdetProprietes.SauveProprietes;
var
  FIniSettings:TInifile;
  c : TColor;
  i : integer;

begin
(*
[Colors]
ColorGrid=12639424
ColorInfoList=11851495
*)
//  ColorGrid := Color5;
  c := edtColorGrid.SelectedColor;
  FIniSettings := TIniFile.Create(IniFileName);
  try //Name=Nom du composant
    fIniSettings.WriteInteger('colors','colorgrid',longint(c));
    ColorGrid := c;
  finally
    fIniSettings.Free;
  end;

  (MadLogin as TMadLoginHector).SaveProprietes(iniManager);
end;

procedure TdetProprietes.ChargeProprietes;
var
  FIniSettings:TInifile;
  c : TColor;
  i : integer;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try //Name=Nom du composant
    c := fIniSettings.ReadInteger('colors','colorgrid',longint(colorGrid));
    edtColorGrid.SelectedColor := c;
  finally
    fIniSettings.Free;
  end;

  (MadLogin as TMadLoginHector).LoadProprietes(iniManager);
end;


end.
