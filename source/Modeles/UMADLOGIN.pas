{ 03/05/2018 18:01:11 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 20:00:05 (GMT+2:00) > [sysdba] checked in   }
{ 08/02/2016 00:13:36 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/01/2016 23:07:34 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 22/12/2015 00:36:24 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 26/10/2015 19:01:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 26/10/2015 18:58:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 25/10/2015 11:02:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 18/07/2014 14:36:43 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 16/07/2014 08:32:10 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 16/06/2014 22:20:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/02/2014 18:06:19 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 13/02/2014 13:26:26 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 13/02/2014 13:21:01 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 17/09/2013 21:35:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/06/2012 20:29:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/12/2011 20:36:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/05/2010 23:22:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{.$include Directives.pas}
unit UMADLogin;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifdef UseSoapOnly}
{$else}
  FIBDatabase,FIBDataset,pFIBDatabase,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn, CtnHecRam50Lib, mxWebUpdate, IdBaseComponent,
  IdAntiFreezeBase, IdAntiFreeze, JvDebugHandler, JvComponentBase;

type
  TMADLogin = class(TDatamodule)
    Param: TCtnHecRam50;
    mxWebUpdate: TmxWebUpdate;
    IdAntiFreeze: TIdAntiFreeze;
    Debug: TJvDebugHandler;
    procedure DataModuleCreate(Sender: TObject);
    procedure mxWebUpdateBeforeGetInfo(Sender: TObject);
    procedure mxWebUpdateDownload(Sender: TObject; Total,Downloaded: cardinal);
    procedure mxWebUpdateBeforeDownload(Sender: TObject; FileName: String);
    procedure mxWebUpdateClientFileExists(Sender: TObject; var FileName: String; var Overwrite: Boolean);
    procedure mxWebUpdateUpdateAvailable(Sender: TObject; ActualVersion, NewVersion: String; var CanUpdate: Boolean);
		procedure mxWebUpdateBeforeShowInfo(Sender: TObject; var ShowInfo, CheckForUpdate: Boolean);
    procedure mxWebUpdateAfterDownload(Sender: TObject; FileName: String);
    procedure mxWebUpdateAfterGetInfo(Sender: TObject);
    procedure mxWebUpdateDownloadError(Sender: TObject);
    procedure mxWebUpdateNoUpdateFound(Sender: TObject);
  private
    { Déclarations privées }
{$ifndef UseSoapOnly}
    fDB : TpFIBDatabase;
{$endif}
    fApplication : string;
    fUtilisateur : string;
    fPassword : string;
  public
    { Déclarations publiques }
    PremierLancement : boolean;
    CheckInternet : boolean;
    WebUpdate : boolean;
    DownloadingUpdate : boolean;
    UrlWebUpdate : string;
    LoginPrompt : boolean;
    HaltApplication : boolean;
    RegistryVersionName : string;
    AllUserInstall : boolean;
    procedure DoWebUpdateAndRegister (IsWebUpdate : Boolean; const AppliTitle,AppliVersion,UrlUpdate : string; SoapVersion : boolean); virtual;
    procedure Quitte;
    procedure HandleException(Sender: TObject; E: Exception);
    function IdUtilisateurValide (const Id : integer) : boolean;
    function HaveRight(Region : AnsiString) : boolean; overload;
    function HaveRight(base : integer) : boolean; overload;
    function IdUtilisateur : integer;
    function isAdministrateur : boolean;
    function DroitRegion : ansistring;
		function Utilisateur : ansistring;
    function ListUsersGroup: TStringList;
    function GetIdUserFromName(Name: AnsiString ): Integer;
    function CodeRegion: ansistring;
    function isITB: boolean;
{$ifndef UseSoapOnly}
    function InitDatabase (const ADatabaseName,User,Password : string) : boolean;
    function ExecuteSQL (ASql : string) : boolean;
    function FreeDatabase : boolean;
		function CheckFields(ATableName : string; AFieldNames : array of string) : boolean;
		function CheckField(ATableName : string; AFieldName : string) : boolean;
    function CheckTables(ATableNames : array of string) : boolean;
    function CheckTable(ATableName : string) : boolean;
    function CheckTablesStructure(const ASourceDatabaseName,ADatabaseName : string; ATableNames : array of string) : boolean;
    function CheckDomain(ADomainName : string) : boolean;
{$endif}
  end;

const
  taInfoAuthor = 'author';
  taInfoDownLoad='download';
  taInfoeMail = 'email';
  taInfoProductName='product';
  taInfoVersion='version';
  taInfoRedirection='redirection';
  taInfoRunParameters='runparameters';
  taInfoClientFileName='clientfilename';

var
  MADLogin: TMADLogin;

implementation

{$R *.DFM}

