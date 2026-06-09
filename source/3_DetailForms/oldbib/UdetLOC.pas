{ 23/07/2010 19:18:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 21/08/2007 16:13:00 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 16/03/2006 18:50:53 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:26:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 16:02:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UdetLOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, uAForm,ComCtrls, ToolWin, DB,DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  dbgridsVert, dbGridVertPlus,informations,UmessagesDialogs,
  Constantes,UMessages, HeCtn, CtnHecLoc50Lib, IniManager, PageControlEx;

type
  TDetLOC = class(TADetSimple)
    PC: TPageControlEx;
    TSInfo: TTabSheet;
    TSDetailInfo: TTabSheet;
    GrInfo: TDBControlGridVert;
    ToolButton4: TToolButton;
    Animate: TAnimate;
    btnAjouter: TToolButton;
    btnSupprimer: TToolButton;
    btnChangeProprietaire: TToolButton;
    procedure PCChange(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
    procedure NOClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure GrInfoCloseUp(Sender: TObject; FieldName: String);
    procedure FormDestroy(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure btnAjouterClick(Sender: TObject);
    procedure btnSupprimerClick(Sender: TObject);
    procedure btnChangeProprietaireClick(Sender: TObject);
  protected
    procedure SetLOCAfterScroll(DataSet: TDataSet);
    function getCanModify:Boolean; override;
    procedure SetLectureSeule(Value : boolean); override;
    procedure InterpreteMessage(Wparam,LParam:Longint); override;
    function GetModified : boolean; override;
    procedure SetFormatFiche(const Value: TFormatFiche); override;
  private
    { Déclarations privées}
    FModified : boolean;
    IdInfoPrecedente:longint;
    IdObjLocPrecedent:longint;
    FIdMaster : String;
    DetailInfoForm : TForm; //Fenetre amovible détail info
    InfoPlus:TForm;//editeur info supplémentaire
    procedure PoseFenetreDetailInfo;
    procedure PoseFenetreInfoPlus;
    procedure LibereTabSheet;
    procedure SetIdMaster(Value:String); //BIB ou PAR concerné
    procedure ReSetFormat;
    procedure EnleveInfoPlus;
  public
    { Déclarations publiques}
    property IdMaster : string read FIdmaster write SetIdMaster;
    function AccesPossible (ALoc : TCustCtnHecLoc50) : boolean;
  end;


implementation

{$R *.DFM}

uses
  DictiosCtrls,UMAD,UMadLoc,Umap,UmadExp,UADetInfo, UMADLoginHector,ControlTools;

  //*****************************************************************
 //       gestion des fenetres detail info à mettre sur TabSheet2
 //******************************************************************

//met au format interne de la fenêtre
procedure TDetLOC.ReSetFormat;
begin
  FormatFiche := GetInformationFormFormat (MADLoc.LOC.IdInformation);
end;

//création de cet éditeur:Cf. "InterpreteMessage" à WpshowInfoPlus ds le case of
procedure TDetLOC.PoseFenetreInfoPlus;
begin
  FormatFiche := tfPetit;
  Update;
  //
  InfoPlus := CreateInformationPlusLocForm (self,TSDetailInfo, MADLoc.LOC);
  (InfoPlus as TADetSimple).VoirTexte.Visible := true;
  if InfoPlus is TDetailInfoClass then
     TADetInfo (InfoPlus).LocInformation := MADLoc.LOC;

  Infoplus.Show;

  (InfoPlus as TAdetSimple).LectureSeule := LectureSeule;
end;

procedure TDetLOC.PoseFenetreDetailInfo;
begin
  FormatFiche := tfPetit;
  Update;

  DetailInfoForm := CreateInformationLocForm (self,TSDetailInfo,MADLoc.LOC);
  if DetailInfoForm is TDetailInfoClass then
     TADetInfo (DetailInfoForm).LocInformation := MADLoc.LOC;

end;

procedure TDetLOC.EnleveInfoPlus;
begin
  if Assigned(InfoPlus) Then
     begin
       if (not (InfoPlus as TADetInfo).LectureSeule) and (InfoPlus as TADetInfo).Modified then
          begin
            if (MessageDLG(LoadResString(@SSaveChanges),MtConfirmation,[MbYes,MbNo],0)=MrYes) Then
               begin //on veut sauver les changements
                 StoreInformationLocForm (InfoPlus, MADLoc.LOC,IDInfoDescriptionMesures);
                 try
                   MADLoc.LOC.CtnParentList.ObjectItems[MADLoc.setLoc.Recno-1].modified := MADLoc.setLOC.Modified;
                   MADLoc.LOC.CtnParentList.CtnMaster.Store;
                 except
                 end;
                 inherited;
               end;
          end;

       InfoPlus := ReleaseInformationLocForm (InfoPlus,IDInfoDescriptionMesures);
     end;
end;

procedure TDetLOC.LibereTabSheet;
begin
  if not Assigned (DetailInfoForm) then exit;
  DetailInfoForm := ReleaseInformationLocForm (DetailInfoForm,IdInfoPrecedente);
end;

procedure TDetLOC.PCChange(Sender: TObject);
begin
  inherited;
  if PC.ActivePage = TSDetailInfo then //On est ARRIVE sur "détail Info"
     begin
       if IdInfoPrecedente <> MADLoc.LOC.IdInformation then //Nlle info
          begin
            if Assigned (InfoPlus) then
               EnleveInfoPlus;
            if Assigned (DetailInfoForm) Then
               LibereTabSheet;//On change d'info=>Oter fenêtre existante
            PoseFenetreDetailInfo;

            if (Assigned (DetailInfoForm)) and (madloc.LOC.CtnParentList.Count>0) Then
               begin
                 SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpCacheCommandes,0);
                 PC.ActivePage := self.TSDetailInfo;
               end
             else
               PC.ActivePage := self.TSInfo;

            IdInfoPrecedente := MADLoc.LOC.IdInformation;
            IdObjLocPrecedent := MADLoc.LOC.IdObjLoc;
          end
        else //2e IF : cas où IdInfo=IdinfoPrécédente
          begin
            //ReSetFormat;//Surtout pas si on veut changer par Zooms choisis
            if DetailInfoForm is TADetInfo then
               if IdObjLocPrecedent <> MADLoc.LOC.IdObjLoc then
                  begin
                    IdObjLocPrecedent := MADLoc.LOC.IdObjLoc;
                    TADetInfo (DetailInfoForm).LocInformation := MADLoc.LOC;
                    LoadInformationLocForm (DetailInfoForm,MADLoc.LOC);
                  end;
          end;
     end
   else //1er IF on est Revenu à la page 0 : DetLOC;
     begin
       if Assigned (InfoPlus) then
          EnleveInfoPlus;//La fenêtre éditeur ne reste pas
       /// si on a changé de tabsheet
       FormatFiche := tfPetit;
     End;
  Animate.Active := false;
end;

procedure TDetLOC.SetIdMaster(Value: String);
begin  //Public Property IdMaster...
  FIdMaster := Value;
end;

function TDetLoc.AccesPossible (ALoc : TCustCtnHecLoc50) : boolean;
begin
  Result := ((Aloc.IdTypeAcces=0 )
     or (Aloc.IdTypeAcces=idTypeAccesAuteur) and (MadLoginHector.Param.IdUtilisateur= Aloc.IdAuteur)
     or ((Aloc.idTypeAcces = idTypeAccesGroupe) and MadloginHector.Param.isITB ));
end;

procedure TDetLOC.PCChanging(Sender: TObject; var AllowChange: Boolean);
var
  Ctn : TCustomCtnObject;

begin
  Animate.Active := true;
  inherited;
  if MADLoc.LLOC.Count = 0 then
     begin //pas d'info
       AllowChange := false;
       ShowMessage (SaucuneInfo);
       exit;
     end;

  if AccesPossible (MadLoc.Loc) then
     begin
       AllowChange := true;
     end;

  if Assigned (detailInfoForm) then
    if (sender as TPageControl).ActivePage= TSDetailInfo then
       if not LectureSeule then
          begin //on valide d'abord l'objet-enfant
            Ctn := GetCtnObjectFromForm(DetailInfoForm, MADLoc.Loc.IdInformation);
            if Assigned (Ctn) then
               begin
                 if not Ctn.OneModified then
                    begin
                      //NoClick(No); //On pourrait revenir au mode readonly
                      exit;//Rien de fait
                    end;
                 Showmessage(SValidez);
                 AllowChange:=False;
               end;
          end;
end;
 //ou demander cht de taille

function TDetLOC.getCanModify: Boolean;
begin
  Result := inherited GetCanModify;
end;

procedure TDetLOC.SetLectureSeule(Value: BOOLEAN);
begin
  inherited;
  GRInfo.readOnly := Value;
  if Assigned (DetailInfoForm) then
     (detailInfoForm as TAdetSimple).LectureSeule := Value; //récursif
  if Assigned (InfoPlus) then
   (InfoPlus as TAdetSimple).LectureSeule := Value;
end;

procedure TDetLOC.SetFormatFiche(const value: TFormatFiche);
begin
  case value of
    tfReceptacle:
      begin   //format réceptacle
        If not Assigned(DetailInfoForm) then exit;
        DetailInfoForm.Parent := Application.MainForm;
      end;
  end;
  inherited SetFormatFiche (value);
end;

procedure TDetLOC.SkrivClick(Sender: TObject);
begin
  inherited; //WM_Decolle
  SetLOCAfterScroll(MADLoc.setLOC);

  if Assigned (DetailInfoForm) Then
     SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpEdit,0);
  if Assigned (InfoPlus) Then
     SendMessage (InfoPlus.Handle,WM_TODETFORM,WpEdit,0);
end;

procedure TDetLOC.FormShow(Sender: TObject);
begin
  inherited; //Mise à jour objets
  MADLoc.setLOC.AfterScroll := setLOCAfterScroll;
  if MadLoc.IdMasterLOC = 'BIB' Then
//  if MadLoc.LOC.CtnMasterSource = MAD.BIB then
     begin
       if MAD.BIB.Cloture then
          SendMessage(Self.Handle,WM_TODETFORM,WpCloture,0);
       EnableControls ([skriv],MadLoginHector.param.HaveRight(Mad.BIB.CodeRegion));
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(mad.bib.identobj));
     end
   else
  if MadLoc.IdMasterLOC = 'PAR' Then
     begin
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(MadExp.ParcelleEnCours.IdentObjPar));
     end
   else
  if MadLoc.IdMasterLOC = 'EXP' Then
     begin
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(MadExp.ExpLoc.IdentObj));
     end;
  SetLOCAfterScroll(MADLoc.setLOC);
