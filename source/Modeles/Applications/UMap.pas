{ 18/12/2001 15:42:11 (GMT+1:00) > [sysdba on DELLXPS450_HE] checked in   }
{$include directives.pas}
unit UMap;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ImgList, ExtDlgs;

type
  TMAP = class(TDataModule)
    MainIMG: TImageList;
    DetIMG: TImageList;
    BrIMG: TImageList;
    ChargerImage: TOpenPictureDialog;
    ExporterImage: TSavePictureDialog;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

const
  Cst_IMGCadenasFerme = 8;
  Cst_IMGCadenasOuvert = 23;
  CST_IMGModifier = 14;

var
  MAP: TMAP;

implementation

{$R *.DFM}

uses
  IniFiles,CtnSysTools,CtnDbTools,Registry,HeCtn;

procedure TMAP.DataModuleCreate(Sender: TObject);
var
  FIniSettings : TIniFile;

begin
  FIniSettings := TIniFile.Create (IniFileName);
  try
    ChargerImage.InitialDir := (FIniSettings.ReadString('IMAGES','Load',ChargerImage.InitialDir));
    ExporterImage.InitialDir := ExcludeTrailingBackslash (FIniSettings.ReadString('IMAGES','Store',ExporterImage.InitialDir));
  finally
    FIniSettings.Free;
  end;
end;

procedure TMAP.DataModuleDestroy(Sender: TObject);
var
  FIniSettings : TIniFile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    if ChargerImage.Filename <> '' then
       FIniSettings.WriteString('IMAGES','Load',ExtractFilePath(ChargerImage.Filename));
    if ExporterImage.Filename <> '' then
       FIniSettings.WriteString('IMAGES','Store',ExtractFilePath(ExporterImage.Filename));
  finally
    FIniSettings.Free;
  end;
end;

end.