uses
  USplash,CtnSysTools,CtnDBTools,
	Dictios,idDictios, UMessagesDialogs,
  Registry,JclRegistry,
  Variants,UMessages,Controltools,
	Constantes,UdlgLogin,CtnConsts,
{$ifdef debug}
//  CodeSiteLogging,
{$endif}
	debugtools,InternetTools;


procedure TMADLogin.HandleException(Sender: TObject; E: Exception);
begin
  try
    WriteLogInfo(Application.MainForm.Caption,E.Message);
    WriteToLogFile(E.message+' '+GetAppCaption);
{$ifdef debug}
//    CodeSite.Send(E.message+' '+GetAppCaption,sender);
//    CodeSite.SendException(E);
{$endif}
  except
  end;
end;

function TMADLogin.CodeRegion: ansistring;
begin
  Result := param.codeRegion;
end;
function TMADLogin.isITB: boolean;
begin
	Result := Param.isITB;
end;


function TMADLogin.HaveRight(base: integer): boolean;
begin
	Result := param.HaveRight(base);
end;

procedure TMADLogin.DataModuleCreate(Sender: TObject);
var
  Reg : TRegistry;
  s : string;
  UseSoap : boolean;
  local : boolean;
  SoapSecurityKey : string;

begin
{$ifndef CplApplication}
  HaltApplication := false;
  WebUpdate := true;
  WriteLogInfo(GetAppCaption,sDemarrageApplication);
  WriteToLogFile (sDemarrageApplication+' '+GetAppCaption);
  Application.OnException := HandleException;
  debug.LogFileName := ErrFileName; //GetDataPathName+'\hector.err';

  if Assigned (CBSplash) then
     CBSplash (sIdentificationStation);     

{$ifdef win64}
  Reg := TRegistry.Create(KEY_ALL_ACCESS or KEY_WOW64_64KEY);
{$else}
  Reg := TRegistry.Create(KEY_ALL_ACCESS {or KEY_WOW64_32KEY});
{$endif}
  AllUserInstall := false;
  try
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    try
      Reg.OpenKey(stKeySoftware+Application.Title, True);
      try
        if Reg.ValueExists(stAllUserInstall) then
           AllUserInstall := boolean(Reg.ReadInteger(stAllUserInstall));
      except
        try
          Reg.WriteInteger(stAllUserInstall,integer(AllUserInstall));
        except
        end;
      end;
    except
    end;

