{ 14/11/2016 23:29:23 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 01/11/2016 00:35:49 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 05/04/2016 18:16:28 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/03/2016 23:47:31 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/03/2016 23:03:20 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 27/02/2016 12:10:56 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/11/2015 14:07:11 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.58)  }
{ 07/11/2015 13:32:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 02/11/2015 22:41:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.14)  }
{ 31/10/2015 23:32:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 29/10/2015 23:28:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 13/01/2015 00:05:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 11/12/2014 23:23:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 26/10/2014 00:41:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.38)  }
{ 24/10/2014 00:12:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.50)  }
{ 21/10/2014 00:15:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.50)  }
{ 20/10/2014 18:48:57 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 17/06/2014 11:55:16 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 26/01/2014 21:21:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/08/2013 16:55:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 27/06/2012 23:00:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.192.168.103)  }
{ 31/01/2012 22:41:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 21/11/2010 20:43:23 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 01/11/2010 23:10:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 25/08/2010 18:40:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.33)  }
{ 22/08/2010 16:50:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/08/2010 20:46:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 12/06/2008 19:25:44 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 22/11/2007 17:34:42 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 08/11/2007 21:00:02 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 06/11/2007 19:38:14 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 16/11/2006 18:06:42 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit UDetREG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uAForm,UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,
  Buttons, Grids, DBGrids, dbGridPlus, Mask, DBDateTime, dbgridsVert,
  dbGridVertPlus, HeCtn, CtnHecIde50Lib,Umessages,
  ObjetsBlocDefEssai, Db, CtnListView,UmessagesDialogs,informations, Ctngrids,
  IniManager, CtnHecBib50Lib, CtnHecLis50lib,CtnHecRiv50Lib,
  JvDBControls,UModalEditeur,CtnHecLoc50Lib,
  PageControlEx, EnhListView, ExtListView, JvExDBGrids, JvDBGrid, OleCtrls,
  SHDocVw, JvExExtCtrls, JvNetscapeSplitter, JvDBUltimGrid, JvComponentBase,
  JvDBGridExport, UFrameFileView, uFrrameGoogleMap;

type
  TDetREG = class(TADetSimple)
    btnAgrandir: TToolButton;
    BibLocal: TCtnHECBIB50;
    SetBibLocal: TCtnDataSet;
    SBIBLOCAL: TDataSource;
    PC: TPageControlEx;
    TsDescription: TTabSheet;
    Panel2: TPanel;
    GR1: TDBControlGridVert;
    TsListeEssais: TTabSheet;
    Panel1: TPanel;
    GrListeEssais: TDBControlGrid;
    Panel10: TPanel;
    DBText2: TDBText;
    ToolBar1: TToolBar;
    Moins: TToolButton;
    Panel4: TPanel;
    PCDescription: TPageControlEx;
    TSParametres: TTabSheet;
    Parametres: TDBControlGridVert;
    Panel5: TPanel;
    Label1: TLabel;
    TSChxNiveaux: TTabSheet;
    tc: TTabControlEx;
    Panel6: TPanel;
    CheckNiv: TCtnListView;
    Panel9: TPanel;
    Label2: TLabel;
    TSchxRepetitions: TTabSheet;
    ChxRep: TCtnListView;
    Panel7: TPanel;
    Label3: TLabel;
    TSDonnees: TTabSheet;
    btnAjouterEssais: TToolButton;
    btnHaut: TToolButton;
    btnBas: TToolButton;
    btnAjouterEssaisProtocole: TToolButton;
    TSGoogleMap: TTabSheet;
    edtCommentaire: TDBRichEdit;
    Panel3: TPanel;
    spliCommentaire: TJvNetscapeSplitter;
    PanelChoixDonnees: TPanel;
    Panel11: TPanel;
    ChkDon: TCtnListView;
    SplitterValeursDonnee: TJvNetscapeSplitter;
    PCValeursDonnees: TPageControlEx;
    TSValeursDonnees: TTabSheet;
    TSDescriptionValeurDonnee: TTabSheet;
    GrilleValeursDonnees: TDBControlGrid;
    GRDescriptionValeurDonnee: TDBControlGridVert;
    tsFichiers: TTabSheet;
    tsExtractionDonnees: TTabSheet;
    ExportExcel: TJvDBGridExcelExport;
    grExtractionDonnees: TDBControlGrid;
    frameFichiers: TframeFileView;
    JPSplitter1: TJvNetscapeSplitter;
    tsObservations: TTabSheet;
    TSExtractionRegroupement: TTabSheet;
    grExtractionRegroupement: TDBControlGrid;
    btnExportSHP: TToolButton;
    frmGoogleMap: TframeGoogleMap;
    tbExtractDonnees: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    tbExtractRegroup: TToolBar;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure btnAgrandirClick(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure tcChange(Sender: TObject);
    procedure ChxRepExit(Sender: TObject);
    procedure ChkDonChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure ChkDonExit(Sender: TObject);
    procedure CheckNivExit(Sender: TObject);
    procedure btnAjouterEssaisClick(Sender: TObject);
    procedure ChkDonChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
    procedure btnAjouterEssaisProtocoleClick(Sender: TObject);
    procedure ChxRepChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
    procedure CheckNivChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
    procedure CheckNivChangeCheck(Sender: TObject; Item: TListItem;  Change: TItemChange);
    procedure ChkDonKeyPress(Sender: TObject; var Key: Char);
    procedure CheckNivKeyPress(Sender: TObject; var Key: Char);
    procedure ChxRepKeyPress(Sender: TObject; var Key: Char);
    procedure ChxRepChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure btnHautClick(Sender: TObject);
    procedure btnBasClick(Sender: TObject);
    procedure PCDescriptionChange(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
    procedure GrListeEssaisCloseUp(Sender: TObject; FieldName: string);
    procedure btnExportSHPClick(Sender: TObject);
    procedure frmGoogleMapbtnAddPointsClick(Sender: TObject);
  protected
    function getCanModify:Boolean;Override;
    procedure InterpreteMessage(WParam,Lparam:Longint);Override;
    procedure setLectureSeule(Value:boolean);Override;
    function GetLectureSeule : boolean; Override;
    function GetModified : boolean; override;
  private
    { Déclarations privées}
		EditeurObservation : TEditeurModal;
		LOC : TCtnHecLoc50;
    oldIdentObj : AnsiString;
    EssaiInterface : TCtnDefEssai;
    LisSelDon : TMasterCtnHECLIS50;
    RIV : TMasterCtnHECRIV50;
    procedure SyncToIDE (sender : TObject);
    procedure ChargeBlocDefEssai(CodeEssai:string);
//    function AccesPossible (NoD : integer) : boolean;
    procedure ChargeGoogleMap;
    procedure ChargeExtractionDonnees;
    procedure StoppeExtractionDonnees;
    procedure ChargeExtractionregroupement;
    procedure StoppeExtractionRegroupement;
    procedure LoadObservations;
    function EditeurObservationModified : boolean;
  public
    { Déclarations publiques}
  end;

implementation

{$R *.DFM}

uses
  Ctnsystools,Constantes,ObjetsStatutLib, UregDLG,UMadLogin,UMADREG, UMAP,
  CtnHecFac50Lib,CtnHecReg50Lib, CtnHecCar50Lib,
  CtnCommunesLib,CtnHecPar50Lib,
  UMAD,
  ControlTools,CtnHecRam50Lib,UMadLoc;


{ TDetREG }

 //******************************************************
 //    Charge l'objet et initialise ctrls
 //******************************************************

Procedure TDetreg.ChargeBlocDefEssai(CodeEssai:String);
Var
  IdeTmp : TCustCtnHecIde50;
  saveCursor : TCursor;

 procedure TabsFacteurs; //Onglets
 Var
  i:integer;
  f : TCustCtnHecFac50;

 begin
   if (EssaiInterface.NombreFacteursReels>=1) then
      begin
        tc.tabs.Clear;
        for i:=1 to EssaiInterface.NombreFacteursReels do
        begin
          f := EssaiInterface.description.Facteurs[i];
          if not f.FacteurDispositif then
             begin
               Tc.Tabs.Add(f.Nom);
               // initailise les liste de niveaux pour tous les facteurs
               f.InitSelOrdre (RIV);
             end;
        end;
        While tc.Tabs.count>EssaiInterface.nombreFacteursReels DO
          Tc.tabs.delete(0);
      end;
   Tc.TabIndex:=0;
 end;

begin
  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crHourGlass;
  if Trim (CodeEssai) = '' then
     begin
       CodeEssai := MADREG.SetIDE.fieldbyName('IDOBJESSAI').asString;
       if Trim(CodeEssai)='' then exit;
     end;

  IdeTmp := (MadREG.Lide.ObjectItems[MADREG.SetIde.recNo-1] as TCustCtnHecIDE50);

  if not assigned(IdeTmp.BDEF) Then
     begin
       //Objet déjà associé à un pointeur sur ide positionné à RecNo
       EssaiInterface := TCtnDefEssai.Create(ideTmp);
       EssaiInterface.CreateCtnLink := true;
       EssaiInterface.IdentObj:= CodeEssai;
       EssaiInterface.LoadAll;  //CAR,FAC,NIV etc
       MessageChargement;
       EssaiInterface.Donnees.load; //charge TYP:liste des descriptifs des variables
       EssaiInterface.ListeTravail.CreeDonneeCalculee(EssaiInterface.Donnees,false);
       IdeTmp.BDEF := EssaiInterface;

       MessageFin;
       LisSelDon := IdeTmp.SelectionDonnees;
       RIV := IdeTmp.SelectionNiveaux;
       EssaiInterface.ListeTravail.InitSelOrdre (LisSelDon);
     end
   else
     begin
       if EssaiInterface <> nil then
          if EssaiInterface.IdentObj = CodeEssai then exit;
       EssaiInterface := IdeTmp.BDEF;
       LisSelDon := IdeTmp.SelectionDonnees;
       RIV := IdeTmp.SelectionNiveaux;
     end;

  //Cas où l'objet existe déjà
  EssaiInterface.ListeTravail.AsListItems (ChkDon,true,true);
  {1°Listerépétitions}
  EssaiInterface.RepetitionAsListItems (ChxRep);
  ChxRep.RefreshSelection (EssaiInterface.ListeSelRepetitionReg [0]);

  {2° TabControl "Facteurs" dynamique et dim grille}
  TabsFacteurs; //Sousproc. ci dessus

  EssaiInterface.FactEnCours := 1;
  if EssaiInterface.Description.Facteurs[EssaiInterface.FactEnCours] <> nil then
     with EssaiInterface.Description.Facteurs[EssaiInterface.FactEnCours] DO
     begin
       ListeNiveaux.AsListItems (CheckNiv);
//       InitSelOrdre (RIV);
       CheckNiv.RefreshSelection (ListeNiveaux.NiveauxUtileRegroupeSel);
     end;

  LoadObservations;

  Mad.MRapEssai.identobj := MadReg.reg.identobj;
  Mad.MrapEssai.Modified := true;
  Mad.mrapessai.load;

  SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitRapportReg,0);
  finally
    Screen.Cursor := SaveCursor;
  end;
end;

function TDetReg.EditeurObservationModified : boolean;
begin
  Result := false;
  if EditeurObservation <> nil then
     if EditeurObservation.WpRichText.modified then Result := true;
end;

procedure TDetReg.LoadObservations;
var
  saveCursor : TCursor;

begin
  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crHourGlass;
  if EditeurObservation = nil then
     begin
  if PCDescription.ActivePage = TSObservations then
     begin
        FormatFiche := TfPetit;
//        MadLoc.IdMasterLOC := 'BIB';
        if EditeurObservation = nil then
           begin
             EditeurObservation := TEditeurModal.Create (self);
             with EditeurObservation do
             begin
               BorderStyle := BsNone;
               Align := AlClient;
               parent := TSObservations;
               Panel2.Visible := false;
               IniManager.Open;
               IniManager.SetReadonly(true);
               Visible := true;
               Show;

             end;
           end;
        LoadObservations;
        EditeurObservation.WPRichText.SetFocus;
        OldIdentObj := EssaiInterface.IdentObj;
      end;
     end
   else
  if EditeurObservation <> nil then
		 with EditeurObservation do
     begin
       Mes.IdentObj := EssaiInterface.IdentObj;
       if loc = nil then
					LOC := TCtnHecLoc50.CreateWithDataset(self);
       if EssaiInterface.Description.IdObjLocInfo = 0 then
          begin
						with LOC do
            begin
              IdentObj := EssaiInterface.IdentObj;
              DateCreation := Date;
              DateModification := Date;
              IdProprietaire := IdPropEssai;
              Description := 'Description des observations et mesures';
              IdLocalisation := IdEssai;
              Proprietaire:='Essai '+Copy(Loc.IdentObj,3,5);
              IdAuteur := MadLogin.Param.IdUtilisateur;
              LOC.IdInformation := IDInfoDescriptionMesures;
              Mes.ClearContent;
            end;
          end
        else
          begin
            LOC.IdentObj := EssaiInterface.IdentObj;
            LOC.IdInformation := IDInfoDescriptionMesures;
            LOC.IdObjLoc :=  EssaiInterface.Description.IdObjLocInfo;
            LOC.Load;
            Mes.IdObjLoc := EssaiInterface.Description.IdObjLocInfo;
            Mes.Load;
          end;
     end;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;


procedure TDetREG.ChargeExtractionDonnees;
begin
  MadREG.bExtractionDonnees.Active := True;
end;

procedure TDetREG.ChargeExtractionRegroupement;
begin
  MadREG.bExtractionRegroupement.Active := True;
end;

procedure TDetREG.StoppeExtractionDonnees;
begin
  MadREG.bExtractionDonnees.Active := false;
end;

procedure TDetREG.StoppeExtractionRegroupement;
begin
  MadREG.bExtractionRegroupement.Active := false;
end;

procedure TDetREG.SkrivClick(Sender: TObject);
begin
  inherited;
//  if self.EditeurObservation <> nil then
//     self.EditeurObservation.IniManager.SetReadonly(false);
  if not MadReg.RegroupementConnected then
     MadReg.ConnecteRegroupement (true);
end;


procedure TDetReg.ChargeGoogleMap;
var
  commune : TCtnCommunes;
  par : TCtnHEcPar50;
  c : string;

begin
  C := MADREG.SetIDE.fieldbyName('codeinsee').asString;
  Commune := TCtnCommunes.CreateWithDataset(self);
  Par := TCtnHecPar50.CreateWithDataset(self);
  try
    with MADREG.setIDE do
    if not Eof then
      begin
        frmGoogleMap.Zoom := 7;
        Par.IdentObjEx := FieldByName('identobjex').AsString;
        Par.IdentObjPar := FieldByName('identobjparc').AsString;
        Par.Load;
        if Par.LoadResult then
           begin
             frmGoogleMap.addGMAdresse (FloatToStr(par.Latitude)+' '+FloatToStr(par.Longitude),par.Commune);
           end
         else
           begin
             Commune.CodeInsee := FieldByName('codeinsee').AsInteger;
             Commune.Load;
             frmGoogleMap.ChargeGoogleMap (commune.nom+' '+Commune.Codepostal);
           end;
      end
     else
       begin
         frmGoogleMap.Latitude := 48.8534100;
         frmGoogleMap.Longitude := 2.3488000;
         frmGoogleMap.Zoom := 7;
//         frmGoogleMap.Adresse := madCommunes.Commune.Nom;
//         frmGoogleMap.CodeInsee := '75108';
//         frmGoogleMap.Nom := 'paris';

         frmGoogleMap.ChargeGoogleMap(0,0);
       end;
  finally
    par.Free;
    Commune.Free;
  end;
end;

procedure TDetREG.frmGoogleMapbtnAddPointsClick(Sender: TObject);
var
  commune : TCtnCommunes;
  oldRecno : integer;
  par : TCtnHEcPar50;

begin
  inherited;
  Commune := TCtnCommunes.CreateWithDataset(self);
  Par := TCtnHecPar50.CreateWithDataset(self);
  try
    oldRecno := MadReg.setIDE.RecNo;
    MadReg.setIDE.DisableControls;
    with MADReg.setIDE do
    while not Eof do
    begin
      Par.IdentObjEx := FieldByName('identobjex').AsString;
      Par.IdentObjPar := FieldByName('identobjparc').AsString;
      Par.Load;
      if Par.LoadResult then
         begin
           frmGoogleMap.addGMAdresse (FloatToStr(par.Latitude)+' '+FloatToStr(par.Longitude),par.Commune);
         end
       else
         begin
           Commune.CodeInsee := FieldByName('codeinsee').AsInteger;
           Commune.Load;
//      frmGoogleMap.addGMAdresse (commune.Nom+' '+Commune.CodePostal,commune.nom);
          frmGoogleMap.addGMAdresse (FloatToStr(commune.Latitude)+' '+FloatToStr(Commune.Longitude),commune.nom);
         end;
      Sleep(500);
      Next;
    end;
  finally
    Commune.Free;
    Par.Free;
    MadReg.setIDE.Recno := oldRecno;
    MadReg.setIDE.EnableControls;
  end;

end;


//Droits pour la lecture/écriture
function TDetREG.getCanModify: Boolean;
begin
  Result := MadLogin.Param.IsSiege
            or (MadLogin.Param.IsAdministrateur
            or (MadLogin.Param.isITB)
            or MadLogin.Param.IsAdministrateurSAS);
end;

procedure TDetREG.FormShow(Sender: TObject);
begin
  inherited;
   //
  formatFiche:=Tfpetit;
  MadReg.DeConnecteRegroupement;
  PC.ActivePage := TSDescription;
  PCDescription.ActivePage := TSParametres;
end;

procedure TDetREG.MoinsClick(Sender: TObject);
begin
  inherited;
  If messageDlg(format(SEnleverItem,[MadREG.Ide.IdObjessai]), mtConfirmation,[mbYes,MbNo],0)<>Mryes then
     exit;
  MADREG.SetIDE.Delete;
end;

procedure TDetREG.btnAgrandirClick(Sender: TObject);
begin
  inherited;
  IF PC.ActivePage = TsDescription then Exit;
  If FormatFiche = TfPetit then
     FormatFiche := TfGrand
   Else
    FormatFiche := TfPetit;
end;

procedure TDetREG.SyncToIDE (sender : TObject);
begin
  if pcDescription.ActivePage = TSDonnees then
     begin
       if EssaiInterface = nil then exit;

       with EssaiInterface.ListeTravail do
       begin
         CreateSelOrdre (LisSelDon.IdentObj,LisSelDon.IdObjEssai,LisSelDon);
         CopySelFrom (ChkDon.GetSelection);
       end;
//       ChkDonExit(Sender)
     end
   else
  if pcDescription.ActivePage = TSChxRepetitions then
     ChxRepExit(sender)
   else
  if pcDescription.ActivePage = TSChxNiveaux then
     CheckNivExit(Sender);
end;

procedure TDetREG.PCChange(Sender: TObject);
begin
  inherited;
  FormatFiche := IniManager.FormatFiche [Self.ClassName+ PC.Name+ PC.ActivePage.Name];
  IF PC.ActivePage = TsDescription Then
     begin
//       FormatFiche := TfPetit;
// Deconnecte l'objet regroupement
       SyncToIde(sender);
       MadReg.DeconnecteRegroupement;
       StoppeExtractionDonnees;
       StoppeExtractionRegroupement;
       EssaiInterface := nil;
     end
   else
  IF PC.ActivePage = TsListeEssais Then
     begin
// Connecte l'objet regroupement
       MadReg.ConnecteRegroupement (true);//(skriv.Enabled);
       StoppeExtractionDonnees;
       StoppeExtractionRegroupement;
       InterpreteMessage(WpIDEAfterScroll, longint (MadREG.SetIDE.FieldByName ('IdObjEssai').AsString));
     end
   else
  IF PC.ActivePage = TsGoogleMap Then
     begin
       MadReg.ConnecteRegroupement (true);//(skriv.Enabled);
       ChargeGoogleMap;
       StoppeExtractionDonnees;
       StoppeExtractionRegroupement;
     end
   else
  IF PC.ActivePage = TsExtractionDonnees Then
     begin
       StoppeExtractionRegroupement;
       ChargeExtractionDonnees;
     end
   else
  IF PC.ActivePage = TsExtractionRegroupement Then
     begin
       StoppeExtractionDonnees;
       ChargeExtractionregroupement;
     end
   else
     begin
       StoppeExtractionDonnees;
       StoppeExtractionRegroupement;
     end;
end;

procedure TDetREG.PCChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  IniManager.FormatFiche [Self.ClassName+ PC.Name+ PC.ActivePage.Name] := FormatFiche;
end;

procedure TDetREG.PCDescriptionChange(Sender: TObject);
begin
  inherited;
  if PCDescription.ActivePage = TSObservations then
     begin
        FormatFiche := TfPetit;
        LoadObservations;
        EditeurObservation.WPRichText.SetFocus;
      end
end;

procedure TDetREG.OKClick(Sender: TObject);
begin
  Perform (WM_NEXTDLGCTL,0,0);
  inherited;
  SyncToIde(sender);

  if MADREG.Reg.Modified then
     begin
       MADREG.REG.TransferToDataset (MADREG.BREG);
     end;

  MadREG.Reg.store;
  FrameFichiers.MFICHIER.IdentObj := MadREG.REG.IdentObj;
  frameFichiers.MFICHIER.IdObjLoc := 0;
  frameFichiers.MFICHIER.Store;

  if self.EditeurObservation <> nil then
     self.EditeurObservation.IniManager.SetReadonly(true);

end;

procedure TDetREG.tcChange(Sender: TObject);
begin
  if EssaiInterface.NombreFacteursReels < 1 then exit;
  with EssaiInterface.Description.Facteurs[EssaiInterface.factEnCours] do
  begin//Controle vers Objet
    ListeNiveaux.NiveauxUtileRegroupeSel := CheckNiv.GetSelection;
  End;
  EssaiInterface.FactEnCours := TC.TabIndex+1;
   //Objet vers contrôle
  With EssaiInterface.Description.Facteurs[EssaiInterface.factEnCours] do
  begin
    ListeNiveaux.AsListItems (CheckNiv);
    CheckNiv.RefreshSelection (ListeNiveaux.NiveauxUtileRegroupeSel);
  End;
 end;

procedure TDetREG.ChxRepExit(Sender: TObject);
begin
  inherited;
  EssaiInterface.ListeSelRepetitionReg [0] := ChxRep.GetSelection;
end;

procedure TDetREG.ChxRepKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : ChxRep.MultipleSelect (nil,KeyboardStateToShiftState+[ssshift]);
  end;
end;

procedure TDetREG.ChkDonExit(Sender: TObject);
begin
  inherited;
  if EssaiInterface = nil then exit;

  with EssaiInterface.ListeTravail do
  begin
    CopySelFrom (ChkDon.GetSelection);
    CreateSelOrdre (LisSelDon.IdentObj,LisSelDon.IdObjEssai,LisSelDon);
  end;
end;

procedure TDetREG.ChkDonKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : EssaiInterface.ListeTravail.MultipleSelect (ChkDon, nil,KeyboardStateToShiftState+[ssshift],true);
  end;
end;

procedure TDetREG.CheckNivExit(Sender: TObject);
begin
  inherited;
  if EssaiInterface= nil then exit;
  with EssaiInterface.Description.Facteurs[EssaiInterface.factEnCours] do
  begin
//    ListeNiveaux.NiveauxUtileRegroupeSel := CheckNiv.GetSelection;
    CreateSelOrdre (RIV,CheckNiv.GetSelection);
  end;
end;

procedure TDetREG.CheckNivKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : CheckNiv.MultipleSelect (nil,KeyboardStateToShiftState+[ssshift]);
  end;

end;

procedure TDetREG.CheckNivChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  inherited;
  if EssaiInterface = nil then exit;
  case Change of
    ctState	:
      begin
        with EssaiInterface.Description.Facteurs[EssaiInterface.factEnCours] do
          CreateSelOrdre (RIV,CheckNiv.GetSelection);
        CheckNiv.MultipleSelect (item,KeyboardStateToShiftState);
      end;
  end;

end;


procedure TDetREG.ChkDonChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
var
  i : integer;

begin
  inherited;
  if ChkDon.readOnly then exit;
  if EssaiInterface = nil then exit;

  i := ChkDon.Items.IndexOf(Item);
  case Change of
    ctState	:
      begin
        EssaiInterface.ListeTravail.SetListItemsOrdreEdition (ChkDon,I+1,Item.Checked,true);
        EssaiInterface.ListeTravail.MultipleSelect (ChkDon, item,KeyboardStateToShiftState,true);
      end;
  end;
end;

procedure TDetREG.ChkDonChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
var
  i : integer;

begin
  inherited;
  if not (sender is TCtnListView) then exit;
  if EssaiInterface = nil then exit;

  i := TCtnListView(Sender).Items.IndexOf(Item);
  if (not (sender as TCtnListView).Updating) then
     case Change of
      ctState	:
        AllowChange := EssaiInterface.ListeTravail.AccesPossible(i+1);
     end;
end;

(*
function TdetREG.AccesPossible (NoD : integer) : boolean;
begin
  if EssaiInterface.ListeTravail[NoD] = nil then exit;
  with EssaiInterface.ListeTravail[NoD] do
  Result := ((IdTypeAcces=0 )
     or (IdTypeAcces=idTypeAccesAuteur) and (MadLogin.Param.IdUtilisateur= IdAuteur)
     or ((idTypeAcces = idTypeAccesGroupe) and MadLogin.Param.isITB ));
end;
*)

function TdetREG.GetModified : boolean;
begin
  Result := madREG.REG.OneModified;
end;

procedure TDetREG.GrListeEssaisCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if SameText(FieldName,'poids')  then
     begin
       // recalcul du ratio en fonction du poids et du nombre d'essai
       MadREG.REG.RecalculPonderation(True);
     end
   else
  if SameText(FieldName,'ratio') or SameText(FieldName,'regroupe') then
     begin
       // recalcul du ratio en fonction du poids et du nombre d'essai
       MadREG.REG.RecalculPonderation (False);
     end
end;

procedure TDetREG.InterpreteMessage(WParam, Lparam: Integer);
var // msg.result<>0
 s:string;

begin
  inherited;
  Case Wparam OF
  WpIDEAfterScroll:
    begin
      if PC.ActivePage = tsListeEssais then
         begin
           CheckNiv.BeginUpdate; //contre Clignottement ListViews au chgt IDE
           ChkDon.BeginUpdate;
           chxRep.BeginUpdate;
           try
             if LParam = 0 then exit;
             S := String (Lparam);
             ChargeBlocDefEssai (S);
             BibLocal.IdentObj := S;
             BibLocal.Load;//Fiche
           finally
             CheckNiv.EndUpdate;
             ChkDon.EndUpdate;
             chxRep.EndUpdate;
           end;
         end
       else
      IF PC.ActivePage = TsGoogleMap Then
         begin
           ChargeGoogleMap;
         end;
    end;
  WpUpdateNodeREG :
    begin
      if (Mad.MRapEssai.identobj <> madReg.Reg.identobj) then
         begin
           Mad.MRapEssai.identobj := madreg.reg.identobj;
           Mad.mrapessai.load;
           if Mad.mrapessai.CountElement = 0 then
              begin
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideRapportreg,0);
              end
            else
              begin
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitRapportreg,0);
              end;
         end;
      if not no.enabled then
         EnableControls ([skriv], (MadREG.REG.IdTypeEdition = 0)
          or ((MadReg.reg.IdTypeEdition=idTypeAccesAuteur) and (MadLogin.Param.IdUtilisateur= Madreg.reg.IdAuteur))
					or ((madreg.reg.idTypeEdition = idTypeAccesGroupe) and (MadLogin.Param.isITB or MadLogin.Param.isSAS)));

      MadREG.SynchroniseExtractionDonnees;
      MadREG.SynchroniseExtractionRegroupement;

			FrameFichiers.MFICHIER.IdentObj := MadREG.REG.IdentObj;
      frameFichiers.MFICHIER.IdObjLoc := 0;
      frameFichiers.MFICHIER.Load;
      FrameFichiers.ShowFiles;

    end;
  end;
