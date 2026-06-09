{ 27/04/2010 20:07:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/10/2007 16:08:39 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 28/02/2006 17:16:05 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 08/04/2005 14:48:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UModalEditeur;

interface   

uses
  Winprocs, wintypes, Messages, SysUtils, Classes, Graphics, Controls,
  Forms, Dialogs,Umessages,
  WPTbar, WPPanel, ExtCtrls, StdCtrls, WPUtil, Buttons, Menus, WPColSel, 
  WPOBJ_Image, WPActnStr,
  WPTblDlg, WPSymDlg, WPTabdlg, WPPrvFrm, WpPagPrp, WpParBrd, WpParPrp,
  WPRTEDefs, WPCTRMemo, WPCTRRich, Wpdbrich, ComCtrls, ToolWin, Wizard,
  WPRuler,  
  Wpspdlg1, DBCtrls, WPBltDlg, Db, HeCtn, CtnHecMes50Lib,informations, IniManager;

type
  TEditeurModal = class(TForm)
    WPRuler1: TWPRuler;
    WPVertRuler1: TWPVertRuler;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Open1: TMenuItem;
    Save1: TMenuItem;
    N1: TMenuItem;
    Close1: TMenuItem;
    SaveAs1: TMenuItem;
    Edit1: TMenuItem;
    Undo1: TMenuItem;
    N2: TMenuItem;
    Cut1: TMenuItem;
    Copy1: TMenuItem;
    Paste1: TMenuItem;
    Delete1: TMenuItem;
    SelectAll1: TMenuItem;
    HideSelection1: TMenuItem;
    View1: TMenuItem;
    SwitchResMode: TMenuItem;
    Info1: TMenuItem;
    HowWPTools2works1: TMenuItem;
    WPParagraphPropDlg1: TWPParagraphPropDlg;
    Insert1: TMenuItem;
    Object1: TMenuItem;
    Format1: TMenuItem;
    Paragraph1: TMenuItem;
    OpenDialog1: TOpenDialog;
    WPParagraphBorderDlg1: TWPParagraphBorderDlg;
    Borders1: TMenuItem;
    WPPagePropDlg1: TWPPagePropDlg;
    PageLayout1: TMenuItem;
    N3: TMenuItem;
    PrinterSetup1: TMenuItem;
    Print1: TMenuItem;
    PrintDialog: TMenuItem;
    Preview1: TMenuItem;
    WPPreviewDlg1: TWPPreviewDlg;
    WordWrap1: TMenuItem;
    Gridlines1: TMenuItem;
    Editmode1: TMenuItem;
    Bodytext1: TMenuItem;
    Headertext1: TMenuItem;
    FooterText1: TMenuItem;
    WPToolPanel1: TWPToolPanel;
    WPToolButton1: TWPToolButton;
    WPToolButton3: TWPToolButton;
    WPToolButton4: TWPToolButton;
    WPToolButton5: TWPToolButton;
    WPToolButton6: TWPToolButton;
    WPToolButton7: TWPToolButton;
    WPToolButton8: TWPToolButton;
    WPToolButton9: TWPToolButton;
    WPValueEdit1: TWPValueEdit;
    WPToolBar1: TWPToolBar;
    UndoEnabled1: TMenuItem;
    MarkTextasBookmark1: TMenuItem;
    Markasprotectedtext1: TMenuItem;
    N5: TMenuItem;
    NoIndent1: TMenuItem;
    Indent11: TMenuItem;
    IndentStyle21: TMenuItem;
    HeaderOP: TMenuItem;
    Edit2: TMenuItem;
    Save2: TMenuItem;
    Load1: TMenuItem;
    FooterOP: TMenuItem;
    Edit3: TMenuItem;
    Save3: TMenuItem;
    Load2: TMenuItem;
    N6: TMenuItem;
    SaveDialog1: TSaveDialog;
    New1: TMenuItem;
    InsertFile1: TMenuItem;
    Panel1: TPanel;
    ScrollBar1: TScrollBar;
    PrintHeaderFooterMenu1: TMenuItem;
    Never1: TMenuItem;
    OnAllPages1: TMenuItem;
    Notonfirstpage1: TMenuItem;
    Fieldobject1: TMenuItem;
    OpenDialog2: TOpenDialog;
    PopupMenu1: TPopupMenu;
    sxcyxcyx1: TMenuItem;
    WPTabDlg1: TWPTabDlg;
    Tabstops1: TMenuItem;
    WPSymbolDlg1: TWPSymbolDlg;
    Symbol1: TMenuItem;
    WPTableDlg1: TWPTableDlg;
    WPBulletDlg1: TWPBulletDlg;
    Table2: TMenuItem;
    Bullets1: TMenuItem;
    LangaugeoftheDialogs1: TMenuItem;
    English1: TMenuItem;
    German1: TMenuItem;
    Dutch1: TMenuItem;
    Font1: TMenuItem;
    FontDialog1: TFontDialog;
    Printpagerange1: TMenuItem;
    French1: TMenuItem;
    Portugese1: TMenuItem;
    onlyonfirstpage1: TMenuItem;
    Tabulation1: TMenuItem;
    Fermerlapage1: TMenuItem;
    Panel2: TPanel;
    Wizard1: TWizard;
    ToolBar1: TToolBar;
    No: TToolButton;
    BarreTitre: TLabel;
    WPRichText: TDBWPRichText;
    MES: TCtnHECMES50;
    SetMES: TCtnDataSet;
    SMES: TDataSource;
    Ok: TToolButton;
    WPToolButton12: TWPToolButton;
    IniManager: TIniManager;
    WPToolButton2: TWPToolButton;
    procedure WPValueEdit1Change(Sender: TObject);
    procedure Open1Click(Sender: TObject);
    procedure Save1Click(Sender: TObject);
    procedure SaveAs1Click(Sender: TObject);
    procedure Close1Click(Sender: TObject);
    procedure Cut1Click(Sender: TObject);
    procedure Copy1Click(Sender: TObject);
    procedure Paste1Click(Sender: TObject);
    procedure Delete1Click(Sender: TObject);
    procedure SelectAll1Click(Sender: TObject);
    procedure HideSelection1Click(Sender: TObject);
    procedure Undo1Click(Sender: TObject);
    procedure SwitchResModeClick(Sender: TObject);
    procedure WPRuler1Click(Sender: TObject);
    procedure Paragraph1Click(Sender: TObject);
    procedure Object1Click(Sender: TObject);
    procedure Borders1Click(Sender: TObject);
    procedure PageLayout1Click(Sender: TObject);
    procedure Preview1Click(Sender: TObject);
    procedure PrinterSetup1Click(Sender: TObject);
    procedure Print1Click(Sender: TObject);
    procedure WPRichTextSetGaugeValue(Sender: TObject; Value: Integer);
    procedure WPRichTextTextObjectCheckProperties(Sender: TObject; var CallAgain: Boolean);
    procedure WPRichTextUNDOKindChanged(Sender: TObject; kind: TWPUndoKind);
    procedure WordWrap1Click(Sender: TObject);
    procedure Gridlines1Click(Sender: TObject);
    procedure Bodytext1Click(Sender: TObject);
    procedure Headertext1Click(Sender: TObject);
    procedure FooterText1Click(Sender: TObject);
    procedure UndoEnabled1Click(Sender: TObject);
    procedure MarkTextasBookmark1Click(Sender: TObject);
    procedure WPRichTextMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Markasprotectedtext1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Header1Click(Sender: TObject);
    procedure Footer1Click(Sender: TObject);
    procedure IndentStyle21Click(Sender: TObject);
    procedure ExtraTextLoadSave(Sender: TObject);
    procedure WPRichTextWorkOnTextChanged(Sender: TObject);
    procedure New1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure InsertFile1Click(Sender: TObject);
    procedure Panel1Resize(Sender: TObject);
    procedure PrintDialogClick(Sender: TObject);
    procedure OnAllPages1Click(Sender: TObject);
    procedure Fieldobject1Click(Sender: TObject);
    function WPRichTextTextFieldGetText(Sender, Field: TObject; var done: Boolean): String;
    procedure WPRichText1TextFieldGetBounds(Sender, Field: TObject; var w, h: Integer);
    procedure Tabstops1Click(Sender: TObject);
    procedure Symbol1Click(Sender: TObject);
    procedure Table2Click(Sender: TObject);
    procedure Bullets1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure WPRichTextKeyPress(Sender: TObject; var Key: Char);
    procedure WPRichText1PrintFooter(Sender: TObject; prCanvas: TCanvas; x, y, w, h, PageNumber, LineNumber: Integer);
    procedure WPRichText1PrintHeader(Sender: TObject; prCanvas: TCanvas; x, y, w, h, PageNumber, LineNumber: Integer);
    procedure Font1Click(Sender: TObject);
    procedure Printpagerange1Click(Sender: TObject);
    procedure Tabulation1Click(Sender: TObject);
    procedure NoClick(Sender: TObject);
    procedure OkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    //ajt
  private
    function GetReadOnly : boolean;
    procedure SetReadonly (value : boolean);
  public
    ccc,ppp : Integer;
    atr : TAttr;
    AtrFont : string;
    property readOnly : boolean read GetReadOnly write setReadonly;
    procedure Store;
  end;


implementation

uses
  Constantes,ObjetsStatutLib,
  ExtrTxt, PRange,umap,UadetForm;

{$R *.DFM}

procedure TEditeurModal.WPValueEdit1Change(Sender: TObject);
begin
  WPRichText.Zooming := WPValueEdit1.Value;
end;

procedure TEditeurModal.Open1Click(Sender: TObject);
begin
//  WPRichText.Load;
end;

procedure TEditeurModal.Save1Click(Sender: TObject);
begin
   WPRichText.Save;
end;

procedure TEditeurModal.SaveAs1Click(Sender: TObject);
begin
  WPRichText.SaveAs;
end;

procedure TEditeurModal.Close1Click(Sender: TObject);
begin
   Close;
end;

procedure TEditeurModal.Cut1Click(Sender: TObject);
begin
  WPRichText.CutToClipboard;
end;

procedure TEditeurModal.Copy1Click(Sender: TObject);
begin
   WPRichText.CopyToClipboard;
end;

procedure TEditeurModal.Paste1Click(Sender: TObject);
begin
  WPRichText.PasteFromClipboard;
end;

procedure TEditeurModal.Delete1Click(Sender: TObject);
begin
   WPRichText.ClearSelection;
end;

procedure TEditeurModal.SelectAll1Click(Sender: TObject);
begin
  WPRichText.SelectAll;
end;

procedure TEditeurModal.HideSelection1Click(Sender: TObject);
begin
   WPRichText.HideSelection;
end;

procedure TEditeurModal.Undo1Click(Sender: TObject);
begin
  WPRichText.Undo;
end;

procedure TEditeurModal.SwitchResModeClick(Sender: TObject);
begin
   SwitchResMode.Checked := not SwitchResMode.Checked;
(*
   if SwitchResMode.Checked then
      WPRichText. ScreenResMode := rm1440 else WPRichText.ScreenResMode := rmNormal;
*)
end;

procedure TEditeurModal.WPRuler1Click(Sender: TObject);
begin
//   WPDisplayHint(WPH_RULER);
end;

procedure TEditeurModal.Paragraph1Click(Sender: TObject);
begin
    WPParagraphPropDlg1.Execute;
end;

procedure TEditeurModal.Object1Click(Sender: TObject);
var
  obj : TWPObject;
begin
  OpenDialog1.Filter := 'All Files|*.*';
  if OpenDialog1.Execute then
  begin
       { Dont forget to put the unit with the object definitions to
         the uses clause. Basic objects are defined in WPEmObj }
//       obj := WPRichText.TextObjects.LoadObjectFromFile( OpenDialog1.FileName,TRUE);
       if obj=nil then
           ShowMessage('No matching object found for' + #13 +
                         OpenDialog1.FileName )
       else with obj do
       begin
          WriteRTFMode := wobBoth;
         { WidthTW  := w;
          HeightTW := h;  }
          Font.Style := [];
          ParentColor := FALSE;
          ParentFont := FALSE;
          WPRichText.TextObjects.Insert(obj);
       end;
  end;
end;

procedure TEditeurModal.Borders1Click(Sender: TObject);
begin
   WPParagraphBorderDlg1.Execute;
end;

procedure TEditeurModal.PageLayout1Click(Sender: TObject);
begin
  WPPagePropDlg1.Execute;
end;

{ Prints Footer and Header text }
procedure TEditeurModal.Preview1Click(Sender: TObject);
begin
   WPPreviewDlg1.EditBox := WPRichText;
   WPPreviewDlg1.Execute;
end;

procedure TEditeurModal.PrinterSetup1Click(Sender: TObject);
begin
  WPRichText.PrinterSetup;
end;

procedure TEditeurModal.Print1Click(Sender: TObject);
begin
  WPRichText.Print;
end;

procedure TEditeurModal.WPRichTextSetGaugeValue(Sender: TObject; Value: Integer);
begin
//  WPAltStatusBar1.GaugeValue := Value;
end;

procedure TEditeurModal.WPRichTextTextObjectCheckProperties( Sender: TObject; var CallAgain: Boolean);
begin
  if Sender is TWPObject then
  begin
     { keep object loadable by other RTF reader }
     TWPObject(Sender).WriteRTFMode := wobBoth;
     { defined in WPObj:
       WPObjectWriteRTFMode = (wobOnlyStandard, wobOnlyRTF, wobBoth); }
  end;
end;

procedure TEditeurModal.WPRichTextUNDOKindChanged(Sender: TObject; kind: TWPUndoKind);
begin
  Undo1.Caption := 'Undo: ' + WPUndoString(kind);
  Undo1.Enabled := kind <> wputNone;
end;

procedure TEditeurModal.WordWrap1Click(Sender: TObject);
begin
  WPRichText.WordWrap := not WordWrap1.Checked;
  WordWrap1.Checked := WPRichText.WordWrap;
end;

procedure TEditeurModal.Gridlines1Click(Sender: TObject);
begin
  Gridlines1.Checked := not Gridlines1.Checked;
  if Gridlines1.Checked then
     WPRichText.ViewOptions :=
       WPRichText.ViewOptions + [wpShowGridlines] else
     WPRichText.ViewOptions :=
       WPRichText.ViewOptions - [wpShowGridlines];
end;

procedure TEditeurModal.Bodytext1Click(Sender: TObject);
begin
   WPRichText.WorkOnText := wpBody;
end;

procedure TEditeurModal.Headertext1Click(Sender: TObject);
begin
   WPRichText.WorkOnText := wpHeader;
end;

procedure TEditeurModal.FooterText1Click(Sender: TObject);
begin
   WPRichText.WorkOnText := wpFooter;
end;

procedure TEditeurModal.UndoEnabled1Click(Sender: TObject);
begin
  UndoEnabled1.Checked := not UndoEnabled1.Checked;
//  WPRichText.SuspendUndo( not UndoEnabled1.Checked );
end;

procedure TEditeurModal.MarkTextasBookmark1Click(Sender: TObject);
var
  pa : PTAttr;
  n  : Longint;
  s  : string;
begin
(*
  if WPRichText.SelLength=0 then
  begin
    ShowMessage('Please select some text');
    exit;
  end;
  pa := WPRichText.CPAttr;
  n := -1;
  if (afsBookmark in pa^.style) then
  begin
     n := pa^.tag;
     try
      s := WPRichText.BookmarkLabels[n];
     except
      n := -1;
     end;
  end else s := '';
  if InputQuery('Set Selected Text As Bookmark', 'Bookmark', s) then
  begin
         { Update Bookmark }
         if n>=0 then WPRichText.BookmarkLabels[n]:= s
         else  { Set new bookmark }
         if not WPRichText.SetSelectedTextAsBookmark(s) then
            ShowMessage('Conflict: Cannot set bookmark "'+ s);
  end;
  { FillBookmarks; }
*)
end;

procedure TEditeurModal.WPRichTextMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  pa : PTAttr;
begin
//  pa := WPRichText.GetAttrAtXY(x,y);
(*
  if afsBookmark in pa^.style then
    WPAltStatusBar1.SetString(stStatus, 'Bookmark :' + WPRichText.BookMarkLabels.Strings[pa^.tag])
  else if afsHyperlink in pa^.style then
    WPAltStatusBar1.SetString(stStatus, 'Hyperlink')
  else if afsIsInsertpoint in pa^.style then
    WPAltStatusBar1.SetString(stStatus, 'Insertpoint')
  else if afsAutomatic in pa^.style then
    WPAltStatusBar1.SetString(stStatus, 'Merged Text')
  else WPAltStatusBar1.SetString(stStatus,' ');
*)
end;


procedure TEditeurModal.Markasprotectedtext1Click(Sender: TObject);
begin
   WPRichText.CurrAttr.AddStyle( [afsProtected] );
end;

procedure TEditeurModal.FormCreate(Sender: TObject);
begin
  DefaultDecimalTabChar := widechar(DecimalSeparator);
//  GlobalLanguage	  := glFrench;
  GlobalValueUnit       := euCm;

  WPTools_LoadVCLStrings;     //WPTOOLS5
  WPTools_LoadActionStrings;
  WPRichText.Header.SetPageWH (KeepOldValue,KeepOldValue,KeepOldValue,KeepOldValue,
                           WPCentimeterToTwips(21),WPCentimeterToTwips(29.7));
end;

procedure TEditeurModal.FormResize(Sender: TObject);
begin
   try
    Wizard1.Align:=alClient;
    Wizard1.Width:=Wizard1.Parent.Width;
   finally

   end;
end;

procedure TEditeurModal.Header1Click(Sender: TObject);
begin
(*
   EdExtraText.Caption := 'Header';
   EdExtraText.ExtraEditor.FastCopyProperties( WPRichText );
   WPRichText.AssignHeaderTo( EdExtraText.ExtraEditor.RTFText );
   EdExtraText.ShowModal;
   WPRichText.FastCopyProperties( EdExtraText.ExtraEditor );
   WPRichText.AssignToHeader( EdExtraText.ExtraEditor.RTFText );
*)
end;

procedure TEditeurModal.Footer1Click(Sender: TObject);
begin
(*
   EdExtraText.Caption := 'Footer';
   EdExtraText.ExtraEditor.FastCopyProperties( WPRichText );
   WPRichText.AssignFooterTo( EdExtraText.ExtraEditor.RTFText );
   EdExtraText.ShowModal;
   WPRichText.FastCopyProperties( EdExtraText.ExtraEditor );
   WPRichText.AssignToFooter( EdExtraText.ExtraEditor.RTFText );
*)
end;

procedure TEditeurModal.ExtraTextLoadSave(Sender: TObject);
var
  s : TFileStream;
  t : Integer;
begin
(*
  t := (Sender as TMenuItem).Tag;
  if (t=1) or (t=3) then { saving }
  begin
     SaveDialog1.Filter := 'RTF Files|*.RTF';
     if SaveDialog1.Execute then
     begin
        s := TFileStream.Create( SaveDialog1.FileName, fmCreate	);
        try
          if t=1 then WPRichText.SaveHeaderToStream( s )
          else WPRichText.SaveFooterToStream( s );
        finally
          s.Free;
        end;
     end;
  end else { --- loading --- }
  begin
     OpenDialog1.Filter := 'RTF Files|*.RTF';
     if OpenDialog1.Execute then
     begin
        s := TFileStream.Create( OpenDialog1.FileName, fmOpenRead	);
        try
          if t=2 then WPRichText.LoadHeaderFromStream( s )
          else WPRichText.LoadFooterFromStream( s );
        finally
          s.Free;
        end;
     end;
  end;
*)
end;

procedure TEditeurModal.IndentStyle21Click(Sender: TObject);
var
  l,f,r : Longint;
begin
  case (Sender as TMenuItem).Tag of
   1 :  begin l := 360; r := 720; f := -360; end;
   2 :  begin l := 360; r := 720; f := 0; end;
   else begin l:=0; f :=0; r := 0; end;
  end;
  with WPRichText.CurrAttr do
  begin
      BeginUpdate;
      if (Sender as TMenuItem).Tag = 1 then
         AddStyle( [afsBold] ) else DeleteStyle( [afsBold] );
      IndentLeft := l;
      IndentFirst := f;
      IndentRight := r;
      EndUpdate;
  end;
end;

procedure TEditeurModal.WPRichTextWorkOnTextChanged(Sender: TObject);
begin
    HeaderOP.Enabled :=  WPRichText.WorkOnText = wpBody;
    FooterOP.Enabled :=  WPRichText.WorkOnText = wpBody;
end;

procedure TEditeurModal.New1Click(Sender: TObject);
begin
   if WPRichText.CanClose then WPRichText.Clear;
end;

procedure TEditeurModal.InsertFile1Click(Sender: TObject);
begin
  WPRichText.Insert;
end;

procedure TEditeurModal.Panel1Resize(Sender: TObject);
begin
  ScrollBar1.Left := Panel1.Width - ScrollBar1.Width - 2;
//  WPAltStatusBar1.Align := alNone;
//  WPAltStatusBar1.Width := ScrollBar1.Left - 4;
end;

procedure TEditeurModal.PrintDialogClick(Sender: TObject);
begin
  WPRichText.PrintDialog;
end;

procedure TEditeurModal.OnAllPages1Click(Sender: TObject);
begin
  Never1.Checked := FALSE;
  OnAllPages1.Checked := FALSE;
  Notonfirstpage1.Checked := FALSE;
  onlyonfirstpage1.Checked := FALSE;
  case (Sender as TMenuItem).Tag of
    0 : WPRichText.PrintParameter.PrintHeaderFooter := wprNever;
    1 : WPRichText.PrintParameter.PrintHeaderFooter := wprOnAllPages;
    2 : WPRichText.PrintParameter.PrintHeaderFooter := wprNotOnFirstPage;
    3 : WPRichText.PrintParameter.PrintHeaderFooter := wprOnlyOnFirstPage;
  end;
  (Sender as TMenuItem).Checked := TRUE;
end;

{ Insert a field. You can fill it with Live using the
    OnTextFieldGetText   and
    OnTextFieldGetBounds event.
}

procedure TEditeurModal.Fieldobject1Click(Sender: TObject);
begin
 { MailMergeOpts.Visible := TRUE;
  Table1.Close;
  if OpenDialog2.Execute then
  begin
     Table1.DatabaseName := ExtractFilePath( OpenDialog2.FileName );
     Table1.TableName    := ExtractFileName( OpenDialog2.FileName );
     try Table1.Open; except; end;
  end;
  MailMergeOpts.Visible := Table1.Active;
  if Table1.Active then Table1.GetFieldNames(FieldSel.Items); }
end;

function TEditeurModal.WPRichTextTextFieldGetText(Sender, Field: TObject; var done: Boolean): String;
begin
  { Display <xxxx> only when WPFieldGetText returns '' }
 (* if ShowNames.Checked and (WPFieldGetText( (Field as TWPObjectField) )='') then
  begin
     Result := '<' + (Field as TWPObjectField).FieldName +'>';
     Done := TRUE;
     exit;
  end;

  { Display Data }
  if not Table1.Active then exit;
  f := Table1.FieldByName( (Field as TWPObjectField).FieldName );
  if f<>nil then
  begin
     done   := TRUE;
     Result := f.AsString;
  end;        *)
end;

{ It is not necessary to provide the width of the but it makes it possible
  to reserve space for longer contents }
procedure TEditeurModal.WPRichText1TextFieldGetBounds(Sender,
  Field: TObject; var w, h: Integer);
begin
  h := -1;   { Use default }
  w := -1; { 2880; { Standard width 2 inches }
  { Tip: if you select the mode 'underline' the whole box will be
    underlined }
end;

procedure TEditeurModal.FormShow(Sender: TObject);
var
  IdentObj : string;
  IdObjLoc : longint;

begin
 {  This is only necessary if the symbol NOAUTOWYSIWYG is
    defined in file WPINC.INC ---------------------------
    WPPrinterOpen;
    WPRichText.UsePrinterCanvas := TRUE;   }
  if FileExists(ParamStr(1)) then
    WPRichText.LoadFromFile( ParamStr(1));
    //
  BarreTitre.caption:=Caption;
    //

  IdentObj := Mes.Identobj;
  IdObjLoc := Mes.IdobjLoc;
  Mes.Load;
  MessageStatusBar (cSBAction, 'Affichage...');

  if not Mes.Loadresult then
     begin
       Mes.IdentObj := Identobj;
       Mes.IdObjLoc := IdobjLoc;
     end;
  WprichText.Align:=AlClient;
  WPrichText.Refresh;
  Refresh;
  wpRichText.SetFocus;
  MessageStatusBar (cSBAction, '');
end;

procedure TEditeurModal.Tabstops1Click(Sender: TObject);
begin
    WPTabDlg1.Execute;
end;

procedure TEditeurModal.Symbol1Click(Sender: TObject);
begin
    WPSymbolDlg1.Execute;
end;

procedure TEditeurModal.Table2Click(Sender: TObject);
begin
    WPTableDlg1.Execute;
end;

procedure TEditeurModal.Bullets1Click(Sender: TObject);
begin
   WPBulletDlg1.Execute;
end;

procedure TEditeurModal.FormCloseQuery(Sender: TObject;  var CanClose: Boolean);
begin
   CanClose := WPRichText.CanClose;
end;

procedure TEditeurModal.WPRichTextKeyPress(Sender: TObject; var Key: Char);
var
  r : Char;
begin
  with WPRichText, CurrAttr do
  begin
    r := #0;
    { #1 = Ctrl + A and so on }
    case Key of
       #2: if afsBold in Style then DeleteStyle([afsBold])
            else AddStyle([afsBold]);
       #21: if afsUnderline in Style then DeleteStyle([afsUnderline])
               else AddStyle([afsUnderline]);
    { ... }
        else r := Key;
    end;
    key := r;
  end;
end;

procedure TEditeurModal.WPRichText1PrintFooter(Sender: TObject;
  prCanvas: TCanvas; x, y, w, h, PageNumber, LineNumber: Integer);
begin
  {
  prCanvas.Rectangle( x,y,x+w,y+h );
  prCanvas.TextOut( x,y, IntToStr( PageNumber ));
  }
end;

procedure TEditeurModal.WPRichText1PrintHeader(Sender: TObject;
  prCanvas: TCanvas; x, y, w, h, PageNumber, LineNumber: Integer);
begin
  {
  prCanvas.Rectangle( x,y,x+w,y+h );
  prCanvas.TextOut( x,y, IntToStr( PageNumber ));
  }
end;

procedure TEditeurModal.Font1Click(Sender: TObject);
begin
  WPRichText.FontSelect;
end;

procedure TEditeurModal.Printpagerange1Click(Sender: TObject);
begin
  if PrintRangeForm.ShowModal = mrOK then
  begin
     WPRichText.PrintParameter.PageList := PrintRangeForm.Edit1.Text;
     WPRichText.PrintParameter.PageRange := wprPageList;   { uses WPPrint ! }
     WPRichText.Print;
     WPRichText.PrintParameter.PageRange := wprAllPages;
  end;
end;

procedure TEditeurModal.Tabulation1Click(Sender: TObject);
begin
  WPRichText.CurrAttr.Addtab (WPCentimetertoTwips(2),tkLeft);
  WPRichText.refresh;
end;

procedure TEditeurModal.NoClick(Sender: TObject);
begin
 if WpRichText.Modified then
    if MessageDlg(' Le texte a été modifié. Quitter sans sauver?',MtConfirmation,
       [MbYes,MbNo],0)<>Mryes then Exit;
 Close;
end;

procedure TEditeurModal.OkClick(Sender: TObject);
begin
  Store;
  close;
end;

procedure TEditeurModal.store;
begin
  if WpRichText.modified then Mes.Modified := true;
  Mes.Store;
end;

procedure TEditeurModal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SendMessage(Application.MainForm.handle,WM_RETOURRECEP,0,0);
end;

function TEditeurModal.GetReadOnly : boolean;
begin
  Result := self.WPRichText.ReadOnly;
end;

procedure TEditeurModal.SetReadonly (value : boolean);
begin
  wprichtext.ReadOnly := value;
end;

initialization
end.
