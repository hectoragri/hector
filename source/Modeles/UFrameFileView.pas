{ 19/08/2016 13:55:50 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 08/01/2015 19:00:28 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 07/01/2015 20:53:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 13/11/2014 21:53:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 30/05/2014 18:53:28 (GMT+2:00) > [escriou2] checked in   }
{ 30/05/2014 00:19:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/01/2014 21:21:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/01/2014 21:34:59 (GMT+1:00) > [escriou2] checked in   }
unit UFrameFileView;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, JvSelectDirectory,
  JvDialogs, DropTarget, DragDrop, DropSource, DragDropFile, JvComponentBase, JvChangeNotify, JvBaseDlg,
  JvProgressDialog, HeCtn, Data.DB, CtnHecDocumentLib,
  Winapi.ActiveX,CtnHecLoc50Lib,
  Vcl.ImgList, Vcl.ComCtrls, IniManager, Vcl.ToolWin, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TframeFileView = class(TFrame)
    Bord: TPanel;
    Indic: TLabel;
    Commandes: TToolBar;
    btnInsererFichier: TToolButton;
    btnSaveAs: TToolButton;
    btnDeleteFichier: TToolButton;
    tbAffichage: TToolBar;
    ToolButton3: TToolButton;
    btnLargeIcons: TToolButton;
    btnSmallIcons: TToolButton;
    btnList: TToolButton;
    btnReport: TToolButton;
    ListView: TListView;
    ToolbarImages: TImageList;
    MFICHIER: TMasterCtnHECDOCument;
    Document: TCtnHECDOCument;
    Fichier: TCtnInfoHECDOCument;
    setDoc: TCtnDataSet;
    DDoc: TDataSource;
    CtnList: TCtnObjectList;
    DropEmptySource: TDropEmptySource;
    DropEmptyTarget: TDropEmptyTarget;
    DropDummy: TDropDummy;
    JvProgressDialog1: TJvProgressDialog;
    dlgChargeFichierS: TJvOpenDialog;
    ChangeCacheNotify: TJvChangeNotify;
    PlancheDropFileTarget: TDropFileTarget;
    DataFormatAdapterSource: TDataFormatAdapter;
    dlgSauveFichiers_: TJvSaveDialog;
    dlgChoixDestination: TJvSelectDirectory;
    dlgSauveFichiers: TFileSaveDialog;
    procedure ListViewCustomDrawSubItem(Sender: TCustomListView;
      Item: TListItem; SubItem: Integer; State: TCustomDrawState;
      var DefaultDraw: Boolean);
    procedure ListViewDblClick(Sender: TObject);
    procedure btnCollerClick(Sender: TObject);
    procedure btnDeleteFichierClick(Sender: TObject);
    procedure btnInsererFichierClick(Sender: TObject);
    procedure btnLargeIconsClick(Sender: TObject);
    procedure btnSaveAsClick(Sender: TObject);
    procedure ChangeCacheNotifyChangeNotify(Sender: TObject; Dir: string;
      Actions: TJvChangeActions);
    procedure ListViewKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListViewKeyPress(Sender: TObject; var Key: Char);
    procedure PlancheDropFileTargetDrop(Sender: TObject;
      ShiftState: TShiftState; APoint: TPoint; var Effect: Integer);
  private
    { Déclarations privées }
    procedure OnGetStream(Sender: TFileContentsStreamOnDemandClipboardFormat; Index: integer; out AStream: IStream);
    procedure SauveCacheDocuments (ADir : string; AInfo : TCustCtnHecLoc50);
    procedure ChargeFichiers(aFileList : TStrings); overload;
    procedure ChargeFichiers(aFileList : TUnicodeStrings); overload;
    procedure SauveFichiers(aFilePath : string; aFileList : TStrings); overload;
    procedure RefreshListView;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
    procedure ShowFiles;
  end;

implementation

{$R *.dfm}
uses
  Clipbrd,CtnSysTools,ShellApi,CommCtrl,ObjetsStatutLib,
  jclShell,JclFileUtils,JvJCLUtils,uMadLogin,
  DragDropFormats, ControlTools,
  Constantes,UMAP,Informations;