end;

procedure TDetLOC.OKClick(Sender: TObject);
begin
  if Assigned (DetailInfoForm) Then
     SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpValidate,0);
  if Assigned (InfoPlus) Then
     SendMessage (InfoPlus.Handle,WM_TODETFORM,WpValidate,0);
     
  //Assure le stockage automatiquement, pour toutes les fenêtres Info
  if Assigned (DetailInfoForm) then
    StoreInformationLocForm (DetailInfoForm, MADLoc.LOC,MADLoc.LOC.IdInformation);
  if Assigned (InfoPlus) then
    StoreInformationLocForm (InfoPlus, MADLoc.LOC,IDInfoDescriptionMesures);
  try
    if MADLoc.setLOC.Modified then
       MADLoc.LOC.ObjectDetails [MADLoc.setLoc.Recno-1].Modified := MADLoc.setLOC.Modified;
    if MADLoc.LOC.ObjectDetails[MADLoc.setLoc.Recno-1].Modified then
       MADLoc.LOC.CtnParentList.CtnMaster.Store;
    SendMessage (Application.MainForm.Handle,wm_ToBrForm,WpActualiseBrowse,0);
  except
  end;
  inherited;
  if idmaster ='PAR' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpRefreshInformationsParcelle,0)
   else
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpRefreshInformations,0);
end;

