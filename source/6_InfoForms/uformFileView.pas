{ 06/02/2015 23:52:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.26)  }
{ 08/12/2014 00:05:56 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 07/12/2014 15:56:28 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.34)  }
{ 13/11/2014 21:54:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 13/11/2014 21:54:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 30/05/2014 00:19:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/01/2014 21:21:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/07/2013 22:12:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/08/2010 23:41:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/08/2010 21:24:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 23/07/2010 19:18:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 07/06/2010 00:03:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/06/2010 23:41:42 (GMT+2:00) > [escriou2] checked in   }
unit uformFileView;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, JvExComCtrls, JvListView, ImgList, CtnHecDocumentLib, HeCtn, DB,
  DropTarget, DragDrop, DropSource, JvDialogs, JvBaseDlg, JvProgressDialog,uMessages,
  ActiveX,CtnHecLoc50Lib,JvComponentBase, JvChangeNotify, DragDropFile,
  JvSelectDirectory, UFrameFileView;

type
  TformFileView = class(TADetInfo)
    Fichiers: TframeFileView;
  private
    { Déclarations privées }
  protected
    procedure WMToDetForm (var Msg : TMessage); message WM_TODETFORM;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
  Clipbrd,CtnSysTools,ShellApi,CommCtrl,ObjetsStatutLib,
  jclShell,JclFileUtils,JvJCLUtils,uMadLogin,
  DragDropFormats, ControlTools,
  Constantes,UMAP,Informations;


procedure TformFileView.WMToDetForm(var Msg: TMessage);
begin
  case Msg.WParam of
    WpReadWrite :
        Fichiers.ShowFiles;
    WpOnChangeInfo :
      begin
        LocInformation := tCustCtnHecLoc50(msg.lparam);
        if locInformation is TCustctnHecLoc50 then
           if locInformation.IdInformation <> IDInfoFichiers then exit;

        Fichiers.ShowFiles;
      end;
  end;
end;


(*
uses
  ClipBrd, ShlObj;

procedure CopyFilesToClipboard(Filenames: TStrings);
var
  i, len: Integer;
  hMem: THandle;
  ptr: PByte;
  dropfiles: PDropFiles;
begin
  // On commence par récupérer la longueur totale de la "liste" de chaînes
  len:= 0;
  for i:= 0 to Filenames.Count - 1 do
    Inc(len, Length(Filenames[i]) + 1);

  if len <> 0 then
  begin
    Inc(len); // Ajout d'un octet pour le zéro terminal

    // Allocation d'un buffer pour la structure _DROPFILES + la chaîne complète
    hMem:= GlobalAlloc(GMEM_MOVEABLE, SizeOf(_DROPFILES) + len);
    dropFiles:= GlobalLock(hMem);

    dropFiles.pFiles:= SizeOf(_DROPFILES);
    dropFiles.pt:= Point(0, 0);
    dropFiles.fNC:= false;
    dropFiles.fWide:= false;

    // On positionne un pointeur juste après la structure
    ptr:= Pointer(Integer(dropFiles) + SizeOf(_DROPFILES));

    // Et on copie les chemins en les séparant par des zéros
    for i:= 0 to Filenames.Count - 1 do
    begin
      Move(Filenames[i][1], ptr^, Length(Filenames[i]));
      Inc(Integer(ptr), Length(Filenames[i]));
      ptr^:= 0;
      Inc(Integer(ptr));
    end;
    // La "liste" de chaînes doit être terminée par un autre zéro
    ptr^:= 0;
    // On a donc : StructureChemin1#0Chemin2#0#0

    // Ne pas oublier de déverrouiller la zone mémoire
    GlobalUnlock(hMem);

    // Il ne reste plus qu'à injecter ça dans le presse-papier
    with ClipBoard do
    begin
      Open;
      Clear;
      SetAsHandle(CF_HDROP, hMem);
      Close
    end;
  end;

  // Remarque : la zone allouée n'est pas libérée car elle est maintenant
  // gérée par le presse-papier. C'est un des rares cas où il ne faut pas
  // libérer ce que l'on a créé.
end;

procedure Test;
var
  sl: TStringList;
begin
  sl:= TStringList.Create;
  sl.Add('c:\autoexec.bat');
  sl.Add(Application.Exename);
  CopyFilesToClipboard(sl);
  sl.Free;
end;
*)



initialization
  RegisterInformationForm (IDInfoFichiers,TFormFileView,tfPetit,'MFICHIER',TMasterCtnHECDOCument);
finalization
  UnRegisterInformationForm (IDInfoFichiers);
end.