constructor TframeFileView.Create (AOwner : TComponent);
begin
  inherited Create (aOwner);
end;

destructor TframeFileView.Destroy;
begin
  DropEmptySource.FlushClipboard;
  inherited Destroy;
end;

procedure TframeFileView.ShowFiles;
var
  FileInfo: TSHFileInfo;
  ImageListHandle: THandle;
  sDir : string;

begin
  inherited;
  sdir := ControlTools.GetDataPathName+'\cache';
  deletefiles(sDir,'*.*');

  (DataFormatAdapterSource.DataFormat as TVirtualFileStreamDataFormat).OnGetStream := OnGetStream;
  ImageListHandle := SHGetFileInfo('C:\',
                           0,
                           FileInfo,
                           SizeOf(FileInfo),
                           SHGFI_SYSICONINDEX or SHGFI_SMALLICON);
  SendMessage(ListView.Handle, LVM_SETIMAGELIST, LVSIL_SMALL, ImageListHandle);

  ImageListHandle := SHGetFileInfo('C:\',
                           0,
                           FileInfo,
                           SizeOf(FileInfo),
                           SHGFI_SYSICONINDEX or SHGFI_LARGEICON);

  SendMessage(ListView.Handle, LVM_SETIMAGELIST, LVSIL_NORMAL, ImageListHandle);

  RefreshListView;
end;

procedure TframeFileView.OnGetStream(Sender: TFileContentsStreamOnDemandClipboardFormat; Index: integer; out AStream: IStream);
var
  i: integer;
  SelIndex: integer;
  Found: boolean;
  o : TCustCtnInfoHecDocument;

begin
  // This event handler is called by TFileContentsStreamOnDemandClipboardFormat
  // when the drop target requests data from the drop source (that's us).
  try
    AStream := nil;
    // Find the listview item which corresponds to the requested data item.
    SelIndex := 0;
    Found := False;
    for i := 0 to ListView.Items.Count-1 do
      if (ListView.Items[i].Selected) then
      begin
        if (SelIndex = Index) then
        begin
          // Get the data stored in the listview item and...
          o := MFichier.ObjectItems[i] as TCustCtnInfoHecDocument;
          o.Document.load;
          Found := True;
          break;
        end;
        inc(SelIndex);
      end;
    if (not Found) then
      exit;

    (*
    ** Stream.Position must be equal to Stream.Size or the Windows clipboard
    ** will fail to read from the stream. This requirement is completely
    ** undocumented.
    *)
    // Stream.Position := 0;

    // ...and return the stream back to the target as an IStream. Note that the
    // target is responsible for deleting the stream (via reference counting).
    o.Document.Doc.Position := o.Document.Doc.Size;
    AStream := TFixedStreamAdapter.Create(o.Document.DOC.Memory, soOwned);
  except
    raise;
  end;
end;

procedure TframeFileView.btnCollerClick(Sender: TObject);
begin
  PasteFromClipboard;
end;

procedure TframeFileView.btnDeleteFichierClick(Sender: TObject);
var
  i : integer;

begin
  inherited;
  if not btnDeleteFichier.Enabled then exit;

//
  for i := ListView.items.Count - 1 downto 0 do
  begin
    if listView.Items[i].Selected then
       MFichier.Suppress( mFichier.ObjectItems[i]);
  end;
  RefreshListView;
end;

procedure TframeFileView.btnInsererFichierClick(Sender: TObject);
begin
  if not btnInsererFichier.Enabled then exit;
// Ajout de fichiers

  if dlgChargeFichiers.Execute then
     begin
       ChargeFichiers(dlgChargefichiers.Files);
       RefreshListView;
     end;

end;

procedure TframeFileView.btnLargeIconsClick(Sender: TObject);
begin
  ListView.ViewStyle := TViewStyle((Sender as TComponent).Tag);

end;

procedure TframeFileView.btnSaveAsClick(Sender: TObject);
var
  i : integer;

