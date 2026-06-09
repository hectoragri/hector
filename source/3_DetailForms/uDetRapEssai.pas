{ 13/01/2016 23:08:06 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 03/01/2016 23:06:02 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 27/09/2015 16:25:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 06/06/2012 20:29:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2008 12:35:04 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 20/11/2007 15:22:58 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit uDetRapEssai;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, PageControlEx, Grids,
  CtnHecLoc50Lib,CtnHecRapportEssaiLib,WordImpl,
  dbgridsVert, uModalEditeur,dbGridVertPlus;

type
  TdetRapEssai = class(TADetSimple)                          
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    TSRapport: TTabSheet;
    GRRapport: TDBControlGridVert;
    btnSuppr: TToolButton;
    btnAjoute: TToolButton;
    btnSauveRapport: TToolButton;
    btnOuvrirDansWord: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure btnAjouteClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure btnSupprClick(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
    procedure btnSauveRapportClick(Sender: TObject);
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
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
    procedure SetRapportEssai(const Value: TCustCtnHecRapportEssai);
    procedure ChargeRapport;
  public
    { Déclarations publiques }
    property RapportEnCours : TCustCtnHecRapportEssai write SetRapportEssai;
  end;


implementation

uses
  heCtn,uMessages,ControlTools,UMAD, UMADLogin, UMADLoc,
  Constantes,ctnsystools,ObjetsStatutLib,
  jclFileUtils,JvJCLUtils,UMADREG;

{$R *.dfm}

procedure TDetRapEssai.InterpreteMessage(WParam,Lparam:Longint);
var
  rap : TCustCtnHecRapportEssai;
  
begin
  case Wparam of
    WpUpdateNodeREG:
      begin
         if (Mad.MRapEssai.identobj <> madReg.Reg.identobj) then
            begin
              fMesLoaded := false;
              Mad.MRapEssai.identobj := madreg.reg.identobj;
              Mad.MRapEssai.load;
              if Mad.MRapEssai.CountElement = 0 then
                 begin
                   SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideRapportreg,0);
                   SendMessage(Application.mainForm.Handle,WM_showdetreg,0,0);
                 end
               else
                 begin
                   SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitRapportreg,0);
                   PCChange(PC);
                 end;
            end;
        EnableControls ([skriv], MadLogin.IdUtilisateur= Mad.RapEssai.IdAuteur);
      end;
    wpCloture :
      begin
         if Mad.Bib.Cloture then
            EnableControls ([skriv],false);
        EnableControls ([skriv], MadLogin.IdUtilisateur= Mad.RapEssai.IdAuteur);
      end;
    WpNoCloture :
      begin
         if not Mad.Bib.Cloture then
            EnableControls ([skriv],MadLogin.HaveRight(Mad.BIB.CodeRegion));
        EnableControls ([skriv], MadLogin.IdUtilisateur= Mad.RapEssai.IdAuteur);
      end;
    wpRefreshRapport :
      begin
        EnableControls ([skriv],MadLogin.HaveRight(Mad.BIB.CodeRegion));
        EnableControls ([skriv], MadLogin.IdUtilisateur= Mad.RapEssai.IdAuteur);
      end;
(*
    WpDetruitDispositif : //Code du msg de destruction du dispositif
       with Mad.Ess do
       begin //l'objet se charge en entier pour le suppress après
         Suppress;
         SendMessage(Application.MainForm.Handle,WM_UpdateTreeView,0,0);  // a quoi cela sert il ?
         SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideRapport,0);
         SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideProtocole,0);
       end;
*)

    WpChargeBlocDefEssai :  //Message systématique de toute façon
      begin
        Mad.Ess.IdentObj := Mad.Bib.IdentObj;

         if (Mad.MRapEssai.identobj <> mad.bib.identobj) then
            begin
              fMesLoaded := false;
              Mad.MRapEssai.identobj := mad.bib.identobj;
              Mad.MRapEssai.load;
              if Mad.MRapEssai.CountElement = 0 then
                 begin
                   SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideRapport,0);
                   SendMessage(Application.mainForm.Handle,WM_showdetbib,0,0);
                 end
               else
                 begin
                   SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitRapport,0);
                   PCChange(PC);
                 end;
            end;
      end;
  end;
end;

procedure TdetRapEssai.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := TSDescription;
  if Assigned(fWordObject) then
     begin
       fWordObject.Free;
       fWordObject := nil;
     end;
end;

function TdetRapEssai.EditeurRapportModified : boolean;
begin
  Result := false;
  if EditeurRapport <> nil then
     if EditeurRapport.WpRichText.modified then
        Result := true;