//
    AllUserInstall := false;

    if not AllUserInstall then
       begin
         Reg.CloseKey;
         Reg.RootKey := HKEY_CURRENT_USER;
         Reg.OpenKey(stKeySoftware+Application.Title, True);

       end;

    CtnSysTools.RegistryKey := Reg.RootKey;

    try
      if Reg.ValueExists(stLoginPrompt) then
         LoginPrompt := boolean(Reg.ReadInteger(stLoginPrompt));
    except
      LoginPrompt := false;
    end;
    try
      if Reg.ValueExists(stWebUpdate) then
         WebUpdate := boolean(Reg.ReadInteger(stWebUpdate));
    except
      WebUpdate := false;
    end;
    try
      if Reg.ValueExists(stCheckInternet) then
         CheckInternet := boolean(Reg.ReadInteger(stCheckInternet));
    except
      CheckInternet := false;
    end;
    try
      UrlWebUpdate := Reg.ReadString(sturlwebupdate);
    except
      urlWebUpdate := DefaultUrlWebUpdate;
    end;

    try
      ApplicationID := Reg.ReadString(stApplicationID);
    except
      ApplicationID := '';
    end;
    try
      RegistryVersionName := Reg.ReadString(stVersion);
    except
      RegistryVersionName := '';
    end;

    try
      SoapSecurityKey := Reg.ReadString(stsecurityKey);
    except
      SoapSecurityKey := '';
    end;
    if SoapSecurityKey <> '' then
       stCtnEncryptKey := SoapSecurityKey;
       
    PremierLancement := false;
    if ApplicationID = '' then
       begin
         PremierLancement := true;
         ApplicationID := CtnSysTools.CreateUniqueID;
         try
           Reg.WriteString(stApplicationID,ApplicationID);
         except
         end;
       end;

    if AnsiCompareText (Param.Application,stAppliPHOTO) = 0 then
       begin
         try
           Local := boolean(Reg.ReadInteger(stDossierLocal));
         except
           Local := false;
         end;
         try
           s := Reg.ReadString (stAliasDistant);
         except
           S := stAliasPhoto_base;
         end;
         stAliasPhoto_base := S;
         stAliasHector_Base := s;
         if local then
            begin
              try
                s := Reg.ReadString (stAliasLocal);
              except
                S := stAliasPhoto_Local;
              end;
              stAliasPhoto_Local := S;
              stAliasHector_local := s;
            end
          else
            begin
              stAliasHector_local := stAliasPhoto_base;
              stAliasPhoto_Local := stAliasPhoto_base;
            end;

         Param.AliasDatabase := stAliasPhoto_base;
       end
     else
    if AnsiCompareText (Param.Application,stAppliHECTOR) = 0 then
       begin
         try
           s := Reg.ReadString (stAliasDistant);
         except
           S := stAliasHector_base;
         end;
         stAliasPhoto_base := S;
         stAliasHector_Base := s;
         try
           s := Reg.ReadString (stAliasLocal);
         except
           S := stAliasHector_Local;
         end;
         stAliasPhoto_Local := S;
         stAliasHector_local := s;

         Param.AliasDatabase := stAliasHector_base;

       end
     else
    if AnsiCompareText (Param.Application,stAppliQuesTOR) = 0 then
       begin
         try
           s := Reg.ReadString (stAliasDistant);
         except
           S := stAliasHector_base;
         end;
         stAliasPhoto_base := S;
         stAliasHector_Base := s;
         try
           s := Reg.ReadString (stAliasLocal);
         except
           S := stAliasHector_Local;
         end;
         stAliasPhoto_Local := S;
         stAliasHector_local := s;

         Param.AliasDatabase := stAliasHector_base;

       end
     else
    if AnsiCompareText (Param.Application,stAppliVigistor) = 0 then
       begin
         try
           s := Reg.ReadString (stAliasDistant);
         except
           S := stAliasHector_base;
         end;
         stAliasPhoto_base := S;
         stAliasHector_Base := s;
         try
           s := Reg.ReadString (stAliasLocal);
         except
           S := stAliasHector_Local;
         end;
         stAliasPhoto_Local := S;
         stAliasHector_local := s;

         Param.AliasDatabase := stAliasHector_base;
       end
     else
    if AnsiCompareText (Param.Application,stAppliINTERNET) = 0 then
       begin
         try
           s := Reg.ReadString (stAliasWebtheque);
           if s = '' then
              s := stAliasInternet_base;
         except
           S := stAliasInternet_base;
         end;
         stAliasInternet_base := S;
         stAliasHector_local := S;
         stAliasHector_Base := S;
         try
           s := Reg.ReadString (stAliasPhototheque);
         except
           S := stAliasPhoto_base;
         end;
         stAliasPhoto_base := S;
         stAliasPhoto_local := S;
         Param.AliasDatabase := stAliasInternet_base;
       end
     else
    if AnsiCompareText (Param.Application,stAppliSTOCKBpe) = 0 then
       begin
         try
           s := Reg.ReadString (stAliasstockBPE);
         except
           S := stAliasBpe_base;
         end;
         stAliasBpe_base := S;
         try
           s := Reg.ReadString (stAliasLocal);
         except
           S := stAliasHector_Local;
         end;
         stAliasHector_local := s;
         try
           s := Reg.ReadString (stAliasDistant);
         except
           S := stAliasHector_Base;
         end;
         stAliasHector_Base := s;
         Param.AliasDatabase := stAliasHector_base;
       end
     else
    if AnsiCompareText (Param.Application,stAppliPrevibet) = 0 then
       begin

       end
     else
    if AnsiCompareText (Param.Application,stAppliItbServices) = 0 then
       begin
         Param.AliasDatabase := stAliasITbServices;
         if CheckInternet then
            begin
              if (GetServerTypeFromAlias (stAliasITbServices,RegistryKey)= stSoap) then
                 begin
                   S := CheckUseProxy ( GetConnectionStringFromAlias(stAliasITbServices,RegistryKey));
                   SetConnectionStringFromAlias(s,stAliasITbServices,RegistryKey);
