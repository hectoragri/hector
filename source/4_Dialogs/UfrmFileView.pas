{ 11/07/2011 22:04:59 (GMT+2:00) > [escriou2] checked in   }
unit UfrmFileView;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DragDropFile, JvSelectDirectory, JvDialogs, JvBaseDlg,
  JvProgressDialog, DropTarget, DragDrop, DropSource, DB, JvComponentBase,
  JvChangeNotify,ActiveX,
  CtnHecLoc50Lib,CtnHecDocumentLib, HeCtn,
  ImgList, ComCtrls, ToolWin;

type
  TframeFileView = class(TFrame)
    tbAffichage: TToolBar;
    ToolButton3: TToolButton;
    btnLargeIcons: TToolButton;
    btnSmallIcons: TToolButton;
    btnList: TToolButton;
    btnReport: TToolButton;
    ListView: TListView;
    ToolbarImages: TImageList;
    CtnList: TCtnObjectList;
    MFICHIER: TMasterCtnHECDOCument;
    Fichier: TCtnInfoHECDOCument;
    setDoc: TCtnDataSet;
    Document: TCtnHECDOCument;
    ChangeCacheNotify: TJvChangeNotify;
    DDoc: TDataSource;
    DropEmptySource: TDropEmptySource;
    DataFormatAdapterSource: TDataFormatAdapter;
    DropEmptyTarget: TDropEmptyTarget;
    DropDummy: TDropDummy;
    JvProgressDialog1: TJvProgressDialog;
    dlgChargeFichierS: TJvOpenDialog;
    dlgSauveFichiers_: TJvSaveDialog;
    dlgChoixDestination: TJvSelectDirectory;
    PlancheDropFileTarget: TDropFileTarget;
    dlgSauveFichiers: TFileSaveDialog;
    procedure ListViewCustomDrawSubItem(Sender: TCustomListView;
      Item: TListItem; SubItem: Integer; State: TCustomDrawState;
      var DefaultDraw: Boolean);
    procedure ListViewDblClick(Sender: TObject);
    procedure ListViewKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ChangeCacheNotifyNotifications0Change(Sender: TObject);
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
  protected
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
  public
    { Déclarations publiques }
  end;

implementation

{$R *.dfm}

uses
  Clipbrd,CtnSysTools,ShellApi,
  ObjetsStatutLib,
  CommCtrl,
  jclShell,JclFileUtils,JvJCLUtils,
  DragDropFormats;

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
//      o.IdAuteur := MadLoginHector.Param.IdUtilisateur;
      o.Document.IdAuteur := o.idauteur;
      o.Modified := false;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := OldCursor;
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
//      o.IdAuteur := MadLoginHector.Param.IdUtilisateur;
      o.Document.IdAuteur := o.idauteur;
      o.Modified := false;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := OldCursor;
  end;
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

procedure TframeFileView.RefreshListView;
begin
  MFICHIER.AsListItems (listView);
//  EnableControls([btnSaveAs,btnCopier],ListView.Items.Count<>0);
//  EnableControls([btnDeleteFichier,btnCouper],(ListView.Items.Count<>0) and (btnInsererFichier.Enabled));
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


procedure TframeFileView.ChangeCacheNotifyNotifications0Change(Sender: TObject);
begin
  ChangeCacheNotify.Active := false;
//  ShowMessage('Image modibeginfiée');
  SauveCacheDocuments (ChangeCacheNotify.Notifications[0].Directory,nil);
  ChangeCacheNotify.Active := true;
end;

procedure TframeFileView.CopyToClipboard;
begin

end;

procedure TframeFileView.CutToClipboard;
begin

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
    deletefiles(ADir,'*.*');
    l.free;
    desc.free;
    doc.Free;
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
  sdir := ExtractFileDir (Application.EXEname)+'\cache';
  if not sysutils.ForceDirectories (sdir) then

  ChangeCacheNotify.Active := false;
  ChangeCacheNotify.Notifications[0].Directory := sdir;
  o := MFichier.ObjectItems[ListView.ItemIndex] as TCustCtnInfoHecDocument;
  Format := o.fileExtension;
  sdir := sdir+'\'+o.FileNameWithoutExtension+'_'+IntToStr(o.idobjloc)+Format;

  o.Document.SaveToFile(sdir);
  o.saveToFile(ChangeFileExt(sdir,'.ctn'));

  s2 := '';
  if ShellExecEx('"'+sdir+'"','"'+sdir+'"','open',SW_SHOWNORMAL) then
     ChangeCacheNotify.Active := true;

end;

procedure TframeFileView.ListViewKeyUp(Sender: TObject; var Key: Word;  Shift: TShiftState);
begin
  case (Char(Key)) of
    ^V : PasteFromClipboard;
//    ^X : CutToClipBoard;
//    ^C : CopyToClipBoard;
  end;

end;

end.