end;

function TDetREG.GetLectureSeule : boolean;
begin
(*
  Result := ((MadREG.REG.IdTypeEdition = 0)
//  or ((MadReg.reg.IdTypeEdition=idTypeAccesAuteur) and (MadLogin.Param.IdUtilisateur= Madreg.reg.IdAuteur))
  or ((madreg.reg.idTypeAcces = idTypeAccesGroupe) and MadLogin.Param.isITB ));
*)
  Result := inherited GetLectureSeule;
end;

procedure TDetREG.setLectureSeule(Value:boolean);
begin
  inherited;
//  CheckNiv.Parent.Enabled:=Not Value;
//  ChxRep.Parent.Enabled:=not Value;
//  ChkDon.Parent.Enabled:=Not Value;
(*
  if MadLogin.Param.isITB then
     Madreg.reg.IdTypeEdition = idTypeAccesGroupe;
   else
// SAS
     BREG.selectsql.add(  ' or (idTypeAcces = '+IntToStr(idTypeAccesGroupe)+' and strpos(uti.coderegion,''FGHJQT'')<>0)');
*)

(*
  EnableControls ([skriv], (MadREG.REG.IdTypeEdition = 0)
//  or ((MadReg.reg.IdTypeEdition=idTypeAccesAuteur) and (MadLogin.Param.IdUtilisateur= Madreg.reg.IdAuteur))
  or ((madreg.reg.idTypeAcces = idTypeAccesGroupe) and MadLogin.Param.isITB ));
*)
end;