function TDetLoc.GetModified : boolean;
begin
  Result := FModified;
end;

procedure TDetLOC.NOClick(Sender: TObject);
var
  ObjTmp : TCustomCtnObject;

begin
  if Assigned (DetailInfoform) then
     begin
       SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpCancel,0);
       if Assigned (InfoPlus) Then
          SendMessage (InfoPlus.Handle,WM_TODETFORM,WpCancel,0);
       ObjTmp := GetCtnObjectFromForm(DetailInfoForm,MADLoc.Loc.IdInformation);
       if Assigned (ObjTmp) then
          FModified := ObjTmp.OneModified;
           //Cas particulier : L'éditeur peut être detailinfoForm OU InfoPlus OU Nil
       if Assigned (DetailInfoForm) then
          Sendmessage (DetailInfoForm.handle,WM_SetLectureSeule,WpLectureSeule,0);
       if Assigned (InfoPlus) then
          Sendmessage (InfoPlus.handle,WM_SetLectureSeule,WpLectureSeule,0);
       inherited;
       if Assigned (ObjTmp) then
          begin
            if ObjTmp.OneModified then
               begin
                 LoadInformationLocForm (DetailInfoForm,MADLoc.LOC);//il faudrait recharger
                 SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpOnChangeInfo,0);
               end;
          end;
     end
   else
     begin
       FModified := MadLoc.setLoc.Modified;
       inherited;
     end;
