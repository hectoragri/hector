{ 29/06/2015 22:18:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 03/02/2015 22:48:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.34)  }
{ 08/12/2014 00:00:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 07/12/2014 15:56:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.34)  }
{ 15/06/2014 17:58:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/08/2013 23:06:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/08/2013 16:18:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 06/08/2013 23:05:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 22/06/2013 12:18:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/08/2012 21:41:48 (GMT+2:00) > [escriou2] checked in   }
{ 24/08/2012 22:58:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2012 22:57:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 20:38:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:14:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/02/2011 23:11:47 (GMT+1:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 11/02/2011 23:54:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 10/02/2011 23:41:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 02/01/2011 00:50:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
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
    btnChangeTailleAffichage: TToolButton;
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
    procedure btnChangeTailleAffichageClick(Sender: TObject);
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
    function CurrentLoc : TCustCtnHecLoc50;
  public
    { Déclarations publiques}
    property IdMaster : string read FIdmaster write SetIdMaster;
    function AccesPossible (ALoc : TCustCtnHecLoc50) : boolean;
  end;


implementation

{$R *.DFM}

uses
  DictiosCtrls,
  UMAD,UMadLoc,Umap,UmadExp,
  UADetInfo,
  UMadLogin,
  UExpertDeplacementLOC,
  ControlTools;

  //*****************************************************************
 //       gestion des fenetres detail info à mettre sur TabSheet2
 //******************************************************************

//met au format interne de la fenêtre
procedure TDetLOC.ReSetFormat;
var
  objTmp : TCustCtnHecloc50;

begin
  ObjTmp := CurrentLoc;
  if objTmp<> nil then
     FormatFiche := GetInformationFormFormat (objTmp.IdInformation);
end;

function TDetLOC.CurrentLoc : TCustCtnHecLoc50;
begin
  Result := MADLoc.LOC.ObjectDetails [MADLoc.setLoc.RecNo-1] as TCustCtnHecLoc50;
end;

//création de cet éditeur:Cf. "InterpreteMessage" à WpshowInfoPlus ds le case of
procedure TDetLOC.PoseFenetreInfoPlus;
var
  objTmp : TCustCtnHecloc50;

begin
  FormatFiche := tfPetit;
  Update;
  //
  ObjTmp := CurrentLoc;
  if objTmp = nil then Exit;

  InfoPlus := CreateInformationPlusLocForm (self,TSDetailInfo, objTmp);
  (InfoPlus as TADetSimple).VoirTexte.Visible := true;
  if InfoPlus is TDetailInfoClass then
     TADetInfo (InfoPlus).LocInformation := objTmp;

  Infoplus.Show;

  (InfoPlus as TAdetSimple).LectureSeule := LectureSeule;
end;

procedure TDetLOC.PoseFenetreDetailInfo;
var
  objtmp : TCustCtnHecloc50;

begin
  FormatFiche := tfPetit;
  Update;
  ObjTmp := CurrentLoc;
  if objtmp = nil then Exit;
  DetailInfoForm := CreateInformationLocForm (self,TSDetailInfo,objtmp);
  if (DetailInfoForm is TDetailInfoClass) then
  TADetInfo(DetailInfoForm).LocInformation := objtmp;
end;

procedure TDetLOC.LibereTabSheet;
begin
  if not Assigned (DetailInfoForm) then exit;
  DetailInfoForm := ReleaseInformationLocForm (DetailInfoForm,IdInfoPrecedente);
end;

procedure TDetLOC.PCChange(Sender: TObject);
var
  objTmp : TCustCtnHecloc50;

begin
  inherited;
  if PC.ActivePage = TSDetailInfo then //On est ARRIVE sur "détail Info"
     begin
       ObjTmp := CurrentLoc;
       if IdInfoPrecedente <> objTmp.IdInformation then //Nlle info
          begin
            if Assigned (InfoPlus) then
               EnleveInfoPlus;
            if Assigned (DetailInfoForm) Then
               LibereTabSheet;//On change d'info=>Oter fenêtre existante
            PoseFenetreDetailInfo;

            if (Assigned (DetailInfoForm)) and (madloc.lLOC.Count>0) Then
               begin
                 SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpCacheCommandes,0);
                 PC.ActivePage := self.TSDetailInfo;
               end
             else
               PC.ActivePage := self.TSInfo;

            IdInfoPrecedente := objTmp.IdInformation;
            IdObjLocPrecedent := objTmp.IdObjLoc;
          end
        else //2e IF : cas où IdInfo=IdinfoPrécédente
          begin
            //ReSetFormat;//Surtout pas si on veut changer par Zooms choisis
            if DetailInfoForm is TADetInfo then
               if IdObjLocPrecedent <> objTmp.IdObjLoc then
                  begin
                    IdObjLocPrecedent := objTmp.IdObjLoc;
                    TADetInfo (DetailInfoForm).LocInformation := objTmp;
                    LoadInformationLocForm (DetailInfoForm,objTmp);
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
begin
  FIdMaster := Value;
end;

function TDetLoc.AccesPossible (ALoc : TCustCtnHecLoc50) : boolean;
begin
  Result := false;
  if ALoc = nil then Exit;

  Result := ((Aloc.IdTypeAcces=0 )
     or (Aloc.IdTypeAcces=idTypeAccesAuteur) and (MadLogin.Param.IdUtilisateur= Aloc.IdAuteur)
     or ((Aloc.idTypeAcces = idTypeAccesGroupe) and MadLogin.Param.isITB ));
end;

procedure TDetLOC.PCChanging(Sender: TObject; var AllowChange: Boolean);
var
  Ctn : TCustomCtnObject;
  objTmp : TCustCtnHecloc50;

begin
  Animate.Active := true;
  inherited;
  if MADLoc.LLOC.Count = 0 then
     begin //pas d'info
       AllowChange := false;
       ShowMessage (SaucuneInfo);
       exit;
     end;

   ObjTmp := CurrentLoc;
  if AccesPossible (objTmp) then
     begin
       AllowChange := true;
     end;

  if Assigned (detailInfoForm) then
    if (sender as TPageControl).ActivePage= TSDetailInfo then
       if not LectureSeule then
          begin //on valide d'abord l'objet-enfant
            Ctn := GetCtnObjectFromForm(DetailInfoForm, objTmp.IdInformation);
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
       EnableControls ([skriv],MadLogin.param.HaveRight(Mad.BIB.CodeRegion));
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(mad.bib.identobj));
     end
   else
  if (MadLoc.IdMasterLOC = 'PAR') or (MadLoc.IdMasterLOC = 'PAREXP') Then
     begin
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(MadExp.ParcelleEnCours.IdentObjPar));
//       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(MadExp.ParLoc.IdentObjPar));
     end
   else
  if MadLoc.IdMasterLOC = 'EXP' Then
     begin
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(MadExp.ExpLoc.IdentObj));
     end
   else
  if MadLoc.IdMasterLOC = 'TOC' Then
     begin
       SendMessage (Application.MainForm.handle,WM_TODETFORM,WpChargeBlocDefEssai,Longint(Mad.TOC.IdentObj));
     end;

  SetLOCAfterScroll(MADLoc.setLOC);

  if (idMaster = 'BIB') then
   begin
     EnableControls ([btnChangeProprietaire],MadLogin.param.isAdministrateur);
   end
   else
     btnChangeProprietaire.visible:=False;