end;

procedure TdetRapEssai.ChargeRapport;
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
         IniManager.SetReadonly(skriv.Enabled);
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

procedure TdetRapEssai.PCChange(Sender: TObject);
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

procedure TdetRapEssai.OKClick(Sender: TObject);
var
  SaveCursor: TCursor;

begin
  inherited;
  PC.ActivePage := TSDescription;
  if EditeurRapport <> nil then
     begin
       if EditeurRapportModified then
          EditeurRapport.Mes.Modified := true;
       if EditeurRapport.Mes.Modified then
          begin
            with EditeurRapport do
            begin
              setMes.Active := false;
              try
                Mes.Compressed := true;
                Mes.Store;
              finally
              end;
          end;
       end;

       EditeurRapport.IniManager.SetReadonly(true);
     end;

  Mad.MRapEssai.Store;

  if Mad.mrapessai.CountElement = 0 then
     begin
       if ctnsystools.rightstr(mad.mrapessai.identobj,1) = '#' then
          begin
            SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideRapport,0);
            SendMessage(Application.mainForm.Handle,WM_showdetbib,0,0);
          end
        else
          begin
            SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideRapportreg,0);
            SendMessage(Application.mainForm.Handle,WM_showdetreg,0,0);
          end;
     end
   else
     begin
       if ctnsystools.rightstr(mad.mrapessai.identobj,1) = '#' then
          begin
            SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitRapport,longint(mad.RapEssai.NodeName));
          end
        else
          begin
            SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitRapportreg,longint(mad.RapEssai.NodeName));
          end;
     end;

end;

procedure TdetRapEssai.SetRapportEssai( const Value: TCustCtnHecRapportEssai);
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

procedure TdetRapEssai.btnAjouteClick(Sender: TObject);
begin
  inherited;
  sendmessage (Application.mainForm.handle,WM_ShowExpert,ExpertRAPP,ExpertRAPP);
end;

procedure TdetRapEssai.SkrivClick(Sender: TObject);
begin
  inherited;
  if EditeurRapport <> nil then
     EditeurRapport.IniManager.SetReadonly(false);

end;

procedure TdetRapEssai.NOClick(Sender: TObject);
begin
  inherited;
  if EditeurRapport <> nil then
     EditeurRapport.IniManager.SetReadonly(true);
end;

procedure TdetRapEssai.btnSupprClick(Sender: TObject);
begin
  inherited;
  if Confirme ('Voulez-vous supprimer le rapport courant ?') then
     begin
       PC.ActivePage := TSDescription;
// si proprietaire du rapport 

       grRapport.Datasource.DataSet.Delete;
       if EditeurRapport <> nil then
          EditeurRapport.Mes.modified := false;
       fmesLoaded := true;
     end;
end;

procedure TdetRapEssai.PCChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  if PC.ActivePage = TSDescription then
     begin
       AllowChange := Mad.MRapEssai.CountElement<> 0;
     end;
end;

procedure TdetRapEssai.btnSauveRapportClick(Sender: TObject);
var
  SaveCursor: TCursor;

begin
  inherited;
  ChargeRapport;
  with EditeurRapport do
  begin
    SaveDialog1.DefaultExt := '*.rtf';
    SaveDialog1.Filter := 'Fichier rtf|*.rtf';
    SaveDialog1.FileName := Mad.RapEssai.Titre+' '+Mad.RapEssai.IdentObj+'.rtf';
    if not SaveDialog1.Execute then exit;
    Application.ProcessMessages;
    if fMesLoaded then
       begin
         Mes.Compressed := false;
         SaveCursor := Screen.Cursor;
         try
           Mes.Texte.SaveToFile(EditeurRapport.SaveDialog1.FileName);
         finally
           Screen.Cursor := savecursor;
         end;
       end;
(*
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
              SaveCursor := Screen.Cursor;
              try
                Mes.Texte.SaveToFile(EditeurRapport.SaveDialog1.FileName);
              finally
                Screen.Cursor := savecursor;
                MessageStatusBar (cSBAction, '');
              end;
              Mes.Modified := false;
              fMesLoaded := true;
            end;
       end
     else
       begin
         Mes.Compressed := false;
         SaveCursor := Screen.Cursor;
         try
           Mes.Texte.SaveToFile(EditeurRapport.SaveDialog1.FileName);
         finally
           Screen.Cursor := savecursor;
         end;
       end;
*)
  end;

end;

procedure TdetRapEssai.btnOuvrirDansWordClick(Sender: TObject);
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