//                   if not CheckInternetConnection (GetServerPathFromAlias (stAliasITbServices,RegistryKey)+'/','','') then
(*
                   if not CheckInternetConnection (GetServerPathFromAlias (stAliasITbServices,RegistryKey)+'/') then
                      begin
                        ShowMessage (sPasConnectionInternet);
                        HaltApplication := true;
                        exit;
                      end;
*)
                 end
               else
                 begin
                   ShowMessage (sPasConnectionInternet);
                   HaltApplication := true;
                   exit;
                 end;
            end;

       end
  finally
    Reg.Free;
  end;


  if LoginPrompt then
     begin
       with TDialogLogin.Create (nil) do
       try
         Indic.Caption := ' '+USplash.GetAppTitle;
         TexteAppli.Caption := GetTexteAppli;
         if cbAlias1.ItemIndex = -1 then
            cbAlias1.ItemIndex := cbAlias1.Items.IndexOf (param.aliasDatabase);
         if AnsiCompareText (Param.Application,stAppliINTERNET) = 0 then
            begin
              if cbAlias2.ItemIndex = -1 then
                 cbAlias2.ItemIndex := cbAlias2.Items.IndexOf (stAliasPhoto_base);
              cbAlias2.Visible := true;
              lbAlias2.Visible := true;
            end
           else
         if AnsiCompareText (Param.Application,stAppliStockBpe) = 0 then
            begin
              if cbAlias2.ItemIndex = -1 then
                 cbAlias2.ItemIndex := cbAlias2.Items.IndexOf (stAliasPhoto_base);
              cbAlias2.Visible := true;
              lbAlias2.Visible := true;
              Height := 200;
            end
           else
         if AnsiCompareText (Param.Application,stAppliPHOTO) = 0 then
            begin
              cbAlias1.Visible := true;
              lbAlias1.Visible := true;
              cbAlias2.Visible := true;
              lbAlias2.Visible := true;
              Height := 200;
            end
           else
         if AnsiCompareText (Param.Application,stAppliQuestor) = 0 then
            begin
              cbAlias1.Visible := true;
              lbAlias1.Visible := true;
              cbAlias2.Visible := true;
              lbAlias2.Visible := true;
              Height := 200;
            end
           else
         if AnsiCompareText (Param.Application,stAppliVigistor) = 0 then
            begin
              cbAlias1.Visible := true;
              lbAlias1.Visible := true;
              cbAlias2.Visible := true;
              lbAlias2.Visible := true;
              Height := 200;
            end
           else
         if AnsiCompareText (Param.Application,stAppliHector) = 0 then
            begin
              cbAlias1.Visible := true;
              lbAlias1.Visible := true;
              cbAlias2.Visible := true;
              lbAlias2.Visible := true;
              Height := 200;
            end;

         if ShowModal = mrOk then
            begin
              Application.ProcessMessages;
              Param.Utilisateur := UpperCase (edtUserName.Text);
              Param.PassWord := edtPassword.Text;
              if AnsiCompareText (Param.Application,stAppliINTERNET) = 0 then
                 begin
                   stAliasInternet_base := cbAlias1.Text;
                   stAliasHector_local := stAliasInternet_base;
                   stAliasHector_Base := stAliasInternet_base;
                   stAliasInternet_Base := stAliasInternet_base;

                   stAliasPhoto_base := cbAlias2.Text;
                   stAliasPhoto_local := stAliasPhoto_base;
                   Param.AliasDatabase := stAliasInternet_base;
                 end
               else
              if AnsiCompareText (Param.Application,stAppliPHOTO) = 0 then
                 begin
//                   stAliasPhoto_base := cbAlias1.Text;
                   Param.AliasDatabase := stAliasPhoto_base;
                 end
               else
              if AnsiCompareText (Param.Application,stAppliHECTOR) = 0 then
                 begin
//                   stAliasHector_base := cbAlias1.Text;
//                   stAliasHector_local := cbAlias2.Text;
                   Param.AliasDatabase := stAliasHector_base;
                 end
               else
              if AnsiCompareText (Param.Application,stAppliQuesTOR) = 0 then
                 begin
//                   stAliasHector_base := cbAlias1.Text;
//                   stAliasHector_local := cbAlias2.Text;
                   Param.AliasDatabase := stAliasHector_base;
                 end
               else
              if AnsiCompareText (Param.Application,stAppliVigistor) = 0 then
                 begin
//                   stAliasHector_base := cbAlias1.Text;
//                   stAliasHector_local := cbAlias2.Text;
                   Param.AliasDatabase := stAliasHector_base;
                 end
               else
              if AnsiCompareText (Param.Application,stAppliSTOCKBpe) = 0 then
                 begin