end;


procedure TDetLOC.OKClick(Sender: TObject);
var
  objTmp : TCustCtnHecloc50;

begin
  inherited;
  if Assigned (DetailInfoForm) Then
     SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpValidate,0);
  if Assigned (InfoPlus) Then
     SendMessage (InfoPlus.Handle,WM_TODETFORM,WpValidate,0);

  //Assure le stockage automatiquement, pour toutes les fenêtres Info
  ObjTmp := CurrentLoc;

  if Assigned (DetailInfoForm) then
    StoreInformationLocForm (DetailInfoForm, objtmp,objtmp.IdInformation);
  if Assigned (InfoPlus) then
    StoreInformationLocForm (InfoPlus, objtmp,IDInfoDescriptionMesures);
  try
    if MADLoc.setLOC.Modified then
       ObjTmp.Modified := MADLoc.setLOC.Modified;
    if objTmp.Modified then
       MADLoc.LOC.CtnParentList.CtnMaster.Store;
    SendMessage (Application.MainForm.Handle,wm_ToBrForm,WpActualiseBrowse,0);
  except
  end;
//  inherited;
  if idmaster ='PAR' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpRefreshInformationsParcelle,0)
   else
  if idmaster ='PAREXP' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpRefreshInformationsParcelle,0)
   else
  if idmaster ='EXP' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpRefreshInformationsExploitation,0)
   else
  if idmaster ='TOC' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpRefreshInformationsProtocole,0)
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
  o : TCustCtnHecloc50;