end;

procedure TDetLOC.InterpreteMessage(Wparam, LParam: Integer);
var
  i : integer;
  f  : TCustCtnHecLoc50;
  utilisateur : integer;
  ObjTmp : TCustCtnHecLoc50;

begin
  case wParam of
   WpValidate : OkClick(Ok);
   WpCancel : NoClick(NO);
   WpOnChangeInfo :
     begin
       if lParam <> 0 then
          begin
            f := TCustCtnHecLoc50 (lparam);
            i := MadLoc.LLOC.IndexOfObject (f);
            MADLoc.setLoc.Recno := i+1;
          end;
       if (not AccesPossible (MadLoc.Loc)) or (madloc.LOC.CtnParentList.Count<=0) then
          PC.ActivePage := TSInfo
        else
          begin
            PC.ActivePage := self.TSDetailInfo;
//            PCChange (PC);
//            if Assigned (DetailInfoForm) then
//               SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpCacheCommandes,0);
          end;

       if PC.ActivePage <> TSInfo then
        begin
          PCChange (PC);
          if Assigned (DetailInfoForm) then
             SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpOnChangeInfo,0);
        end;
     end;
   WpShowInfoPlus:
     begin //demande éditeur Modal
       PosefenetreInfoPlus;
     end;
   WpHideInfoPlus:
     begin
       EnleveInfoplus;
     end;
    wpUpdateNodePAR,
    WpChargeBlocDefEssai:
      begin
        if LParam <> 0 then
           begin
             if idMaster = 'PAR' then
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,0)
              else
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,0);
           end;
        SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpOnChangeInfo,0);

        EnableControls ([btnAjouter],true);
        if MADLoc.SetLOC.RecordCount <> 0 then
           begin
             ObjTmp := MADLoc.LLOC.ObjectItems[MADLoc.SetLOC.RecNo-1] as TCustCtnHecLoc50;

             if MADLoginHector.Param.IsAdministrateur then
                Utilisateur := 0
              else
                Utilisateur := MADLoginHector.Param.IdUtilisateur;

             EnableControls ([btnSupprimer],(Utilisateur <> 0) and (ObjTmp.IdAuteur <> 0) and (ObjTmp.IdAuteur <> Utilisateur));
           end
         else
           EnableControls ([btnSupprimer],false);
      end
    else
      begin
        if Assigned (DetailInfoForm) Then
           SendMessage (DetailInfoForm.Handle,WM_TODETFORM,wParam,lParam);
        if Assigned (InfoPlus) Then
           SendMessage (InfoPlus.Handle,WM_TODETFORM,wParam,lParam);
      end;
  end;