//                   stAliasHector_base := cbAlias1.Text;
                   Param.AliasDatabase := stAliasHector_base;
                 end;
            end
          else
            begin
              ShowMessage (fApplication+' / '+Format (sNon_Utilisateur,[Param.Utilisateur]));
              HaltApplication := true;
            end;
       finally
         Free;
       end;

       if HaltApplication then exit;

       if AnsiCompareText (Param.Application,stAppliPHOTO) = 0 then
          begin
            useSoap := (GetServerTypeFromAlias (stAliasPhoto_base,RegistryKey)= stSoap);
            if useSoap then
               begin
                 S := GetServerPathFromAlias (stAliasPhoto_base,RegistryKey);
                 if s <> '' then
                    SoapHostServices := S;
               end;

            Param.AliasDatabase := stAliasPhoto_base;
            Param.UseSoapAccess := useSoap;
          end
        else
       if AnsiCompareText (Param.Application,stAppliINTERNET) = 0 then
          begin
            useSoap := (GetServerTypeFromAlias (stAliasInternet_base,RegistryKey)= stSoap);
            if useSoap then
               begin
                 S := GetServerPathFromAlias (stAliasInternet_base,RegistryKey);
                 if s <> '' then
                    SoapHostServices := S;
               end;

            Param.AliasDatabase := stAliasInternet_base;
            Param.UseSoapAccess := useSoap;
          end;

       if Assigned (CBSplash) then
          CBSplash (sAuthentificationUtilisateur);

       if Param.CtnDetail <> nil then
          Param.CtnDetail.AliasDatabase := Param.AliasDatabase;

       try
         if Param.CtnDetail<> nil then
            Param.CtnDetail.CreateDataset := True;
         Param.CreateDataset := true;
         HaltApplication := not Param.DatabaseConnected;
{$ifdef debug}
         writeToLogFile('Param.DatabaseConnected = '+StrBoolean[not HaltApplication]);
{$endif}
       except
         HaltApplication := true;
       end;


       if HaltApplication then
          ShowMessage (_(sConnectionDatabaseImpossible));

          // pas de paramètres
       S := GetServerPathFromAlias (Param.AliasDatabase,RegistryKey);
       if s = '' then
          begin
            HaltApplication := true;
          end;

       if HaltApplication then
          begin
            ShowMessage (_(sConnectionDatabaseNonParametre)+' '+Param.AliasDatabase+' - '+s);
          end;

       if not HaltApplication then
          begin
            if Param.CtnDetail <> nil then
               Param.CtnDetail.CreateDataset := true;
            param.Crypted := false;
            fApplication := Param.Application;
            fUtilisateur := Param.Utilisateur;
            fpassword := Param.Password;
            param.Crypted := true;
            Param.Locate ('Utilisateur;appli;spassword',VarArrayOf([Param.Utilisateur,Param.Application,Param.Password]));
            if not param.loadresult then
               begin
                 param.Crypted := false;
                 Param.Application := fApplication;
                 Param.Utilisateur := fUtilisateur;
                 Param.Password := fpassword;

                 Param.Locate ('Utilisateur;appli;spassword',VarArrayOf([Param.Utilisateur,Param.Application,Param.Password]));
                 param.Crypted := true;
               end;
          end;
     end
    // Pas de prompt
   else
     begin
       // pas de paramètres
       S := GetServerPathFromAlias (Param.AliasDatabase,RegistryKey);
       if s = '' then
          begin
            HaltApplication := true;
          end;

       if HaltApplication then
          begin
            ShowMessage (_(sConnectionDatabaseNonParametre)+' '+Param.AliasDatabase+' : '+s);
            exit;
          end;

       if AnsiCompareText (Param.Application,stAppliItbServices) = 0 then
       begin
         Param.LoadUserFromRegistry;
         useSoap := (GetServerTypeFromAlias (Param.AliasDatabase,RegistryKey)= stSoap);
         if useSoap then
            begin
              S := GetServerPathFromAlias (Param.AliasDatabase,RegistryKey);
              if s <> '' then
                 SoapHostServices := S;
            end;

         Param.UseSoapAccess := useSoap;

         if Assigned (CBSplash) then
            CBSplash (sAuthentificationUtilisateur);

         Param.CreateDataset := true;
         if Param.CtnDetail <> nil then
            begin
              Param.CtnDetail.AliasDatabase := Param.AliasDatabase;
              Param.CtnDetail.CreateDataset := true;
            end;

         if Param.Utilisateur = '' then
            begin
              Param.Utilisateur := 'ITBNET';
              Param.Load;
            end
          else
            begin
              param.Crypted := false;
              fApplication := Param.Application;
              fUtilisateur := Param.Utilisateur;
              fpassword := Param.Password;
              param.Crypted := true;
              Param.Locate ('Utilisateur;appli;spassword',VarArrayOf([Param.Utilisateur,Param.Application,Param.Password]));
              if not param.loadresult then
                 begin
                   param.Crypted := false;
                   Param.Application := fApplication;
                   Param.Utilisateur := fUtilisateur;
                   Param.Password := fpassword;

                   Param.Locate ('Utilisateur;appli;spassword',VarArrayOf([Param.Utilisateur,Param.Application,Param.Password]));
                   param.Crypted := true;
                 end;
            end;
       end
     else
       begin
         Param.LoadUserFromRegistry;

         useSoap := (GetServerTypeFromAlias (Param.AliasDatabase,RegistryKey)= stSoap);
         if useSoap then
            begin
              S := GetServerPathFromAlias (Param.AliasDatabase,RegistryKey);
              if s <> '' then
                 SoapHostServices := S;
            end;

         Param.UseSoapAccess := useSoap;

         if Assigned (CBSplash) then
            CBSplash (sAuthentificationUtilisateur);

         Param.CreateDataset := true;
         if Param.CtnDetail <> nil then
            begin
              Param.CtnDetail.AliasDatabase := Param.AliasDatabase;
              Param.CtnDetail.CreateDataset := true;
            end;

         if Param.Utilisateur = '' then
            begin
              Param.Utilisateur := UpperCase (NomUtilisateurReseau(RegistryKey,''));
              fUtilisateur := Param.Utilisateur;
              Param.Load;
            end
          else
            begin
              param.Crypted := false;
              fApplication := Param.Application;
              fUtilisateur := Param.Utilisateur;
              fpassword := Param.Password;
              param.Crypted := true;
