{ 01/12/2011 19:50:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/01/2004 17:29:13 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/12/2003 14:04:40 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/09/2003 15:34:16 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 29/04/2003 14:55:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UdlgAuteur;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls,
  HistoryCombo, IniManager, HeCtn, CtnHecRam50Lib, CtnHecNetUserLib,
  AdvCombo, Lucombo;

type
  TdlgAuteur = class(TADlgForm)
    edtNomAuteur: THistoryComboBox;
    Label1: TLabel;
    edtPassword: TEdit;
    Label2: TLabel;
    edtEMAil: THistoryComboBox;
    Label3: TLabel;
    chkAdministrateur: TCheckBox;
    chkGroupe: TCheckBox;
    UTI: TCtnHecRam50;
    PhoUser: TCtnHECPHOUSER;
    procedure chkGroupeClick(Sender: TObject);
    procedure edtNomAuteurKeyPress(Sender: TObject; var Key: Char);
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    Application : string;
    IdDictionnaire : integer;
    Nouveau : boolean;
  end;


implementation

{$R *.DFM}

uses
  ControlTools,Variants,CtnConsts,CtnSysTools,Dictios,IdDictios;

procedure TdlgAuteur.chkGroupeClick(Sender: TObject);
begin
  inherited;
  if chkGroupe.Checked then
     begin
       EnableControls([Label2,label3,edtPassword,EdtEmail,ChkAdministrateur],false);
     end
   else
     begin
       EnableControls([Label2,label3,edtPassword,EdtEmail,ChkAdministrateur],true);
     end;
end;

procedure TdlgAuteur.edtNomAuteurKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key in ['a'..'z'] then
     Key :=UpperTouch (Key);
end;

procedure TdlgAuteur.OKClick(Sender: TObject);
begin
  if Nouveau then
     begin
       if not chkGroupe.Checked then
          begin
            UTI.CreateDataset := true;
            if UTI.Locate('utilisateur;appli;',VarArrayOf([edtNomAuteur.text,Application])) then
               begin
                 ShowMessage (_(sUtilisateurExistant));
                 CreateNewItem (IDDictionnaire,UTI.IdUtilisateur,edtNomAuteur.Text,'');
                 exit;
               end;
          end
        else
          begin
            PhoUser.CreateDataset := true;
            if PhoUser.Locate('iduser',VarArrayOf([Dictionnaires.LibelleToID(idDictionnaire,edtNomAuteur.Text,PhoUser.AliasDatabase)])) then
               begin
                 ShowMessage (_(sUtilisateurExistant));
                 CreateNewItem (IDDictionnaire,PhoUser.IdUser,edtNomAuteur.Text,'');
                 exit;
               end;
          end;
     end;

  if not chkGroupe.Checked then
     begin
       UTI.Utilisateur := edtNomAuteur.Text;
       UTI.Application := Application;
       UTI.CodeRegion := 'P';
       UTI.EMail := edtEmail.Text;
       UTI.Password := edtPassword.Text;
       if  chkAdministrateur.Checked then
           UTI.DroitRegion := 'Y';
     end;
  inherited;
end;

procedure TdlgAuteur.FormShow(Sender: TObject);
begin
  inherited;
  if Nouveau then
     edtNomAuteur.Enabled := true
   else
     edtNomAuteur.Enabled := false;
end;

end.