begin
  if Assigned (DetailInfoform) then
     begin
       SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpCancel,0);
       if Assigned (InfoPlus) Then
          SendMessage (InfoPlus.Handle,WM_TODETFORM,WpCancel,0);

       O := CurrentLoc;
       ObjTmp := GetCtnObjectFromForm(DetailInfoForm,o.IdInformation);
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
                 LoadInformationLocForm (DetailInfoForm,o);//il faudrait recharger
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
       ObjTmp := nil;
       if lParam <> 0 then
          begin
            f := TCustCtnHecLoc50 (lparam);
            i := MadLoc.LLOC.IndexOfObject (f);
            MADLoc.setLoc.Recno := i+1;
            ObjTmp := CurrentLoc;
          end;
       if (not AccesPossible (ObjTmp)) or (madloc.lLOC.Count<=0) then
          PC.ActivePage := TSInfo
        else
          begin
            PC.ActivePage := self.TSDetailInfo;
          end;

       if PC.ActivePage <> TSInfo then
        begin
          PCChange (PC);
          if Assigned (DetailInfoForm) then
             SendMessage (DetailInfoForm.Handle,WM_TODETFORM,WpOnChangeInfo,0);
        end;

        EnableControls ([btnAjouter],true);

        if MADLoc.SetLOC.RecordCount <> 0 then
           begin
             if MadLogin.Param.IsAdministrateur then
                Utilisateur := 0
              else
                Utilisateur := MadLogin.Param.IdUtilisateur;

             EnableControls ([btnSupprimer,skriv],AccesPossible(objTmp));
           end
         else
           begin
             EnableControls ([btnSupprimer,skriv],false);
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
    wpUpdateNodeEXP,
    WpChargeBlocDefEssai:
      begin
        if LParam <> 0 then
           begin
             if (idMaster = 'PAR') or (idMaster = 'PAREXP') then
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,0)
              else
             if idMaster = 'EXP' then
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsExploitation,0)
              else
             if idMaster = 'TOC' then
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsProtocole,0)
              else
                SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,0);
           end;
        SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpOnChangeInfo,0);

        EnableControls ([btnAjouter],true);

        if MADLoc.SetLOC.RecordCount <> 0 then
           begin
             if MadLogin.Param.IsAdministrateur then
                Utilisateur := 0
              else
                Utilisateur := MadLogin.Param.IdUtilisateur;

             EnableControls ([btnSupprimer,skriv],AccesPossible(objTmp));
           end
         else
           begin
             EnableControls ([btnSupprimer,skriv],false);
           end;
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
  LocTmp := CurrentLoc;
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
  madLoc.IdMasterLOC := '';
  EnleveInfoPlus;
  LibereTabSheet;
  if (idMaster = 'PAR') or (idMaster = 'PAREXP') then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideInformationsParcelle,0)
   else
  if idMaster = 'EXP' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideInformationsExploitation,0)
   else
  if idMaster = 'TOC' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideInformationsProtocole,0)
   else
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpHideInformations,0);
  inherited;
end;

procedure TDetLOC.btnChangeTailleAffichageClick(Sender: TObject);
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
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,ExpertLOC,ExpertLOC);

  if Rec = MADLoc.setLoc.RecordCount then exit;

  LocTmp := MADLoc.LOC.ObjectDetails [MADLoc.setLoc.RecordCount-1] as TCustCtnHecLoc50;
  if (idMaster = 'PAR') or (idMaster = 'PAREXP') then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,longint(LocTmp.AsListItem))
   else
  if idMaster = 'EXP' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsExploitation,longint(LocTmp.AsListItem))
   else
  if idMaster = 'TOC' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsProtocole,longint(LocTmp.AsListItem))
   else
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,longint(LocTmp.AsListItem));
end;

procedure TDetLOC.btnChangeProprietaireClick(Sender: TObject);
var
  Utilisateur : longint;
  ObjTmp : TCustCtnHecLoc50;

begin
  inherited;
