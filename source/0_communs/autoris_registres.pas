{ 08/02/2016 00:13:32 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/12/2014 17:35:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 25/10/2014 00:39:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.38)  }
{ 22/10/2014 22:10:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 127.0.0.1)  }
{ 25/08/2014 18:49:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 22/08/2014 12:04:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 22/08/2014 11:35:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 21/08/2014 14:28:19 (GMT+2:00) > [escriou2] checked in   }
{ 21/08/2014 00:02:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 14/08/2013 22:22:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 18/05/2004 17:57:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 13/02/2004 15:15:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 13/02/2004 13:22:35 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 17:00:15 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/11/2003 15:27:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/04/2003 16:13:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit autoris_registres;

{cette unité permet l'autorisation d'emploi d'un programme

Le programme principal envoit cette unité:
   Soit les codes correspondent, et le programme principal continue;
   soit les codes ne correpondent pas, et l'écran de saisie s'affiche.
        Si le code d'autorisation est validé, il est stocké t le programme continue
        sinon il faut annuler (ce qui termine l'application sauf en période de Test)

Le code de base est issu de la date d'instal de windows (du jour en NT et 2000 pro)
-------> code d'install
Avec ce code, on fait un code d'aut0orisation

Le passage en hexa rend moins compréhensible le passage de l'un à l'autre.

Les constantes globales peuvent être modifiés.

TOTO.SAV est le fichier qui stocke la date (obligatoire pour NT)
}


interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Classes, Graphics, Forms, Controls, Buttons,
   JvJclUtils,
  StdCtrls, ExtCtrls,inifiles,sysutils,dialogs,shellapi,
  registry, OnGuard,ogutil, OgProExe;

type
  TfrmAutorisation = class(TForm)
    CancelBtn: TBitBtn;
    Bevel1: TBevel;
    Label3: TLabel;
    Memo2: TMemo;
    Label5: TLabel;
    lblVersion: TLabel;
    CE: TEdit;
    Label13: TLabel;
    lblNbJourFin: TLabel;
    Label15: TLabel;
    DaysCode: TOgDaysCode;
    Panel1: TPanel;
    OKBtn: TBitBtn;
    OgProtectExe: TOgProtectExe;
    lblExeStatus: TLabel;
    Label2: TLabel;
    OgDateCode: TOgDateCode;
    ogRegistrationCode: TOgRegistrationCode;
    Label1: TLabel;
    lblStatus: TLabel;
    lblCodeInstallation: TEdit;
    KeyPasteSb: TSpeedButton;
    edtSociete: TEdit;
    edtUtilisateur: TEdit;
    Label4: TLabel;
    Label6: TLabel;
    CopyBlockKeySb: TSpeedButton;
    btnDemandeLicence: TButton;
    procedure OKBtnClick(Sender: TObject);
    function VerifieCode : boolean;
    procedure lblCodeParMailClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DateCodeGetKey(Sender: TObject; var Key: TKey);
    procedure DateCodeGetCode(Sender: TObject; var Code: TCode);
    procedure OgProtectExeChecked(Sender: TObject; Status: TExeStatus);
    procedure DateCodeGetModifier(Sender: TObject; var Value: Integer);
    procedure DaysCodeChangeCode(Sender: TObject; Code: TCode);
    procedure DateCodeChecked(Sender: TObject; Status: TCodeStatus);
    procedure CEChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ogRegistrationCodeGetCode(Sender: TObject; var Code: TCode);
    procedure ogRegistrationCodeGetRegString(Sender: TObject; var Value: string);
    procedure ogRegistrationCodeChecked(Sender: TObject; Status: TCodeStatus);
    procedure KeyPasteSbClick(Sender: TObject);
    procedure edtSocieteChange(Sender: TObject);
    procedure CopyBlockKeySbClick(Sender: TObject);
  private
    { Private declarations }
    fCodeUsageApplication : string;
    fCodeRegisterApplication : string;
    fMachineID : LongInt;
    flastUsed : Double;
    function CodeMachineID : integer;
  public
    { Public declarations }
    regAppli : string;
    regNomAuto : string;
    regCleInstal :string;
    regCodeAppli : integer;
    regSerie : string;
    procedure LoadParam (ApplicationName : string='');
  end;



implementation


{$R *.DFM}

uses
  JclMapi,IdSmtp,CtnSysTools,CtnConsts,Constantes,Usplash;


function ExecuteFile(const FileName, Params, DefaultDir: string; ShowCmd: Integer): THandle;
var
  zFileName, zParams, zDir: array[0..79] of Char;
  EXT:string;
begin
  Result := ShellExecute(Application.MainForm.Handle, nil,
    StrPCopy(zFileName, FileName), StrPCopy(zParams, Params),
    StrPCopy(zDir, DefaultDir), ShowCmd);
    ext:=ansiuppercase(extractfileext(filename));
    if result<32 then
    showmessage(_(' Le navigateur par défaut n''a pu être démarré')+' :'+#13+
                                  filename+' '+defaultdir+')'+#13+
                                  _('erreur')+' :'+ inttostr(result));
end;

procedure TfrmAutorisation.DaysCodeChangeCode(Sender: TObject; Code: TCode);
begin
  {tell the code component to test the new code, reporting the results}
  DaysCode.CheckCode(True);
end;

procedure TfrmAutorisation.edtSocieteChange(Sender: TObject);
begin
  BtnDemandeLicence.Enabled := (Trim(edtSociete.Text)<>'') and (Trim(edtUtilisateur.Text)<>'');
end;

procedure TfrmAutorisation.DateCodeChecked(Sender: TObject; Status: TCodeStatus);
var
  s : string;

begin
  case Status of
    ogValidCode    : S := 'Code valide - Date de fin d''utilisation: ' + DateToStr(OgDateCode.GetValue);
    ogInvalidCode  : S := 'Code invalide';
    ogPastEndDate  : S := 'La durée limite a expiré';
    ogDayCountUsed : S := '0 jour d''utilisation restant';
    ogRunCountUsed : S := 'Usage expiré';
    ogNetCountUsed : S := 'Usage réseau dépassé';
    ogCodeExpired  : S := 'Code expiré';
  else
    S := 'Erreur inconnue';
  end;
  lblNbJourFin.Caption := DateToStr(OgDateCode.GetValue);
end;

procedure TfrmAutorisation.ogRegistrationCodeChecked(Sender: TObject; Status: TCodeStatus);
var
  s : string;

begin
  case Status of
    ogValidCode    : S := 'Enregistrement de licence valide';
    ogInvalidCode  : S := 'Code invalide';
    ogPastEndDate  : S := 'La durée limite a expiré';
    ogDayCountUsed : S := '0 jour d''utilisation restant';
    ogRunCountUsed : S := 'Usage expiré';
    ogNetCountUsed : S := 'Usage réseau dépassé';
    ogCodeExpired  : S := 'Code expiré';
  else
    S := 'Erreur inconnue';
  end;
  lblStatus.Caption := S;
end;

procedure TfrmAutorisation.DateCodeGetCode(Sender: TObject; var Code: TCode);
begin
  HexToBuffer(fCodeUsageApplication, Code, SizeOf(Code));
    {set code label caption}
end;

procedure TfrmAutorisation.DateCodeGetKey(Sender: TObject; var Key: TKey);
begin
  if SplashForm<> nil then
     SplashForm.onGetKey(Sender,key);
  end;


procedure TfrmAutorisation.DateCodeGetModifier(Sender: TObject; var Value: Integer);
begin
  Value := CodeMachineID;
end;

procedure TfrmAutorisation.OgProtectExeChecked(Sender: TObject; Status: TExeStatus);
var
  S : string;

begin
  case Status of
    exeSuccess         : S := 'EXE file is OK';
    exeSizeError       : S := 'EXE file size has changed';
    exeIntegrityError  : S := 'EXE Integrity Error';
    exeNotStamped      : S := 'EXE file is not stamped';
  else
    S := 'Unknown error';
  end;
  lblExeStatus.Caption := S;
end;

procedure TfrmAutorisation.OKBtnClick(Sender: TObject);
var
  Ini : TRegIniFile;
  work : TCode;
  
begin
  Ini := TRegInifile.Create(stKeySoftware+Application.Title);
  try
    Ini.RootKey := RegistryKey;
    if HexToBuffer(fCodeUsageApplication, Work, SizeOf(Work)) then
       Ini.writestring(regappli, 'dc2',fCodeUsageApplication);

    if HexToBuffer(fCodeRegisterApplication, Work, SizeOf(Work)) then
       Ini.writestring(regappli, 'dc3',fCodeRegisterApplication);
       Ini.writestring(regappli, 'Organisme',edtSociete.text);
       Ini.writestring(regappli, 'nom',edtUtilisateur.text);
  finally
    Ini.Free;
  end;

//  if (code <> CS.text) then
  if not VerifieCode then
     begin
       showmessage(Format(_('le code %s n''est pas le bon code'),[ce.text]));
       Abort;
     end
   else
     modalResult := mrOk;
end;

procedure TfrmAutorisation.ogRegistrationCodeGetCode(Sender: TObject; var Code: TCode);
begin
  HexToBuffer(fCodeRegisterApplication, Code, SizeOf(Code));
end;

procedure TfrmAutorisation.ogRegistrationCodeGetRegString(Sender: TObject; var Value: string);
begin
  Value := IntToStr(CodeMachineID);
end;

function tFrmAutorisation.CodeMachineID : integer;
begin
//  Result := GenerateMachineModifierPrim;
//  Result := CreateMachineID([midUser, midSystem, {midNetwork,} midDrives]);
  Result := CreateMachineID([midUser, midSystem]);
end;
function TfrmAutorisation.VerifieCode : boolean;
var
  Status1,Status2: TCodeStatus;
  s : string;

begin
  Result := false;
  Status1 := OgDateCode.CheckCode(True);
  Status2 := OgRegistrationCode.CheckCode(True);

  if (flastUsed > Now) or
      (fMachineID <> CodeMachineID) then Exit;
  Result := (status1=ogValidCode) and (status2=ogValidCode);
end;

procedure TfrmAutorisation.lblCodeParMailClick(Sender: TObject);
var
  Mail : TJclEMail;

begin
  mail:= TJclEmail.Create;
  try
    Mail.ParentWnd := self.Handle;
    mail.Subject := 'Demande de code '+GetTexteAppli;
    mail.Recipients.Add('itbinformatique@itbfr.org');
    mail.Body :='Application : '+ Application.MainForm.Caption
            + crlf+'Série : '+ApplicationID
            + crlf+'Clé installation : '+lblcodeinstallation.text
            + CrLf+'Utilisateur : '+edtUtilisateur.Text
            +crlf+'Société : '+edtSociete.text;
    Mail.Send(true);
  finally
    Mail.Free;
  end;

(*
  TIdSmtp.QuickSend(stsmtpHost,'Demande de code Phot@thèque','bois@acta-informatique.fr',
        '','Application : '+ Application.MainForm.Caption
            + crlf+'Identifiant : '+ApplicationID
            + crlf+'Série : '+eserie.text
            + crlf+'Nom : '+enom.text
            + crlf+'Organisme : '+eorganisme.text
            +'Code installation :'+ce.text);
*)

//  executefile(label11.Hint,'','',sw_show);

end;

procedure TfrmAutorisation.CancelBtnClick(Sender: TObject);
var
  ss:string;
  Ini : TRegIniFile;

begin
  Ini := TRegInifile.Create(stKeySoftware+Application.Title);
  try
    Ini.writestring(regappli, 'Organisme',edtSociete.text);
    Ini.writestring(regappli, 'nom',edtUtilisateur.text);
  finally
    Ini.Free;
  end;

  ss := '0';
  if (strtoint (ss) = 0)then
     modalResult := mrCancel
   else
     modalResult := mrIgnore;
end;

procedure TfrmAutorisation.CEChange(Sender: TObject);
begin
  fCodeUsageApplication := Copy (CE.Text,1,pos('-',CE.Text)-1);
  fCodeRegisterApplication := Copy (CE.Text,pos('-',CE.Text)+1,Length(CE.Text));
  if VerifieCode then
     begin
       Panel1.Visible := True;
     end
   else
      Panel1.Visible := false;
end;

procedure TfrmAutorisation.CopyBlockKeySbClick(Sender: TObject);
var
  OldSelStart: Integer;
begin
  OldSelStart := lblCodeInstallation.SelStart;
  lblCodeInstallation.SelStart := 0;
  lblCodeInstallation.SelLength := MaxInt;
  lblCodeInstallation.CopyToClipboard;
  lblCodeInstallation.SelStart := OldSelStart;
  lblCodeInstallation.SelLength := 0;
end;

procedure TfrmAutorisation.FormCreate(Sender: TObject);
begin
{$ifdef UseGnuGetText}
  TranslateComponent(self);
{$endif}
end;

procedure TfrmAutorisation.FormShow(Sender: TObject);
begin
  CE.Text := fCodeUsageApplication+'-'+fCodeRegisterApplication;
end;

procedure TfrmAutorisation.KeyPasteSbClick(Sender: TObject);
begin
  CE.Text := '';
  ce.PasteFromClipboard;
end;

procedure TfrmAutorisation.LoadParam (ApplicationName : string = '');
var
  Ini : TRegIniFile;
  
begin
  if ApplicationName = '' then
     Ini := TRegInifile.Create(stKeySoftware+Application.Title)
   else
     Ini := TRegInifile.Create(stKeySoftware+ApplicationName);
  try
    Ini.RootKey := RegistryKey;
    try
      fCodeUsageApplication := Ini.Readstring(regappli, 'dc2','nocode');
      fCodeRegisterApplication := Ini.Readstring(regappli, 'dc3','nocode');
      fMachineID := Ini.ReadInteger(regappli, 'machineid',0);
    except
    end;
    if fMachineID =0 then
       begin
         fMachineID := CodeMachineID;
         try
           Ini.WriteInteger(regappli,'machineid',fMachineID);
         except
         end;
       end
     else
    if (fMachineID <>CodeMachineID) then
       begin
         fMachineID := CodeMachineID;
         try
           Ini.WriteInteger(regappli,'machineid',fMachineID);
         except
         end;
       end;

    regCodeAppli := fMachineID;
    lblCodeInstallation.text := IntToStr(CodeMachineID);
    try
      flastUsed := ini.ReadInteger(regappli,'lastused',0);
    except
    end;
    if flastUsed=0 then
       begin
         flastUsed := Now;
         try
           ini.WriteInteger(regappli,'lastused',Trunc(fLastUsed));
         except
         end;
       end;
    try
      edtSociete.text := Ini.readstring(regappli, 'Organisme','');
      edtUtilisateur.Text := Ini.readstring(regappli, 'nom','');
    except
    end;
  finally
    Ini.Free;
  end;
end;

end.