//              Param.Locate ('Utilisateur;appli;spassword',VarArrayOf([Param.Utilisateur,Param.Application,Param.Password]));
              Param.Locate ('Utilisateur;appli;',VarArrayOf([Param.Utilisateur,Param.Application]));
              param.loadresult := (Param.ExtractPassword = param.HashPassword (fPassword));
              if not param.loadresult then
                 begin
                   param.Crypted := false;
                   Param.Application := fApplication;
                   Param.Utilisateur := fUtilisateur;
                   Param.Password := fpassword;

                   Param.Locate ('Utilisateur;appli;spassword',VarArrayOf([Param.Utilisateur,Param.Application,Param.Password]));
                   param.Crypted := true;
                 end;
            end;
       end;
     end;

  if not Param.LoadResult then
     begin
       ShowMessage (fApplication+' / '+Format (sNon_Utilisateur,[fUtilisateur]));
//       Halt;
       HaltApplication := true;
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
  Param.Crypted := true;
  if Assigned (CBSplash) then
     CBSplash (sUtilisateurAuthentifie);
  if not HaltApplication then
     Param.Store ([stVersion,stjour,stHeureDebut,stconnected,'spassword','salt']);

  //Update
  if (not HaltApplication) then
     begin
{$ifdef useSoapOnly}
       DoWebUpdateAndRegister (WebUpdate,Application.Title,GetVersion,UrlWebUpdate,true);
{$else}
       DoWebUpdateAndRegister (WebUpdate,Application.Title,GetVersion,UrlWebUpdate,false);
{$endif}
     end;
{$endif}
end;

procedure TMADLogin.DoWebUpdateAndRegister (isWebUpdate : Boolean; const AppliTitle,AppliVersion,UrlUpdate : string; SoapVersion : boolean);
var
  CodeR : string;
  stSoap : string;

begin
  with TRegInifile.Create(stKeySoftware+Application.Title) do
  try
//    code4 := Ini.Readstring(regappli, 'dc','0');
//    Eserie.text := Ini.Readstring(regappli, 'Licence','');
//    Enom.text := Ini.Readstring(regappli, 'nom','');
//    Eorganisme.text := Ini.Readstring(regappli, 'Organisme','');
    codeR := Readstring(regApplication(AppliTitle), 'autorisation',coder);
  finally
    Free;
  end;

  if SoapVersion then
     stSoap := 'SOAP'
   else
     stSoap := '';

  with mxWebUpdate do
  begin
    Agent := AppliTitle+'/'+RegistryVersionName+'/ID:'+ApplicationID+'/'+CodeR;
//         ProductInfo.URL := ProductInfo.URL;//+'?appli='+Application.Title;
    ProductInfo.Version := AppliVersion;
    TagInfo.Author := AppliTitle+stSOAP+TaInfoAuthor;
    TagInfo.ClientfileName := AppliTitle+stSOAP+TaInfoClientFileName;
    TagInfo.Download := AppliTitle+stSOAP+TaInfoDownload;
    TagInfo.Email := AppliTitle+stSOAP+TaInfoEmail;

    TagInfo.ProductName := AppliTitle+stSOAP+TaInfoProductName;

    TagInfo.Redirection := AppliTitle+stSOAP+TaInfoRedirection;
    TagInfo.RunParameters := AppliTitle+stSOAP+TaInfoRunParameters;
    TagInfo.Version := AppliTitle+stSOAP+TaInfoVersion;
    try
      ProductInfo.URL := UrlUpdate+PageWebUpdate+'?appli='+AppliTitle+'&ID='+ApplicationID+'&code='+CodeR+'&versionname='+RegistryVersionName+'&version='+AppliVersion;
      if isWebUpdate then
         CheckForAnUpdate;
    except
    end;
    try
      ProductInfo.URL := UrlWebRegister+PageRegister+'?appli='+AppliTitle+'&ID='+ApplicationID+'&code='+CodeR+'&versionname='+RegistryVersionName+'&version='+AppliVersion;
      if isWebUpdate then
         CheckForRegister;
    except
    end;
  end;
end;

function TMADLogin.DroitRegion: ansistring;
begin
  Result := Param.DroitRegion;
end;

