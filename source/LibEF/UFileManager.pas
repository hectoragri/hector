unit UFileManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  NLDocument, ActnList, ComCtrls, ToolWin, ImgList, StdCtrls, ExtCtrls;

type
  TFileManager = class(TForm)
    Panel1: TPanel;
    EditFileName: TEdit;
    fmActionList: TActionList;
    fmImageList: TImageList;
    fmToolBar: TToolBar;
    tbClose: TToolButton;
    tbNew: TToolButton;
    tbOpen: TToolButton;
    tbSave: TToolButton;
    fmactDocumentClose: TDocumentClose;
    fmactDocumentNew: TDocumentNew;
    fmactDocumentOpen: TDocumentOpen;
    fmactDocumentSave: TDocumentSave;
    fmactDocumentSaveAs: TDocumentSaveAs;
    tbSaveAS: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    Document: TNLDocument;
    RichEdit: TRichEdit;
    Procedure Initialisation(Sender: TObject);
    procedure fmactDocumentNewExecute(Sender: TObject);
    procedure DocumentOpening(Sender: TObject; const AFileName: String;
      var IsOpened: Boolean);
    procedure DocumentSaving(Sender: TObject; const AFileName: String;
      var IsSaved: Boolean);
    procedure RichEditChange(Sender: TObject);
    procedure DocumentNewFileName(Sender: TObject);
    procedure fmactDocumentSaveAsExecute(Sender: TObject);
    procedure DocumentClosing(Sender: TObject; var CanClose: Boolean);
    procedure DocumentSave(Sender: TObject);
  private
    { Déclarations privées }
    FModified : Boolean;
    Function GetModified : Boolean;
  public
    { Déclarations publiques }
    FileName : String;
    FileContent : String;
    Property Modified : boolean read GetModified;
  end;

const
  EmptyFileName  = 'sansnom.xml';
var
  FileManager: TFileManager;

implementation
{$R *.DFM}

Uses consts;

Procedure TFileManager.Initialisation(Sender: TObject);
begin
   // Valeurs par default
   FModified := False;
   FileName := '';
   FileContent := '';

   // Apparence de la toolbar par default
   fmToolBar.Enabled := True;
   tbOpen.Enabled := True;
   tbSave.Enabled := False;
   tbSaveAs.Enabled := False;
   tbClose.Enabled := False;
end;

  { private }

Function TFileManager.GetModified : Boolean;
begin
  Result := Fmodified;
end;


procedure TFileManager.fmactDocumentNewExecute(Sender: TObject);
begin
  Document.New;
  Document.FileName := EmptyFileName;
  Document.Modified:=true;
end;

procedure TFileManager.DocumentOpening(Sender: TObject;
  const AFileName: String; var IsOpened: Boolean);
begin
  if Document.IsNew then
    begin
      // here goes code for creating a new document
      RichEdit.Lines.Clear;
      Document.Modified:=true;
    end
  else
    begin
      RichEdit.lines.LoadFromFile(AFileName);
      EditFileName.Text := AFileName;
    end;
end;

procedure TFileManager.DocumentSaving(Sender: TObject;
  const AFileName: String; var IsSaved: Boolean);
begin
  RichEdit.Lines.SaveToFile(AFileName);
  // signal that the document has been saved
  IsSaved:=true;
end;

procedure TFileManager.RichEditChange(Sender: TObject);
begin
  Document.Modified:=true;
end;

procedure TFileManager.DocumentNewFileName(Sender: TObject);
begin
  // mise à jour affichage nom document
  EditFilename.Text := Document.FileName;
end;

procedure TFileManager.fmactDocumentSaveAsExecute(Sender: TObject);
begin
  // affiche les propriétés du fichier
  Document.Save(True);
end;

procedure TFileManager.DocumentClosing(Sender: TObject;
  var CanClose: Boolean);
begin
  EditFilename.Text := '';
  RichEdit.Lines.Clear;
end;

procedure TFileManager.DocumentSave(Sender: TObject);
begin
  Document.Save(False);
end;

end.