begin
  inherited;
(*
  for i := 0 to ListView.Items.Count-1 do
    if (ListView.Items[i].Selected) then
        dlgSauveFichiers.Files.Add(ListView.Items[i].caption);

  if dlgSauveFichiers.Execute then
     SauveFichiers(dlgSauveFichiers.InitialDir,dlgSauvefichiers.Files);
*)
  if dlgChoixDestination.Execute then
     SauveFichiers(dlgChoixDestination.Directory,nil);


end;

procedure tframeFileView.RefreshListView;
begin

  MFICHIER.AsListItems (listView);
  EnableControls([btnSaveAs],ListView.Items.Count<>0);
  EnableControls([btnDeleteFichier],(ListView.Items.Count<>0) and (btnInsererFichier.Enabled));
end;

procedure TframeFileView.SauveFichiers(aFilePath : string; aFileList : TStrings);
var
  i : integer;
  s : string;
  o : TCustCtnInfoHecDocument;
  OldCursor : TCursor;

begin
  OldCursor := Screen.Cursor;
  try
    for i := 0 to ListView.Items.Count-1 do
      if (ListView.Items[i].Selected) then
      begin
        o := MFichier.ObjectItems[i] as TCustCtnInfoHecDocument;
        o.Document.SaveToFile(afilePath+'\'+o.DisplayName);
        Application.ProcessMessages;
      end;

  finally
    Screen.Cursor := OldCursor;
  end;
end;

procedure TframeFileView.ChargeFichiers(aFileList : TStrings);
var
  i : integer;
  s : string;
  o : TCustCtnInfoHecDocument;
  OldCursor : TCursor;

begin
  OldCursor := Screen.Cursor;
  try
    for i := 0  to  aFileList.Count - 1 do
    begin
      s := aFileList [i];
      mFichier.AddFile(s);
      o := mFichier.LastObjectItems as TCustCtnInfoHecDocument;
      o.IdAuteur := MadLogin.IdUtilisateur;
      o.Document.IdAuteur := o.idauteur;
      o.Modified := false;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := OldCursor;
  end;
end;

procedure TframeFileView.ChangeCacheNotifyChangeNotify(Sender: TObject; Dir: string; Actions: TJvChangeActions);
begin
  ChangeCacheNotify.Active := false;
//  ShowMessage('Image modifiée');
  SauveCacheDocuments (ChangeCacheNotify.Notifications[0].Directory,nil);
  ChangeCacheNotify.Active := true;

end;

procedure TframeFileView.SauveCacheDocuments (ADir : string; AInfo : TCustCtnHecLoc50);
var
  i : integer;
  l : TStringList;
  s,s2 : string;
  desc : TCtnInfoHecDocument;
  doc : TCtnHECDocument;
  d1,D2 : TFileTime;

begin
  l := TStringList.Create;
  desc := TCtnInfoHecDocument.CreateWithDataset(self);
  doc := TCtnHecDocument.CreateWithDataset(self);
  try
    ReadFolder(ADir, '*.ctn',l);
    for i := 0 to L.Count - 1 do
    begin
      s := l[i];

      s := Adir+'\'+s;
      desc.LoadFromFile(s);
      s2 := changefileext(s,desc.TYPEDOC);

      d1 := GetFileLastWrite (s);
      d2 := GetFileLastWrite (s2);
      if d2.dwHighDateTime <=d1.dwHighDateTime then
         continue;

      if confirme(('Voulez-vous enregistrer les modifications du document : ')+' '+desc.DisplayName) then
         begin
           doc.IDENTOBJ := desc.IDENTOBJ;
           doc.IDOBJLOC := desc.IDOBJLOC;
           doc.IDOBJ := desc.IDOBJ;

           doc.Load;
           doc.LoadFromFile(s);
           doc.DATEMODIFICATION := today;
           doc.Modified := true;
           doc.Store;
         end;
    end;
  finally
//    deletefiles(ADir,'*.*');
    l.free;
    desc.free;
    doc.Free;
  end;
end;

procedure TframeFileView.ChargeFichiers(aFileList : TUnicodeStrings);
var
  i : integer;
  s : string;
  o : TCustCtnInfoHecDocument;
  OldCursor : TCursor;

begin
  OldCursor := Screen.Cursor;
  try
    for i := 0  to  aFileList.Count - 1 do
    begin
      s := aFileList [i];
      mFichier.AddFile(s);
      o := mFichier.LastObjectItems as TCustCtnInfoHecDocument;
      o.IdAuteur := MadLogin.IdUtilisateur;
      o.Document.IdAuteur := o.idauteur;
      o.Modified := false;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := OldCursor;
  end;
end;


procedure TframeFileView.ListViewCustomDrawSubItem(Sender: TCustomListView;
  Item: TListItem; SubItem: Integer; State: TCustomDrawState;
  var DefaultDraw: Boolean);
begin
  if SubItem = 0 then Exit;
  ListView.Canvas.Font.Color := GetSysColor(COLOR_WINDOWTEXT);

end;

procedure TframeFileView.ListViewDblClick(Sender: TObject);
var
  sdir : string;
  format :string;
  o : TCustCtnInfoHecDocument;
  s2 : string;

begin
  inherited;
// ouvrir le fichier
  sdir := ControlTools.GetDataPathName+'\cache';
  if not System.sysutils.ForceDirectories (sdir) then
     ChangeCacheNotify.Active := false;

  ChangeCacheNotify.Notifications[0].Directory := sdir;
  o := MFichier.ObjectItems[ListView.ItemIndex] as TCustCtnInfoHecDocument;
  Format := o.fileExtension;
  sdir := sdir+'\'+o.FileNameWithoutExtension+'_'+IntToStr(o.idobjloc)+Format;

  o.Document.SaveToFile(sdir);
  o.saveToFile(ChangeFileExt(sdir,'.ctn'));

  s2 := '';
  if ShellExecEx('"'+sdir+'"','"'+sdir+'"','',SW_SHOWNORMAL) then
//  if ShellExecEx('"'+sdir+'"','"'+sdir+'"','open',SW_SHOWNORMAL) then
//  if ShellExec(0,'','"'+sdir+'"','"'+sdir+'"','',SW_SHOWNORMAL) then
     ChangeCacheNotify.Active := true;

end;

procedure TframeFileView.ListViewKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_RETURN:
      ListViewDblClick(Sender);
//    VK_BACK: btnBackClick(Sender);
    vk_delete :
      btnDeleteFichierClick(Sender);

    vk_insert :
    btnInsererFichierClick(Sender);
  end;
end;

procedure TframeFileView.ListViewKeyPress(Sender: TObject; var Key: Char);
begin
  case (Char(Key)) of
    ^V : PasteFromClipboard;
//    ^X : CutToClipBoard;
//    ^C : CopyToClipBoard;
  end;

end;

procedure TframeFileView.PasteFromClipboard;
begin
  PlancheDropFileTarget.PasteFromClipboard;
  if PlancheDropFileTarget.Files.Count <> 0 then
     begin

     end
   else
  if ClipBoard.AsText <> '' then
     begin
     end;

end;

procedure TframeFileView.PlancheDropFileTargetDrop(Sender: TObject;
  ShiftState: TShiftState; APoint: TPoint; var Effect: Integer);
var
  OldCursor : TCursor;

begin
  inherited;
  Application.ProcessMessages;
  OldCursor := Screen.Cursor;
  try
    ChargeFichiers(PlancheDropFileTarget.Files);
    RefreshListView;
  finally
    Screen.Cursor := OldCursor;
  end;

end;

procedure TframeFileView.WMCopy(var Message: TWMCopy);
begin

end;

procedure TframeFileView.WMCut(var Message: TWMCut);
begin

end;

procedure TframeFileView.WMPaste(var Message: TWMPaste);
begin
  PasteFromClipboard;
end;

procedure TframeFileView.CopyToClipboard;
begin

end;

procedure TframeFileView.CutToClipboard;
begin

end;

end.
