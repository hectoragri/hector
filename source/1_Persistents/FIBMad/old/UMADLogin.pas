{$include Directives.pas}
unit UMADLogin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn, CtnHecRam50Lib;

type
  TMADLogin = class(TDataModule)
    Param: TCtnHecRam50;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    Procedure SetMadinitActive;
    procedure Quitte;
  end;

var
  MADLogin: TMADLogin;

implementation

{$R *.DFM}

uses
  USplash,CtnSysTools,CtnDBTools,Dictios,UMessagesDialogs,UMAdInit;

procedure TMADLogin.DataModuleCreate(Sender: TObject);
begin
  if Assigned (CBSplash) then
     CBSplash ('Identification de la station...');

  Param.Utilisateur := UpperCase (NomUtilisateurReseau);
  Param.Application := 'HECTOR';
  Param.Load;
  if not Param.LoadResult then
     begin
       ShowMessage (LoadResString (@NonUtilisateur));
//       Halt;
       exit;
     end;
  if Assigned (CBSplash) then
     CBSplash ('Station '+Param.Utilisateur +' Ok');

  if Param.IsDelegation then
     CtnDBTools.CodeRegion := Param.CodeRegion
   else
     CtnDBTools.CodeRegion := 'P';

  Param.Jour := SysUtils.Date;
  Param.HeureDebut := SysUtils.Time;
  Param.Connected := true;
  Param.Version := USplash.GetVersion;
  Param.Modified := true;
  Param.Store;
end;

procedure TMADLogin.Quitte;
begin
  if not Param.LoadResult then exit;
  Param.HeureFin := SysUtils.Time;
  Param.Connected := false;
  Param.Modified := true;
  Param.Store;
end;
//MAD auxilliaire

procedure TMADLogin.SetMadInitActive;
var
  FMadInit : TMadinit;

begin //active ou Désactive le MAD local
  if not MADLogin.Param.isDelegation then exit;
  try
    try
      FMadInit := TMadinit.Create(Application);
    except
      Showmessage('Erreur de mise à jour base locale...');
    end;
  finally
    FMadInit.Free;
  end;
end;

end.
