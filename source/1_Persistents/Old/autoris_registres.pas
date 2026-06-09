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
	Windows, Classes, Graphics, Forms, Controls, Buttons,
	JvJclUtils,
	StdCtrls, ExtCtrls,inifiles,sysutils,dialogs,shellapi,
 //	JvStrUtils,
	registry;

type
  TfrmAutorisation = class(TForm)
		CancelBtn: TBitBtn;
		Bevel1: TBevel;
		Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Memo: TMemo;
    Memo2: TMemo;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    ENom: TEdit;
    Eorganisme: TEdit;
    CE: TEdit;
    CS: TEdit;
    Lc2: TLabel;
    Label8: TLabel;
    Eserie: TEdit;
    Label9: TLabel;
    Panel1: TPanel;
    OKBtn: TBitBtn;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    procedure btn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure EserieChange(Sender: TObject);
    function VerifieCode : boolean;
    procedure Label11Click(Sender: TObject);
    procedure Lc2Click(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
  private
    { Private declarations }
    rep,code,coder:string;
  public
    { Public declarations }
    regAppli:string;
    regNomAuto : string;
    regCleInstal :string;
    regCodeAppli : integer;
    regSerie :string;
  end;

implementation


{$R *.DFM}

uses
  CtnConsts;

const
  JourTest = 30;

(*
var
  SerialNum : pdword; a, b : dword;
  Buffer : array [0..255] of char;

begin

  if GetVolumeInformation('c:, Buffer, SizeOf(Buffer), SerialNum, a, b, nil,

   0) then Label1.Caption := IntToStr(SerialNum^);

end;
*)


procedure TfrmAutorisation.btn1Click(Sender: TObject);
begin
  color:=clwhite;
  print;
  color:=clsilver;
end;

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
    showmessage(' Le navigateur par défaut n''a pu être démarré :'+#13+
                                  filename+' '+defaultdir+')'+#13+
                                  'erreur :'+ inttostr(result));
end;

procedure TfrmAutorisation.FormActivate(Sender: TObject);

begin
//     timer1timer(sender);
  if code = coder then code := coder
// Close;

end;

procedure TfrmAutorisation.OKBtnClick(Sender: TObject);
var
  Ini : TregIniFile;
  f:textfile;
  h:thandle;

begin
  if (eserie.text ='')  or (enom.text ='') then
     begin
       showmessage('Vous devez indiquer votre nom et votre licence');
       exit;
     end;

  if (eserie.text = regSerie) and (eorganisme.text='ITB') or
     (eserie.text = regSerie) and (eorganisme.text='ACTA') then
     CS.Text := code;

  Ini := TRegInifile.Create(stKeySoftware+Application.Title);
	try
    Ini.writestring(regappli,'autorisation',CS.text);
    Ini.writestring(regappli, 'nom',Enom.text);
    Ini.writestring(regappli, 'Licence',Eserie.text);
    Ini.writestring(regappli, 'Organisme',Eorganisme.text);
		Ini.writestring(regappli, 'dc',inttostr(hex2dec(ce.text)));
  finally
    Ini.Free;
  end;

  if (code <> CS.text) then
     showmessage('le code '+cs.text+' n''est pas le bon code')
   else
     modalResult := mrOk;
end;

procedure TfrmAutorisation.EserieChange(Sender: TObject);
begin
  panel1.visible:= (eserie.text >'') and (enom.text >'');
end;

function LitPreAuto (const Cle:string):integer;
var
  Ini : TregIniFile;
  J,n:integer;

begin
  {verifie si on est en période de test
  compatibility est un secteur préexistant, ce qui évite d'écrire l'info à la fin du fichier)}

//  Ini := TRegInifile.Create('code');
  Ini := TRegInifile.Create(stKeySoftware+Application.Title);
  try
    n := ini.ReadInteger('Compatibility',cle,0);
    if n = 0 then
       begin
         try
           Ini.writeInteger('Compatibility',cle,DateTimeToFileDate (now+JourTest-1));
         except
         end;
         n := ini.ReadInteger('Compatibility',cle,0);
       end;
    j := DatetimeToFileDate(now);
  finally
    Ini.Free;
  end;
  result := (n-J) div 65536;
  if (result>JourTest) or (result<0) then result:=0;
end;


function TfrmAutorisation.VerifieCode : boolean;
var
  Ini : TRegIniFile;
  code4 : string;
  preauto : integer;
  s : tsearchrec;

begin
  Result := false;

  {vérif auto test}
  Ini := TRegInifile.Create(stKeySoftware+Application.Title);
  try
    code4 := Ini.Readstring(regappli, 'dc','0');
    Eserie.text := Ini.Readstring(regappli, 'Licence','');
    Enom.text := Ini.Readstring(regappli, 'nom','');
    Eorganisme.text := Ini.Readstring(regappli, 'Organisme','');
    codeR := Ini.Readstring(regappli, 'autorisation',coder);
  finally
    Ini.Free;
  end;

// Numéros de série particuliers
  if (eserie.text = regSerie) and (eorganisme.text='ITB') or
     (eserie.text = regSerie) and (eorganisme.text='ACTA') then
     begin
       Result := true;
       exit;
		 end;

  preauto := LitPreAuto (regcleinstal);
  label14.Caption := IntToStr (preauto);
	rep := GetWindowsDir;

  if findfirst(rep,fadirectory,s) = 0 then
     code := timetostr(filedatetodatetime(s.time))
   else
     showmessage('Autorisation non stable');

  try
    if code4 > '0' then
       if strtoint(code4) <> s.time then
          s.time := strtoint(code4);
    code := timetostr (filedatetodatetime(s.time));
  except
  end;

(*
  if findfirst(rep,fadirectory,s) = 0 then
     code := timetostr(filedatetodatetime(s.time))
   else
     showmessage('autorisation non stable');
*)
  ce.text := IntToHex(s.time,8);

  {formule pour creer le code d'autorisation
  ex:
      (s.time+7002+) div 2
      s.time est le code d'autorisation
      }

  code := IntToHex((s.time+regCodeAppli) div 2,8);
  lc2.caption := code;

  if code <> coder then
     Result := false
   else
     Result := true;
end;

procedure TfrmAutorisation.Label11Click(Sender: TObject);
begin
  executefile(label11.Hint,'','',sw_show);
end;

procedure TfrmAutorisation.Lc2Click(Sender: TObject);
begin
  cs.text:=lc2.Caption;
end;

procedure TfrmAutorisation.CancelBtnClick(Sender: TObject);
var
  f:textfile;
  h:thandle;
  ss,code4:string;
  Ini :TregIniFile;

begin
  Ini := TRegInifile.Create(stKeySoftware+Application.Title);
  try
    code4 := Ini.Readstring('System', 'dc','O');
    if code4 = '0' then
       begin
				 Ini.WriteString('System', 'dc',IntToStr(hex2dec(ce.text)));
			 end;
  finally
    Ini.free;
  end;

  ss := label14.caption;
  if (strtoint (ss) = 0)then
		 modalResult := mrCancel
   else  
     modalResult := mrIgnore;
end;

end.
