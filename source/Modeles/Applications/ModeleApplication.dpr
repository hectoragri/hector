program ModeleApplication;

uses
  Forms,
  CtnConsts,
  Dictios,
  Usplash in 'G:\1_Persistents\Usplash.pas' {SplashForm},
  autoris_registres in 'G:\1_Persistents\autoris_registres.pas' {frmAutorisation},
  UAMAIN in 'i:\referentiel\modeles\UAMAIN.pas' {AMain},
  frmMain in 'frmMain.pas' {frmPrincipale},
  UAFORM in 'i:\referentiel\modeles\UAFORM.pas' {AForm},
  UAbrForm in 'i:\referentiel\modeles\UABRFORM.pas' {AbrForm},
  DataModule in 'i:\referentiel\DM\DATAMODULE.pas' {DM: TDataModule},
  UADetForm in 'i:\referentiel\modeles\UADETFORM.pas' {ADetSimple},
  det in 'det.pas' {frmDet},
  UMap in 'UMap.pas' {MAP: TDataModule},
  br in 'br.pas' {frmBr};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'APPLICATION';
  Application.CreateForm(TfrmPrincipale, frmPrincipale);
  Application.CreateForm(TDM, DM);
  DM.CreateDatamodule (stAliasPhoto_base,stAliasPhoto_base);
  Dictionnaires.DistantDatabasename := Dictionnaires.Databasename;
  Application.CreateForm(TMAP, MAP);
  Application.Run;
end.
