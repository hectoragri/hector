{ 14/11/2016 23:29:27 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 13/11/2016 23:50:07 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 14/09/2016 22:40:55 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/09/2016 20:37:31 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/03/2014 13:02:15 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 12/03/2014 10:18:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.198.190)  }
{ 17/04/2012 18:28:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/01/2012 00:02:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UdetUTI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Vcl.Grids, dbgridsVert, dbGridVertPlus,uPhotoTree;

type
  TDetUTI = class(TADetSimple)
    Panel1: TPanel;
    grUti: TDBControlGridVert;
    tbChangePassword: TToolButton;
    tbActiveUtilisateur: TToolButton;
    btnAfficheMdp: TToolButton;
    procedure OKClick(Sender: TObject);
    procedure tbChangePasswordClick(Sender: TObject);
    procedure btnAfficheMdpClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Déclarations privées }
    TreeNodesPhoto : TTreeNodePhoto;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
	UMADUtilisateur,
  uMadLogin,
  uMadPhotos,
  uMapPhoto,
  udlgChangePassword,
  CtnSysTools,
  IDDictios,
  Dictios;

procedure TDetUTI.FormCreate(Sender: TObject);
begin
  inherited;
  if MADPhotos = nil then
     begin
       MadPhotos := TMADPhotos.Create(Application.MainForm);
       MadPhotos.ParamUser := MadLogin.Param;
       MadPhotos.Prepare;
     end;

   MadPhotos.ParamUser := MadLogin.Param;

  TreeNodesPhoto := TTreeNodePhoto.Create (nil);
  MadPhotos.CreateTreeView(TreeNodesPhoto,nil,true);


  if MAPPhoto = nil then
     begin
       MapPhoto := TMAPPhoto.Create(Application.MainForm);
     end;
end;

procedure TDetUTI.FormDestroy(Sender: TObject);
begin
  inherited;
  TreeNodesPhoto.Free;
  TreeNodesPhoto := nil;
end;

procedure TDetUTI.OKClick(Sender: TObject);
begin
  inherited;
	with MadUtilisateur do
  if Modified Then
   	 begin
       Dictios.CreateNewItem (idDic[diDicListeUtilisateursHector],UTI.IdUtilisateur,UTI.Utilisateur,'',0,0,0,0,true);
		   UTI.Store;
  	 end
end;

procedure TDetUTI.tbChangePasswordClick(Sender: TObject);
Var
 Adialog : TdlgChangePassword;

begin
	inherited;
	Adialog := TdlgChangePassword.Create(Application.MainForm);
  try
  	Adialog.UTI := MadUtilisateur.UTI;
	  MadUtilisateur.UTI.Password := 'key='+ CEncryptString (keystring, 'itb'); //Quelques soit le mot de passe on l'initialise comme 'itb'
	  Adialog.ShowModal;
		if Adialog.ModalResult = mrOk then
			 begin
				MadUtilisateur.UTI.Password := 'key='+ CEncryptString (keystring, Adialog.edtNewPassword.text);
				MadUtilisateur.UTI.Store;
			 end;
	finally
	  Adialog.Free;
	  Adialog := nil;
	end;
end;

procedure TDetUTI.btnAfficheMdpClick(Sender: TObject);
var
  s : AnsiString;

begin
	inherited;
	s := MadUtilisateur.UTI.Password;
	s := copy(s, 5, 12)   ;
	ShowMessage(CDecryptString(keystring, s));
end;

end.
