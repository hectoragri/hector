{ 12/01/2016 22:17:37 (GMT+1:00) > [escriou3] checked in   }
unit UFrameRapport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, dbgridsVert,
  dbGridVertPlus, Vcl.ComCtrls, PageControlEx, Vcl.ToolWin, Vcl.StdCtrls,
  Vcl.ExtCtrls,
  CtnHecLoc50Lib,CtnHecRapportEssaiLib,WordImpl,
  uModalEditeur;


type
  TFrameRapport = class(TFrame)
    Bord: TPanel;
    Indic: TLabel;
    Commandes: TToolBar;
    btnInsererFichier: TToolButton;
    btnSaveAs: TToolButton;
    btnDeleteFichier: TToolButton;
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    GRRapport: TDBControlGridVert;
    TSRapport: TTabSheet;
    procedure PCChange(Sender: TObject);
    procedure btnOuvrirDansWordClick(Sender: TObject);
  private
    { Déclarations privées }
    LOC : TCtnHecLoc50;
    EditeurRapport : TEditeurModal;
    fRapportEnCours : TCustCtnHecRapportEssai;
    fMesLoaded : boolean;
    fWordObject : TWordObject;
    fWordChanged : boolean;
    fWordSaved : boolean;
    fWordFileName : string;
    fWordNewDoc : boolean;
    function EditeurRapportModified : boolean;
    procedure SetRapportEssai(const Value: TCustCtnHecRapportEssai);
    procedure ChargeRapport;
  public
    { Déclarations publiques }
  end;

implementation

{$R *.dfm}

uses
  heCtn,uMessages,ControlTools,UMAD, UMADLogin, UMADLoc,
  Constantes,ctnsystools,ObjetsStatutLib,
  jclFileUtils,JvJCLUtils,UMADREG;

function TFrameRapport.EditeurRapportModified : boolean;
begin
  Result := false;
  if EditeurRapport <> nil then
     if EditeurRapport.WpRichText.modified then
        Result := true;
end;

procedure TFrameRapport.ChargeRapport;
begin
  if EditeurRapport = nil then
     begin
       EditeurRapport := TEditeurModal.Create (self);
       with EditeurRapport do
       begin
         BorderStyle := BsNone;
         Align := AlClient;
         parent := TSRapport;
         Panel2.Visible := false;
         IniManager.Open;
//         IniManager.SetReadonly(skriv.Enabled);
         Visible := true;
         Show;
         Application.ProcessMessages;
       end;
     end;

   with EditeurRapport do
   begin
     if not fMesLoaded then
        begin
          Mes.Modified := false;
          Mes.IdentObj := Mad.RapEssai.IdentObj;
          Mes.IdObjLoc := Mad.RapEssai.IdObjLoc;
          if Mes.Modified then
             begin
               setMes.Active := false;
               Mes.Load;
               if Mes.Compressed then
                  Mes.Compressed := false;
               Mes.Modified := false;
              fMesLoaded := true;
             end;
        end;
   end;
end;

procedure TFrameRapport.PCChange(Sender: TObject);
var
  SaveCursor: TCursor;
  df : string;
begin
  inherited;
  if PC.ActivePage= TSRapport then
     begin
       ChargeRapport;
       with EditeurRapport do
       begin
         WPRichText.SetFocus;

         Mes.Compressed := false;
         SaveCursor := Screen.Cursor;
         MessageStatusBar (cSBAction, 'Affichage...');
         WpRichText.BeginUpdate;
         try
           setMes.Active := true;
           df := WPRichText.DataField;
           WPRichText.DataField := '';
           WPRichText.DataField := df;
         finally
           WpRichText.endUpdate;
           MessageStatusBar (cSBAction, '');
           Screen.Cursor := savecursor;
         end;
       end;
     end;

end;

procedure TFrameRapport.SetRapportEssai( const Value: TCustCtnHecRapportEssai);
var
  i : integer;

begin
  if value <> fRapportEnCours then
     begin
        fRapportEnCours := value;
       if value = nil then exit;
       i := mad.MRapEssai.ctnlist.indexofObject(value);
       if (grRapport.Datasource.DataSet.Recno <> i+1) then
          fMesLoaded := false;
       grRapport.Datasource.DataSet.Recno := i+1;
       PCChange(PC);
     end;
end;


procedure TFrameRapport.btnOuvrirDansWordClick(Sender: TObject);
var
  filetmp : TFileName;
  SaveCursor: TCursor;

begin
  inherited;
  if not Assigned(fWordObject) then
     begin
       fWordObject := TWordObject.Create(self);
       with fWordObject do
       begin
         Caption := 'Hector';
         Visible := True;
(*
         OnQuit := WordAppQuitDoc;
         OnDocumentChange := WordAppDocumentChange;
         OnNewDocument := WordDocNew;
         OnOpenDocument := WordDocOpen;
         OnBeforeCloseDocument := WordDocBeforeClose;
         OnBeforeSaveDocument := WordDocBeforeSave;
*)
       end;
     end;
  try
    ChargeRapport;
    fileTmp := mad.RapEssai.IDENTOBJ;
    FileTmp := PathGetTempPath+ChangeFileExt(filetmp,'.rtf');
    with EditeurRapport do
    begin
      Mes.Compressed := false;
      SaveCursor := Screen.Cursor;
      try
        Mes.Texte.SaveToFile(filetmp);
      finally
        Screen.Cursor := savecursor;
      end;
    end;
    fWordObject.OpenDoc(FileTmp);
    fWordObject.Caption :='Hector '+mad.RapEssai.NodeName;
    fWordChanged  := false;
    fWordSaved := false;
    fWordNewDoc := false;
  except
    if Assigned(fWordObject) then
       begin
         fWordObject.Free;
         fWordObject := nil;
       end;
  end;
end;


end.
