{ 25/02/2014 18:30:54 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 23/05/2012 21:39:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/03/2012 21:55:32 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
//gestion administrative des filtres #89 - 01.03.2012

unit UbrFiltre;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UABRFORM, Vcl.Menus, IniManager,
  Vcl.Grids, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx, AdvCombo,
  Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrFiltre = class(TAbrForm)
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure PlusClick(Sender: TObject);
  private
    { Déclarations privées }
//     FSQLText : TStringList;
//     FQueryActive : Boolean;
//     FQueryChanged : boolean;
     //Criteres requête
     FIDUtilisateur:Integer;
     FidFiltre:Integer;
     FidObj:Integer;
     FIdRecord:Integer;//peut être pas utile...
     FNomFiltre:String;
     FSQL:String;
    procedure PrepareQuery; override;
  public
    { Déclarations publiques }
  end;

const
  filterSectiondlg ='QUERYFILTRE';


implementation
uses
  ControlTools,umadfiltre,umad, uexpertFiltre,
  CtnsysTools,IniFiles,UMADLookup,UMADLoginHector;

{$R *.dfm}

procedure TbrFiltre.FormCreate(Sender: TObject);
begin
  IniSection := filterSectiondlg;
  inherited;
  if not assigned(MadFiltre) then
     begin
       Application.CreateForm(TMADFILTRE, MADFiltre);
       MADFiltre.Prepare;
       MadFiltre.FbUSER.Open;
     end;
//     FSQLText := TStringList.Create;

  if MADFILTRE.QueryChanged then
     if FQueryActive then
        begin
            PrepareQuery;
            MADFiltre.PrepareQuery (MADFiltre.FbUSER,FQueryActive,nil);
        end;

  MADFiltre.QueryChanged := false;
  BRGrid.DataSource := MadFiltre.dSFILTRE2;
end;



procedure TbrFiltre.FormShow(Sender: TObject);
begin
  inherited;
  indic.Caption:=' BASE FILTRES';
end;

procedure TbrFiltre.MoinsClick(Sender: TObject);
begin
   inherited;
   //TODO : Quelles sont les Conditions de dépendance empêchant la suppression
     with MadFILTRE do
     begin
       if not Question (FbUSER.fieldByName('NOMFILTRE').AsString) then exit;
       Madfiltre.filtre.Suppress;
       FILTRE.ClearContent;
//       MadLookup.Refresh ('adr');
     end;
end;

//NB : va lire ds le fichier .ini la dernière requête
procedure TbrFiltre.PlusClick(Sender: TObject);
var
  expFiltre:TExpertFiltre;
  utilisateur,idUtilisateur:string;
begin
  inherited;
  utilisateur:=MadFiltre.fbUser.FieldByName('utilisateur').asString;
  idUtilisateur:=MadFiltre.fbUser.FieldByName('IdUtilisateur').asString;
  expFiltre:=TExpertFiltre.Create(nil);
  expFiltre.setUser(utilisateur,idUtilisateur); //ajt 27.04.2012
  expFiltre.showModal;

end;

procedure TBrFiltre.PrepareQuery;
var
  LTemp : TStringList;
  i : integer;
  IniSettings:TIniFile;
  P : integer;

begin
  inherited;
//  FSQLText.Clear;
  IniSettings := TIniFile.Create(IniFileName);
  with IniSettings do
  try  {Ecriture ds INI}
    FIdUtilisateur := ReadInteger(filterSectiondlg,'Utilisateur',FIdUtilisateur);
    FIdFiltre := ReadInteger(filterSectiondlg,'Filtre',FIdFiltre);
    FIdObj := ReadInteger(filterSectiondlg,'idObj',FIdOBJ);
//    FQueryActive := ReadBool('QueryFiltre','QueryActive',FQueryActive);
//    FQueryChanged := ReadBool('QueryFiltre','Changed',FQueryChanged);
    FNomFiltre:=ReadString(filterSectiondlg,'SQL',FNomFiltre);
  finally
    IniSettings.Free;
  end;
(*
  if FQueryActive then
     begin

       if FIdUtilisateur > 0 then
          begin
            if FSqlText.Count <> 0 then
               FSQLText.Add (' and ');
               FSQLText.Add ('Idutilisateur='+IntToStr(FIdUtilisateur));
          end;
       if FIdFiltre > 0 then
          begin
            if FSqlText.Count <> 0 then
               FSQLText.Add (' and ');
               FSQLText.Add ('Idfiltre='+IntToStr(FIdFiltre));
          end;
       if (trim(FNomFiltre)<>'') then
          begin
            if FSqlText.Count <> 0 then
               FSQLText.Add (' and ');
               FSQLText.Add ('NOMFILTRE CONTAINING '''+FNomFiltre+'''');
          end;
       if (trim(FSQL)<>'') then
          begin
            if FSqlText.Count <> 0 then
               FSQLText.Add (' and ');
               FSQLText.Add ('SQL CONTAINING '''+FSQL+'''');
          end;

     end;
*)
end;



end.
