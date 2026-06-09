{ 24/08/2005 16:00:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UInfoModalEditeur;

interface   

uses
  Winprocs, wintypes, Messages, SysUtils, Classes, Graphics, Controls,
  uaForm,UADETInfo,Forms, Dialogs,Umessages,
  WPTbar, WPPanel, DB, HeCtn, CtnHecMes50Lib, WPBltDlg, WPTblDlg, WPSymDlg,
  WPTabdlg, Menus, WPPrvFrm, WpPagPrp, WpParBrd, WPUtil, WpParPrp,
  WPRTEDefs, WPCTRMemo, WPCTRRich, Wpdbrich, StdCtrls, Buttons, WPRuler,
  IniManager, ComCtrls, ToolWin, DBCtrls, Wizard,
  Constantes,ExtCtrls, WPColSel,
  WPOBJ_Image, { <--- don't forget this for picture support }
  Wpspdlg1, informations;

type
  TInfoEditeurModal = class(TADetInfo)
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
    WPRichText: TDBWPRichText;
    MES: TCtnHECMES50;
    SetMES: TCtnDataSet;
    SMES: TDataSource;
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
    procedure HowWPTools2works1Click(Sender: TObject);
    procedure WPRuler1Click(Sender: TObject);
    procedure Paragraph1Click(Sender: TObject);
    procedure Object1Click(Sender: TObject);
    procedure Borders1Click(Sender: TObject);
    procedure PageLayout1Click(Sender: TObject);
    procedure Preview1Click(Sender: TObject);
    procedure PrinterSetup1Click(Sender: TObject);
    procedure Print1Click(Sender: TObject);
    procedure WPRichTextSetGaugeValue(Sender: TObject; Value: Integer);
    procedure WPRichTextTextObjectCheckProperties(Sender: TObject;
      var CallAgain: Boolean);
    procedure WPRichTextUNDOKindChanged(Sender: TObject;
      kind: TWPUndoKind);
    procedure WordWrap1Click(Sender: TObject);
    procedure Gridlines1Click(Sender: TObject);
    procedure Bodytext1Click(Sender: TObject);
    procedure Headertext1Click(Sender: TObject);
    procedure FooterText1Click(Sender: TObject);
    procedure UndoEnabled1Click(Sender: TObject);
    procedure MarkTextasBookmark1Click(Sender: TObject);
    procedure WPRichTextMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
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
    function WPRichTextTextFieldGetText(Sender, Field: TObject;
      var done: Boolean): String;
    procedure WPRichText1TextFieldGetBounds(Sender, Field: TObject; var w,
      h: Integer);
    procedure Tabstops1Click(Sender: TObject);
    procedure Symbol1Click(Sender: TObject);
    procedure Table2Click(Sender: TObject);
    procedure Bullets1Click(Sender: TObject);
    procedure German1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure WPRichTextKeyPress(Sender: TObject; var Key: Char);
    procedure WPRichText1PrintFooter(Sender: TObject; prCanvas: TCanvas; x,
      y, w, h, PageNumber, LineNumber: Integer);
    procedure WPRichText1PrintHeader(Sender: TObject; prCanvas: TCanvas; x,
      y, w, h, PageNumber, LineNumber: Integer);
    procedure Font1Click(Sender: TObject);
    procedure Printpagerange1Click(Sender: TObject);
    procedure Tabulation1Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure VoirTexteClick(Sender: TObject);
  protected
       Procedure SetLectureSeule(Value:BOOLEAN); Override;
  public
    ccc,ppp : Integer;
    atr : TAttr;
    AtrFont : string;
  end;


implementation

uses ExtrTxt, PRange,umap;

{$R *.DFM}

procedure TInfoEditeurModal.WPValueEdit1Change(Sender: TObject);
begin
  WPRichText.Zooming := WPValueEdit1.Value;
end;

procedure TInfoEditeurModal.Open1Click(Sender: TObject);
begin
  WPRichText.Load;
end;

procedure TInfoEditeurModal.Save1Click(Sender: TObject);
begin
   WPRichText.Save;
end;

procedure TInfoEditeurModal.SaveAs1Click(Sender: TObject);
begin
  WPRichText.SaveAs;
end;

procedure TInfoEditeurModal.Close1Click(Sender: TObject);
begin
   Close;
end;

procedure TInfoEditeurModal.Cut1Click(Sender: TObject);
begin
  WPRichText.CutToClipboard;
end;

procedure TInfoEditeurModal.Copy1Click(Sender: TObject);
begin
   WPRichText.CopyToClipboard;
end;

procedure TInfoEditeurModal.Paste1Click(Sender: TObject);
begin
  WPRichText.PasteFromClipboard;
end;

procedure TInfoEditeurModal.Delete1Click(Sender: TObject);
begin
   WPRichText.ClearSelection;
end;

procedure TInfoEditeurModal.SelectAll1Click(Sender: TObject);
begin
  WPRichText.SelectAll;
end;

procedure TInfoEditeurModal.HideSelection1Click(Sender: TObject);
begin
   WPRichText.HideSelection;
end;

procedure TInfoEditeurModal.Undo1Click(Sender: TObject);
begin
  WPRichText.Undo;
end;

procedure TInfoEditeurModal.SwitchResModeClick(Sender: TObject);
begin
   SwitchResMode.Checked := not SwitchResMode.Checked;
(*
   if SwitchResMode.Checked then
      WPRichText.ScreenResMode := rm1440 else WPRichText.ScreenResMode := rmNormal;
*)
end;

procedure TInfoEditeurModal.HowWPTools2works1Click(Sender: TObject);
begin
//   WPDisplayHint(-1);
end;

procedure TInfoEditeurModal.WPRuler1Click(Sender: TObject);
begin
//   WPDisplayHint(WPH_RULER);
end;

procedure TInfoEditeurModal.Paragraph1Click(Sender: TObject);
begin
    WPParagraphPropDlg1.Execute;
end;

procedure TInfoEditeurModal.Object1Click(Sender: TObject);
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

procedure TInfoEditeurModal.Borders1Click(Sender: TObject);
begin
   WPParagraphBorderDlg1.Execute;
end;

procedure TInfoEditeurModal.PageLayout1Click(Sender: TObject);
begin
  WPPagePropDlg1.Execute;
end;

{ Prints Footer and Header text }
procedure TInfoEditeurModal.Preview1Click(Sender: TObject);
begin
   WPPreviewDlg1.EditBox := WPRichText;
   WPPreviewDlg1.Execute;
end;

procedure TInfoEditeurModal.PrinterSetup1Click(Sender: TObject);
begin
  WPRichText.PrinterSetup;
end;

procedure TInfoEditeurModal.Print1Click(Sender: TObject);
begin
  WPRichText.Print;
end;

procedure TInfoEditeurModal.WPRichTextSetGaugeValue(Sender: TObject;
  Value: Integer);
begin
//  WPAltStatusBar1.GaugeValue := Value;
end;

procedure TInfoEditeurModal.WPRichTextTextObjectCheckProperties(
  Sender: TObject; var CallAgain: Boolean);
begin
  if Sender is TWPObject then
  begin
     { keep object loadable by other RTF reader }
     TWPObject(Sender).WriteRTFMode := wobBoth;
     { defined in WPObj:
       WPObjectWriteRTFMode = (wobOnlyStandard, wobOnlyRTF, wobBoth); }
  end;
end;

procedure TInfoEditeurModal.WPRichTextUNDOKindChanged(Sender: TObject;
  kind: TWPUndoKind);
begin
  Undo1.Caption := 'Undo: ' + WPUndoString(kind);
  Undo1.Enabled := kind <> wputNone;
end;

procedure TInfoEditeurModal.WordWrap1Click(Sender: TObject);
begin
  WPRichText.WordWrap := not WordWrap1.Checked;
  WordWrap1.Checked := WPRichText.WordWrap;
end;

procedure TInfoEditeurModal.Gridlines1Click(Sender: TObject);
begin
  Gridlines1.Checked := not Gridlines1.Checked;
  if Gridlines1.Checked then
     WPRichText.ViewOptions :=
       WPRichText.ViewOptions + [wpShowGridlines] else
     WPRichText.ViewOptions :=
       WPRichText.ViewOptions - [wpShowGridlines];
end;

procedure TInfoEditeurModal.Bodytext1Click(Sender: TObject);
begin
   WPRichText.WorkOnText := wpBody;
end;

procedure TInfoEditeurModal.Headertext1Click(Sender: TObject);
begin
   WPRichText.WorkOnText := wpHeader;
end;

procedure TInfoEditeurModal.FooterText1Click(Sender: TObject);
begin
   WPRichText.WorkOnText := wpFooter;
end;    

procedure TInfoEditeurModal.UndoEnabled1Click(Sender: TObject);
begin
  UndoEnabled1.Checked := not UndoEnabled1.Checked;
//  WPRichText.SuspendUndo( not UndoEnabled1.Checked );
end;

procedure TInfoEditeurModal.MarkTextasBookmark1Click(Sender: TObject);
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

procedure TInfoEditeurModal.WPRichTextMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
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


procedure TInfoEditeurModal.Markasprotectedtext1Click(Sender: TObject);
begin
   WPRichText.CurrAttr.AddStyle( [afsProtected] );
end;

procedure TInfoEditeurModal.FormCreate(Sender: TObject);
begin
    inherited;
    DefaultDecimalTabChar := widechar(DecimalSeparator);
//    GlobalLanguage	  := glFrench;
    GlobalValueUnit       := euCm;
end;

procedure TInfoEditeurModal.Header1Click(Sender: TObject);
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

procedure TInfoEditeurModal.Footer1Click(Sender: TObject);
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

procedure TInfoEditeurModal.ExtraTextLoadSave(Sender: TObject);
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

procedure TInfoEditeurModal.IndentStyle21Click(Sender: TObject);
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

procedure TInfoEditeurModal.WPRichTextWorkOnTextChanged(Sender: TObject);
begin
    HeaderOP.Enabled :=  WPRichText.WorkOnText = wpBody;
    FooterOP.Enabled :=  WPRichText.WorkOnText = wpBody;
end;

procedure TInfoEditeurModal.New1Click(Sender: TObject);
begin
   if WPRichText.CanClose then WPRichText.Clear;
end;

procedure TInfoEditeurModal.InsertFile1Click(Sender: TObject);
begin
  WPRichText.Insert;
end;

procedure TInfoEditeurModal.Panel1Resize(Sender: TObject);
begin
(*
      ScrollBar1.Left := Panel1.Width - ScrollBar1.Width - 2;
      WPAltStatusBar1.Align := alNone;
      WPAltStatusBar1.Width := ScrollBar1.Left - 4;
*)
end;

procedure TInfoEditeurModal.PrintDialogClick(Sender: TObject);
begin
  WPRichText.PrintDialog;
end;

procedure TInfoEditeurModal.OnAllPages1Click(Sender: TObject);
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

procedure TInfoEditeurModal.Fieldobject1Click(Sender: TObject);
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

function TInfoEditeurModal.WPRichTextTextFieldGetText(Sender, Field: TObject;
  var done: Boolean): String;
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
procedure TInfoEditeurModal.WPRichText1TextFieldGetBounds(Sender,
  Field: TObject; var w, h: Integer);
begin
  h := -1;   { Use default }
  w := -1; { 2880; { Standard width 2 inches }
  { Tip: if you select the mode 'underline' the whole box will be
    underlined }
end;

procedure TInfoEditeurModal.FormShow(Sender: TObject);
begin
 {  This is only necessary if the symbol NOAUTOWYSIWYG is
    defined in file WPINC.INC ---------------------------
    WPPrinterOpen;
    WPRichText.UsePrinterCanvas := TRUE;   }
  inherited;//important pour ReadOnly
(*
  if FileExists (ParamStr(1)) then
     WPRichText.LoadFromFile( ParamStr(1));
*)
  MES.Load;
  WPRichText.Align := AlClient;
  WPRichText.Refresh;
  WPRichText.Modified := false;
  Refresh;
end;

procedure TInfoEditeurModal.Tabstops1Click(Sender: TObject);
begin
  WPTabDlg1.Execute;
end;

procedure TInfoEditeurModal.Symbol1Click(Sender: TObject);
begin
  WPSymbolDlg1.Execute;
end;

procedure TInfoEditeurModal.Table2Click(Sender: TObject);
begin
  WPTableDlg1.Execute;
end;

procedure TInfoEditeurModal.Bullets1Click(Sender: TObject);
begin
  WPBulletDlg1.Execute;
end;

procedure TInfoEditeurModal.German1Click(Sender: TObject);
begin
  English1.Checked := FALSE;
  German1.Checked := FALSE;
  Dutch1.Checked := FALSE;
  French1.Checked := FALSE;
  Portugese1.Checked := FALSE;
    DefaultDecimalTabChar := ',';
//    GlobalLanguage	  := glFrench;
    GlobalValueUnit       := euCm;

  TMenuItem(Sender).Checked := TRUE;
(*
  if German1.Checked then
  begin
    DefaultDecimalTabChar := ',';
    GlobalLanguage	  := glGerman;
    GlobalValueUnit       := euCM;
  end else if English1.Checked then
  begin
    DefaultDecimalTabChar := '.';
    GlobalLanguage	  := glEnglish;
    GlobalValueUnit       := euInch;
  end else if Dutch1.Checked then
  begin
    DefaultDecimalTabChar := ',';
    GlobalLanguage	  := glDutch;
    GlobalValueUnit       := euInch;
  end else if French1.Checked then
  begin
    DefaultDecimalTabChar := ',';
    GlobalLanguage	  := glFrench;
    GlobalValueUnit       := euCm;
  end else if Portugese1.Checked then
  begin
    DefaultDecimalTabChar := ',';
    GlobalLanguage	  := glBrPortuguese;
    GlobalValueUnit       := euInch;
  end;
*)
end;

procedure TInfoEditeurModal.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := WPRichText.CanClose;
end;

procedure TInfoEditeurModal.WPRichTextKeyPress(Sender: TObject; var Key: Char);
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

procedure TInfoEditeurModal.WPRichText1PrintFooter(Sender: TObject;
  prCanvas: TCanvas; x, y, w, h, PageNumber, LineNumber: Integer);
begin
  {
  prCanvas.Rectangle( x,y,x+w,y+h );
  prCanvas.TextOut( x,y, IntToStr( PageNumber ));
  }
end;

procedure TInfoEditeurModal.WPRichText1PrintHeader(Sender: TObject;
  prCanvas: TCanvas; x, y, w, h, PageNumber, LineNumber: Integer);
begin
  {
  prCanvas.Rectangle( x,y,x+w,y+h );
  prCanvas.TextOut( x,y, IntToStr( PageNumber ));
  }
end;

procedure TInfoEditeurModal.Font1Click(Sender: TObject);
begin
  WPRichText.FontSelect;
end;

procedure TInfoEditeurModal.Printpagerange1Click(Sender: TObject);
begin
  if PrintRangeForm.ShowModal = mrOK then
  begin
     WPRichText.PrintParameter.PageList := PrintRangeForm.Edit1.Text;
     WPRichText.PrintParameter.PageRange := wprPageList;   { uses WPPrint ! }
     WPRichText.Print;
     WPRichText.PrintParameter.PageRange := wprAllPages;
  end;
end;

procedure TInfoEditeurModal.Tabulation1Click(Sender: TObject);
begin
  WPRichText.CurrAttr.Addtab (WPCentimetertoTwips(2),tkLeft);
  WPRichText.refresh;
end;

procedure TInfoEditeurModal.ToolButton1Click(Sender: TObject);
begin
 IF WpRichText.modified then
 If MessageDlg(' Le texte a été modifié. Quitter sans sauver?',MtConfirmation,
 [MbYes,MbNo],0)<>Mryes then Exit;
 Close;
end;

procedure TInfoEditeurModal.ToolButton2Click(Sender: TObject);
begin
  IF WpRichText.modified then Mes.modified:=TRUE;
  MES.STORE;
  close;
end;

procedure TInfoEditeurModal.SetLectureSeule(Value: BOOLEAN);
begin
   Inherited;
   VoirTexte.Enabled:= Value;
  
end;

procedure TInfoEditeurModal.VoirTexteClick(Sender: TObject);
begin
   SendMessage(Application.MainForm.handle,WM_TODETFORM,WpHideInfoPlus,0);
   
end;

initialization
  RegisterInformationForm (IDInfoDescriptionMesures,TInfoEditeurModal,tfGrand,'MES',TCtnHecMES50);
  RegisterInformationForm (IDInfoDescriptionObjets,TInfoEditeurModal,tfGrand,'MES',TCtnHecMES50);
  RegisterinformationForm (IDInfoObservationsGenerales,TInfoediteurmodal,TfGrand,'MES',TCtnHecMes50);
end.