procedure TMADLogin.Quitte;
begin
  if not Param.LoadResult then exit;
  Param.HeureFin := SysUtils.Time;
  Param.Connected := false;
  Param.Modified := true;
  Param.ReadWriteChild := false;
//  Param.Store;
  SendMessage (Application.MainForm.handle,WM_TOMAINFORM,WpSauveParamApplication,0);
  Param.Parametres.LoadFromFile(IniFileName);
  Param.Store (['Heurefin','connected','parametres']);
  WriteLogInfo(GetAppCaption,sFermetureApplication);
end;


function TMADLogin.Utilisateur: ansistring;
begin
  Result := Param.Utilisateur;
end;

procedure TMADLogin.mxWebUpdateBeforeGetInfo(Sender: TObject);
begin
  if Assigned (CBSplash) then
     CBSplash (sVerificationMiseAJour);
end;

procedure TMADLogin.mxWebUpdateDownload(Sender: TObject; Total, Downloaded: cardinal);
begin
  if Assigned (CBSplash) then
    if DownloadingUpdate then
       ProgressSplash (sTelechargementMiseAJour+' '+IntToStr(trunc(100*Downloaded/Total))+'%');
end;

procedure TMADLogin.mxWebUpdateBeforeDownload(Sender: TObject; FileName: String);
begin
  if Assigned (CBSplash) then
     begin
       ResetProgressSplash;
     end;
end;

procedure TMADLogin.mxWebUpdateClientFileExists(Sender: TObject;
  var FileName: String; var Overwrite: Boolean);
begin
   Overwrite := true;
end;

procedure TMADLogin.mxWebUpdateUpdateAvailable(Sender: TObject;ActualVersion, NewVersion: String; var CanUpdate: Boolean);
begin
//  CanUpdate := MessageDlg( Format( 'You are using version %s, but version %s is available to ' + #13 + #10 + 'download at the author''s website.' + #13 + #10 + 'Do you want to update your application now?', [ ActualVersion, NewVersion ] ), mtWarning, [ mbYes, mbNo ], 0 ) = mrYes;
  CanUpdate := MessageDlg( Format( sVersionMiseAJour + crlf + crlf+sVoulezVousTelecharger, [ ActualVersion, NewVersion ] )+crlf+crlf+mxWebUpdate.Productname, mtInformation, [ mbYes, mbNo ], 0 ) = mrYes;
  if CanUpdate then
     begin
       DownLoadingUpdate := true;
       if SplashForm <> nil then
          begin
            SplashForm.Show;
            SplashForm.LblMessage.UpDate;
          end;
     end;
end;

procedure TMADLogin.mxWebUpdateBeforeShowInfo(Sender: TObject; var ShowInfo, CheckForUpdate: Boolean);
begin
//  ShowInfo := MessageDlg( 'Would you like to read the information file?', mtConfirmation, [ mbYes, mbNo ], 0 ) = mrYes;
	ShowInfo := false;
  CheckForUpdate := false;
end;

procedure TMADLogin.mxWebUpdateAfterDownload(Sender: TObject; FileName: String);
begin
  if not FileExists(FileName) then
     Abort
   else
     HaltApplication := true;
end;

procedure TMADLogin.mxWebUpdateAfterGetInfo(Sender: TObject);
begin
(*
  MessageDlg (
     mxWebUpdate.ProductName+crlf+
     mxWebUpdate.Author+crlf+
     mxWebUpdate.EMail+crlf+

     mxWebUpdate.ProductInfo.Version+crlf+
     mxWebUpdate.ProductVersion

  ,mtInformation,[mbok],0);
*)
end;

procedure TMADLogin.mxWebUpdateDownloadError(Sender: TObject);
begin
  ShowMessage (_(sErreurWebUpdate));
end;

procedure TMADLogin.mxWebUpdateNoUpdateFound(Sender: TObject);
begin
  ShowMessage (_(sWebUpdatePasdeMiseAJour));
end;

function TMADLogin.IdUtilisateurValide(const Id: integer): boolean;
begin
  Result := (Param.isUtilisateurValide(Id)) or (Id=0) or Param.isAdministrateur;
end;

function TMADLogin.haveRight(region: ansistring): boolean;
begin
	result := param.haveRight(region);
end;

function TMADLogin.IdUtilisateur: integer;
begin
  result := param.idutilisateur;
end;

function TMADLogin.isAdministrateur: boolean;
begin
	Result := param.isAdministrateur;
end;

function TMADLogin.GetIdUserFromName(Name: AnsiString ): Integer;
begin
	Result := Dictionnaires.LibelleToID(idDic[diDicListeUtilisateursHector],clangage,0,Name,stAliasHector_base);
end;

function TMADLogin.ListUsersGroup: TStringList;
var
 i,j,IdGroupe,IdSousDic,IdUser : integer;
 ListUsers,ResultList : TStringList;
 DroitTemp : AnsiString;