// Change le proprietaire de l'information
// charge l'objet loc et l'objet information associé,
// réalise une copie change les clés sauve la copie et supprime l'ancien

  {* Seul un administrateur est abilité a déplacer une information :
  le bouton de déplacement est dèjà mis à visible==false si l'utilisateur n'est pas administrateur
   *}

  if MADLoc.SetLOC.RecordCount = 0 then exit;
    ObjTmp := CurrentLoc;
  if MadLogin.Param.IsAdministrateur then
    Utilisateur := 0
  else
    Utilisateur := MadLogin.Param.IdUtilisateur;
  if ((Utilisateur <> 0) and (ObjTmp.IdAuteur <> 0) and (ObjTmp.IdAuteur <> Utilisateur)) then
    ShowMessage ('Vous n''êtes pas le propriétaire de l''information '+
                       ObjTmp.AsListItem+
                       '. Impossible de la modifier.')
  else
   Begin
     with TExpertDeplacementLOC.Create(self) do
      try
        loclocal :=madloc.loc;
        ShowModal;
        (*  Permettre le rafraichissement du treeview ici : *)
        ObjTmp := CurrentLoc;
        ObjTmp.Modified:=True;
        ObjTmp.Load;
        MadLoc.Loc.CtnParentList.CtnMaster.STORE; //MLOC
        if (idMaster = 'PAR') or (idMaster = 'PAREXP') then
          SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,longint(ObjTmp.AsListItem))
        else
         if idMaster = 'EXP' then
           SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsExploitation,longint(ObjTmp.AsListItem))
        else
         if idMaster = 'TOC' then
           SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsProtocole,longint(ObjTmp.AsListItem))
         else
           SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,longint(ObjTmp.AsListItem));
        (**)
     finally
       Free;
      end;
   End;

end;

procedure TDetLOC.EnleveInfoPlus;
begin
  if Assigned(InfoPlus) Then
     begin
       if (not (InfoPlus as TADetInfo).LectureSeule) and (InfoPlus as TADetInfo).Modified then
          begin
            if (MessageDLG(SSaveChanges,MtConfirmation,[MbYes,MbNo],0)=MrYes) Then
               begin //on veut sauver les changements
                 StoreInformationLocForm (InfoPlus, MADLoc.LOC,IDInfoDescriptionMesures);
                 try
                   CurrentLoc.modified := MADLoc.setLOC.Modified;
                   MADLoc.LOC.CtnParentList.CtnMaster.Store;
                 except
                 end;
                 inherited;
               end;
          end;

       InfoPlus := ReleaseInformationLocForm (InfoPlus,IDInfoDescriptionMesures);
     end;
end;

procedure TDetLOC.btnSupprimerClick(Sender: TObject);
var
  Utilisateur : longint;
  ObjTmp,objnew : TCustCtnHecLoc50;

begin
  inherited;
  if MADLoc.SetLOC.RecordCount = 0 then exit;
  ObjTmp := CurrentLoc;
  if MadLogin.Param.IsAdministrateur then
     Utilisateur := 0
   else
        Utilisateur := MadLogin.Param.IdUtilisateur;
        if ((Utilisateur <> 0) and (ObjTmp.IdAuteur <> 0) and (ObjTmp.IdAuteur <> Utilisateur)) then
         ShowMessage ('Vous n''êtes pas propriétaire de l''information '+
             ObjTmp.AsListItem+
             '. Impossible de la supprimer.')
      else
        if (MessageDLg('Retirer l''information sélectionnée ? ',MtConfirmation,[Mbyes,MbNo],0)=mrYes) then
           Begin
             Objnew := TCustCtnHecLoc50(SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpGetNextNodeInformations,LongInt(ObjTmp)));
             if Objnew = nil then
                ObjNew := CurrentLoc;

             MadLoc.LLOC.Suppress(ObjTmp);//attention : Pas de propagation autom. si il y a une autre liste en aval

             MadLoc.Loc.CtnParentList.CtnMaster.STORE; //MLOC

             if (idMaster = 'PAR') or (idMaster = 'PAREXP') then
               SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle,longint(Objnew))
              else
             if idMaster = 'EXP' then
               SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsExploitation,longint(objnew))
              else
             if idMaster = 'TOC' then
               SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsProtocole,longint(objnew))
              else
               SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformations,longint(Objnew))
           end;

end;

end.