end;

procedure TDetLoc.SetLOCAfterScroll(DataSet: TDataSet);
var
  LocTmp : TCustCtnHecLoc50;

begin
  if not Assigned (grInfo) then exit;
  LocTmp := MADLoc.LLOC.Objectitems [MADLoc.setLoc.RecNo-1] as TCustCtnHecLoc50;
  if Assigned (Loctmp) then
     LocTmp.CreateColumns (grInfo.Columns,true)
   else
     MADLoc.Loc.CreateColumns (grInfo.Columns,true);
end;

procedure TDetLOC.GrInfoCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if AnsiCompareText (FieldName,'IdLocalisation') = 0 then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData(Sender);
       SetLOCAfterScroll(MADLoc.setLOC);
     end;
end;

procedure TDetLOC.FormDestroy(Sender: TObject);
begin
  MADLoc.setLOC.AfterScroll := nil;
  EnleveInfoPlus;
  LibereTabSheet;
  if idMaster = 'PAR' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideInformationsParcelle,0)
   else
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideInformations,0);
  inherited;
end;

procedure TDetLOC.ToolButton4Click(Sender: TObject);
begin
  inherited;
  if FormatFiche = TfPetit then
     begin
       if not Assigned (InfoPlus) then
          ResetFormat
         else
          FormatFiche := tfGrand;
     end
   else  //ResetFormat met au format dicté par la fiche
     begin
       FormatFiche := tfpetit;
     end;
end;


procedure TDetLOC.btnAjouterClick(Sender: TObject);
var
  i,j : integer;
  Rec : longint;
  LocTmp : TCustCtnHecLoc50;                           

begin
  inherited;
  Rec := MADLoc.setLoc.RecordCount;
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertLOC);

  if Rec = MADLoc.setLoc.RecordCount then exit;

  LocTmp := MADLoc.LLOC.Objectitems [MADLoc.setLoc.RecordCount-1] as TCustCtnHecLoc50;
  if idMaster = 'PAR' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,longint(LocTmp.AsListItem))
   else
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,longint(LocTmp.AsListItem));
end;

procedure TDetLOC.btnChangeProprietaireClick(Sender: TObject);
begin
  inherited;
// Change le proprietaire de l'information
// charge l'objet loc et l'objet information associé, réalise une copue change les clés sauve la copie et supprime l'ancien


end;

procedure TDetLOC.btnSupprimerClick(Sender: TObject);
var
  Utilisateur : longint;
  ObjTmp : TCustCtnHecLoc50;

begin
  inherited;
  if MADLoc.SetLOC.RecordCount = 0 then exit;
  ObjTmp := MADLoc.LLOC.ObjectItems[MADLoc.SetLOC.RecNo-1] as TCustCtnHecLoc50;
  if MADLoginHector.Param.IsAdministrateur then
     Utilisateur := 0
   else
     Utilisateur := MADLoginHector.Param.IdUtilisateur;
   if (Utilisateur <> 0) and (ObjTmp.IdAuteur <> 0) and (ObjTmp.IdAuteur <> Utilisateur) then
         ShowMessage ('Vous n''êtes pas propriétaire de l''information '+
             ObjTmp.AsListItem+
             '. Impossible de la détruire.')
      else
        if MessageDLg('Retirer l''information sélectionnée ?',MtConfirmation,[Mbyes,MbNo],0)=mrYes then
           Begin
             MadLoc.LLOC.Suppress(ObjTmp);
             MadLoc.Loc.CtnParentList.CtnMaster.STORE;
             ObjTmp := MADLoc.LLOC.Objectitems [MADLoc.setLoc.Recno-1] as TCustCtnHecLoc50;
             if idMaster = 'PAR' then
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,longint(ObjTmp.AsListItem))
              else
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,longint(ObjTmp.AsListItem));

           end;

end;

end.