begin
	ResultList := TStringList.Create;
	try
	for I := 0 to Length(DroitRegion) do
	 begin
		 DroitTemp := Copy(DroitRegion,i,1);
		 IdGroupe := Dictionnaires.LibelleReduitToID(idDic[diDicListeVisibiliteBase],cLangage,0,DroitTemp,stAliasHector_base);
		 IdSousDic :=  Dictionnaires.IDToIdSousDictio(idDic[diDicListeVisibiliteBase],cLangage,0,idGroupe,stAliasHector_base);
		 ListUsers := Dictionnaires.Dictionnaire(IdSousDic,cLangage,0,stAliasHector_base);
		 for j := 0 to ListUsers.Count-1 do
			begin
				IdUser := GetIdUserFromName(ListUsers[j]);
				ResultList.Add(IntToStr(IdUser));
			end;
	 end;
	finally
	end;
	Result := ResultList;
end;


{$ifndef UseSoapOnly}

function TMADLogin.InitDatabase (const ADatabaseName,User,Password : string) : boolean;
begin
  if fDB <> nil then
     begin
       if (fDB.DBName <> ADatabaseName) and fDb.Connected then
          fDB.Close;
     end
   else
    fDb := TpFIBDatabase.Create (self);

  try
//    fDb := TpFIBDatabase.Create (self);
    fDb.UseLoginPrompt := false;
    fDb.DBParams.Clear;
    fDb.DBParams.Add ('USER_NAME='+stSYSDBA);
    fDb.DBParams.Add ('PASSWORD='+cPasswordAdmin);
    fDb.DbParams.Add ('lc_ctype=ISO8859_1');
    fdb.DBName :=  ADatabaseName; //GetFIBDatabase (stAliasHector_Local,nil).DBName;
    fDB.DefaultTransaction := TFIBTransaction.Create (fdb);
    fdb.Open;
    result := true;
  except
    result := false;
  end;
end;

function TMADLogin.ExecuteSQL (ASql : string) : boolean;
begin
  if fDB = nil then exit;
  Result := fDB.Execute (ASql);
end;

function TMADLogin.CheckTables(ATableNames : array of string) : boolean;
var
  l : TStrings;
  i : integer;
  s : string;
  r : boolean;

begin
  Result := false;
  if fDB = nil then exit;
  l := TStrings.Create;
  try
    fDB.GetTableNames(l,false);
    for i := low(ATableNames) to high(ATableNames) do
    begin
      s := ATableNames[i];
      r := l.IndexOf(s) <> -1;
      if not r then exit;
    end;
    Result := true;
  finally
    l.free;
  end;
end;

function TMADLogin.CheckTable(ATableName : string) : boolean;
var
  v : integer;

begin
  Result := false;
  if fDB = nil then exit;
  v := fdb.QueryValue('select count(*) from rdb$relation_fields where rdb$system_flag=0 and rdb$view_context is null and rdb$relation_name=:rdb$relation_name',0,[UpperCase(AtableName)]);
  Result := (v>0);
end;

function TMADLogin.CheckDomain(ADomainName : string) : boolean;
var
  v : integer;

begin
  Result := false;
  if fDB = nil then exit;
  v := fdb.QueryValue('select count(*) from rdb$fields where rdb$field_name=:rdb$field_name',0,[UpperCase(ADomainName)]);
  Result := (v=1);
end;

function TMADLogin.CheckField (ATableName : string; AFieldName : string) : boolean;
var
  v : integer;

begin
  Result := false;
  if fDB = nil then exit;
  v := fdb.QueryValue('select count(*) from rdb$relation_fields where rdb$relation_name=:rdb$relation_name and rdb$field_name=:rdb$field_name',0,[UpperCase(ATableName),UpperCase(AFieldName)]);
  Result := (v=1);
end;

function TMADLogin.CheckFields (ATableName : string; AFieldNames : array of string) : boolean;
var
  l : TStringList;
  i : integer;
  s : string;
  r : boolean;

begin
  Result := false;
  if fDB = nil then exit;
  l := TStringList.Create;
  try
    fDB.GetFieldNames(ATableName,l,false);
    for i := low(AFieldNames) to high(AFieldNames) do
    begin
      s := AFieldNames[i];
      r := l.IndexOf(s) <> -1;
      if not r then exit;
    end;
    Result := true;
  finally
    l.free;
  end;
end;

function TMADLogin.CheckTablesStructure(const ASourceDatabaseName,ADatabaseName : string; ATableNames : array of string) : boolean;
begin
  Result := false;

  Result := true;
end;

function TMADLogin.FreeDatabase : boolean;
begin
  try
    if fDB <> nil then
       fDB.Free;
  except
  end;
  fDB := nil;
end;

{$endif}

end.