procedure TDetREG.btnAjouterEssaisClick(Sender: TObject);
begin
  inherited;
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,WpChargeReg,0);
end;


procedure TDetREG.btnAjouterEssaisProtocoleClick(Sender: TObject);
begin
  inherited;
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,WpAjouteProtocoleReg,0);
end;

procedure TDetREG.btnExportSHPClick(Sender: TObject);
var
  oldActive : boolean;

begin
  inherited;
  MadReg.ConnecteRegroupement (skriv.Enabled);
  oldActive := MADReg.setIDE.Active;
  try
    Mad.ExportListeEssaisSHP (MadReg.setIDE);
  finally
  end;
end;


procedure TDetREG.btnHautClick(Sender: TObject);
begin
  inherited;
//  if MadReg.SetIDE.RecNo <=1 then exit;
  MadReG.LIDE.MoveTo (MadReg.SetIDE.RecNo,MadReg.SetIDE.RecNo-1);//
end;

procedure TDetREG.btnBasClick(Sender: TObject);
var
  oldRecno : integer;

begin
  inherited;
//  if MadReg.SetIDE.RecNo >= MadReg.SetIDE.RecordCount then exit;
  MadReG.LIDE.MoveTo (MadReg.SetIDE.RecNo,MadReg.SetIDE.RecNo+1);//
end;

procedure TDetREG.ChxRepChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  inherited;
  if ChxRep.readOnly then exit;
  case Change of
    ctState	:
      begin
        ChxRep.MultipleSelect (item,KeyboardStateToShiftState);
      end;
  end;

end;

procedure TDetREG.ChxRepChanging(Sender: TObject; Item: TListItem;Change: TItemChange; var AllowChange: Boolean);
begin
  inherited;
  if ChxRep.readOnly then AllowChange := false;

end;


procedure TDetREG.CheckNivChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
begin
  inherited;
  if CheckNiv.readOnly then AllowChange := false;
end;


end.
