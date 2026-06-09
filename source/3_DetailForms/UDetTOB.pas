{ 01/03/2017 21:53:22 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.107)  }
{ 18/02/2016 22:04:29 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/02/2016 00:39:59 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 05/02/2016 09:45:10 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.102)  }
{ 05/02/2016 09:44:35 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.102)  }
{ 31/01/2016 22:05:17 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/01/2016 19:57:12 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 28/01/2016 22:24:29 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.190.174)  }
{ 12/01/2016 22:18:16 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 12/01/2016 21:25:51 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 23/09/2015 21:52:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 22/09/2015 23:44:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 29/01/2015 13:52:42 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 29/01/2015 13:31:59 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 19/08/2014 11:32:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 19/08/2014 09:45:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 19/08/2014 08:58:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 30/01/2012 21:00:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/10/2010 00:15:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/01/2010 23:37:08 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 14/01/2010 00:08:20 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{$include Directives.pas}
unit UDetTOB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  dbgridsVert, dbGridVertPlus,umessages, IniManager, DBGrids, dbGridPlus,
  uExpTOBchoixdon,
{$ifdef UseFIBFibPlus}
  FIBMADCtnHecSyn50Lib,
{$endif}
  Spin, Buttons,
  QExport,
  JvDBControls,
  PageControlEx, DbJpegCtrls, CtnHecPho50Lib,
  PlanchePhoto, JvExDBGrids, JvDBGrid,uModalEditeur, JvExExtCtrls,
  JvNetscapeSplitter, JPSplitr;

type
  TDetTOB = class (TADetSimple)
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    Gr: TDBControlGridVert;
    TSEssais: TTabSheet;
    Panel1: TPanel;
    Gr2: TDBControlGrid;
    NAVIG: TDBNavigator;
    BrGrid: TDBControlGrid;
    Panel2: TPanel;
    GridDon: TDBControlGrid;
    TSResultat: TTabSheet;
    Panel3: TPanel;
    grResultat: TDBControlGrid;
    RapportBtn: TToolButton;
    SpeedButton1: TSpeedButton;
    Label1: TLabel;
    TSPhoto: TTabSheet;
    Panel4: TPanel;
    Panel5: TPanel;
    TSPublic: TTabSheet;
    ToolBar1: TToolBar;
    tbPhotoAjouter: TToolButton;
    tbPhotoEnlever: TToolButton;
    tbPhotoExporter: TToolButton;
    ToolButton11: TToolButton;
    ToolButton4: TToolButton;
    DBPlanchePhotoNavigator1: TDBPlanchePhotoNavigator;
    DBPlanche: TDBPlanchePhoto;
    GRDescription: TDBControlGridVert;
    TSInformations: TTabSheet;
    JPSplitter1: TJvNetscapeSplitter;
    JPSplitter2: TJvNetscapeSplitter;
    JPSplitter3: TJvNetscapeSplitter;
    TSLots: TTabSheet;
    paLotsHaut: TPanel;
    paLotsBas: TPanel;
    SplitterLots: TJvNetscapeSplitter;
    PCLots: TPageControlEx;
    TabSheet1: TTabSheet;
    grdetLot: TDBControlGridVert;
    JPSplitter4: TJPSplitter;
    TSExperimentation: TTabSheet;
    grLotsEssai: TDBControlGrid;
    TSLotsTraitements: TTabSheet;
    ToolBar3: TToolBar;
    TBAssistantTraitementLot: TToolButton;
    grLotsTraitement: TDBControlGrid;
    DBNavigTraitementLot: TDBNavigator;
    grLots: TDBControlGrid;
    dbnvgrDBNavigLot: TDBNavigator;
    procedure OKClick(Sender: TObject);
    procedure GrCloseUp(Sender: TObject; FieldName: String);
    procedure VoirTexteClick(Sender: TObject);
    procedure PCChanging(Sender: TObject;  var AllowChange: Boolean);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure RapportBtnClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure SetJPEGOptions(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure DBPlancheClick(Sender: TObject);
    procedure tbPhotoAjouterClick(Sender: TObject);
    procedure tbPhotoEnleverClick(Sender: TObject);
    procedure tbPhotoExporterClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure PCLotsChange(Sender: TObject);
    procedure dbnvgrDBNavigLotBeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure TBAssistantTraitementLotMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure grLotsTraitementCloseUp(Sender: TObject; FieldName: string);
    procedure SkrivMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  Protected
    function getCanModify: boolean; override;
    function GetModified : boolean; override;
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  private
    { Déclarations privées}
    FMad : TMADClotureEssai;
    ListeDon:TList;
    FPreviousTabSheet : TTabSheet;
    EditeurInformation : TEditeurModal;
    procedure ChoixDonneeChange(ListeDon: TList);
    function GetPhotoEnCours : TCustCtnParamHecPho50;
    procedure ChargeDescription;
    procedure ChargeImage;
    function EditeurObservationModified : boolean;
    procedure LoadInformationsTOB;
    procedure ActiveControlsLot;
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
  HeCtn,
{$ifdef usewptools}
  wpToolsInterface,
  WPrteDefs,
{$endif}
  DB,IdDictios,Dictios,DictiosCtrls,uEditeur,uExpertEtiquette,
  UMADTOB,UMadLogin,JPeg,Informations,constantes,ControlTools,
  CtnHecLot50Lib,CtnHEcSem50Lib,CtnHecPro50Lib,
  UMAP,ObjetsStatutLib,UMessagesDialogs, UDlgCreePhoto, UMADPHO;

procedure TDetTOB.InterpreteMessage(WParam,Lparam:Longint);
begin
  case WParam of
   WpRefreshPlanchePhoto :
     DBPlanche.Refresh;
   WpUpdateNodeLOT :
     if skriv.Enabled then
        ActiveControlsLot;
  end;
end;

function TDetTOB.EditeurObservationModified : boolean;
begin
  Result := false;
  if EditeurInformation <> nil then
     if EditeurInformation.WpRichText.modified then Result := true;
end;

procedure TDetTOB.OKClick(Sender: TObject);
var
  IdSociete : longint;
  IdTypeSociete : longint;

begin
  Perform(WM_NEXTDLGCTL, 0, 0);
  inherited;
  if MADTOB.TOB.Modified then
     begin
       MADTOB.TOB.TransferToDataset (MADTOB.BTOB);
     end;

  IDSociete := MADTOB.TOB.IdDistributeur;
  IdTypeSociete := idDic[diDicDistributeur];
  if IdSociete = 0 then
     begin
       IdSociete := MADTOB.TOB.IdObtenteur;
       IdTypeSociete := idDic[diDicObtenteur];
     end;
  try
    MADTOB.TOB.IdElement := Dictios.CreateNewItem (IdDic[DidicVarietes],MADTOB.TOB.IdElement,MADTOB.TOB.Nom,'',0,IdTypeSociete,IdSociete,0,true);
  except
  end;

  if not LectureSeule then
     begin
       if MADTOB.TOB.Modified then
          begin
            MADTOB.TOB.TransferToDataset (MADTOB.BTob);
          end;
     end;

  MADTOB.TOB.Store;
  if EditeurInformation <> nil then
     begin
       EditeurInformation.Mes.Identobj := MADTOB.TOB.IdentObj;
       if EditeurInformation.Mes.IdObjLoc = 0 then
          EditeurInformation.Mes.IdObjLoc := MADTOB.TOB.IdRecord;
//       EditeurInformation.Store;
     end;
//  inherited;
  if EditeurInformation <> nil then
     EditeurInformation.readOnly := true;
end;

function TdetTOB.GetModified : boolean;
begin
  Result := MadTOB.Tob.OneModified;
end;

procedure TDetTOB.GrCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  No.Enabled:=True;
end;

procedure TDetTOB.grLotsTraitementCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,MADTOB.setPRO);
end;

procedure TDetTOB.LoadInformationsTOB;
begin
  if EditeurInformation = nil then
     begin
  if PC.ActivePage = TSDescription then
     begin
        FormatFiche := TfPetit;
        if EditeurInformation = nil then
           begin
             EditeurInformation := TEditeurModal.Create (self);
             with EditeurInformation do
             begin
               BorderStyle := BsNone;
               Align := AlClient;
               parent := TSDescription;
               Panel2.Visible := false;
               IniManager.Open;
               IniManager.SetReadonly(true);
               Visible := true;
               Show;

             end;
           end;
        LoadInformationsTOB;
        EditeurInformation.WPRichText.SetFocus;
      end;
     end
   else
  if EditeurInformation <> nil then
     with EditeurInformation do
     begin
       Mes.IdentObj := MadTob.TOB.IdentObj;
       Mes.IdObjLoc := MadTob.TOB.IdRecord;
       Mes.Idrecord := MadTob.TOB.IdRecord;
       Mes.Load;
     end;
end;

procedure TDetTOB.VoirTexteClick(Sender: TObject);
var
  identobj : string;
  idObjLOC : longint;
begin
  inherited;
  IdentObj := MADTOB.TOB.IdentObj;
  IdObjLOC := MADTOB.TOB.Idrecord; //dans le cas de TOB
  SendMessage (Application.MainForm.handle,WM_SHOWEDITEURMODAL,Longint(IdentObj),IdobjLOC);
  //demande affichage fenêtre éditeur sur toute la fenêtre parente
end;

function TDetTOB.getCanModify: Boolean;
begin
  if PC.ActivePage = TSPhoto then
     Result := true
   else
     Result := MadLogin.Param.IsAdministrateur;
end;

procedure TDetTOB.ChoixDonneeChange(ListeDon: TList);
var
  i : integer;

begin
  inherited;
  if ListeDon.Count > 0 then
     begin
{$ifdef UseFIBFibPlus}
       with FMad.QNIV_MOY do
       begin
         Close;
         SelectSQL.Clear;
         SelectSQL.Add ('SELECT DISTINCT niv.IDENTOBJ, niv.IDOBJFACTEUR, niv.IDOBJNIVEAU,');
         SelectSQL.Add ('tys.DATEREALISATION, tys.NOM, tys.DECIMALE,syn.RISQUE, moy.VALEUR, moy.VALEURTEMOIN,');
         SelectSQL.Add ('bib.ANNEE,bib.DATESEMIS,bib.DATERECOLTE,bib.LIEUESSAI');
         SelectSQL.Add ('FROM HECNIV50 niv');
         SelectSQL.Add ('   INNER JOIN HECTYS50 tys');
         SelectSQL.Add ('   ON  (tys.IDENTOBJ = niv.IDENTOBJ)');
         SelectSQL.Add ('   INNER JOIN HECSYN50 syn');
         SelectSQL.Add ('   ON  (syn.IDENTOBJ = niv.IDENTOBJ)');
         SelectSQL.Add ('   AND (syn.IDOBJLISTE = tys.CLEFICHIER)');
         SelectSQL.Add ('   INNER JOIN HECMOY50 moy');
         SelectSQL.Add ('   ON  (moy.IDENTOBJ = niv.IDENTOBJ)');
         SelectSQL.Add ('   AND (moy.IDOBJLISTE = syn.IDOBJLISTE)');
         SelectSQL.Add ('   AND (moy.IDOBJFACTEUR = syn.IDOBJFACTEUR)');
         SelectSQL.Add ('   AND (moy.IDOBJNIVEAU = niv.IDOBJNIVEAU)');
         SelectSQL.Add ('   INNER JOIN HECBIB50 bib');
         SelectSQL.Add ('   ON  (bib.IDENTOBJ = niv.IDENTOBJ)');
         SelectSQL.Add ('WHERE');
         SelectSQL.Add ('(niv.CODENFACTEUR =:identobj)');
         SelectSQL.Add (' AND (');
         for i := 0 to Listedon.Count -1 do
         begin
           if i = ListeDon.Count -1 then
              SelectSQL.Add ('(tys.IDTYPEDONNEE ='+IntToStr (longint(ListeDon.Items[i]))+'))')
            else
              SelectSQL.Add ('(tys.IDTYPEDONNEE ='+IntToStr (longint(ListeDon.Items[i]))+') OR ');
         end;
         SelectSQL.Add ('ORDER BY bib.ANNEE DESC,niv.IDENTOBJ');

         Open;
       end;
      FMad.QNIV_MOY.Datasource := MADTOB.SBTOB;
      GrResultat.Datasource := FMad.DNIV_MOY;
{$endif}
     end;
end;

procedure TDetTOB.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TDetTOB.RapportBtnClick(Sender: TObject);
var
  Editeur : TEditeur;
  j,i : integer;
  s1,s2,s3,s4,s5 : string;
  NumImage : integer;
  obj : TCustomCtnObject;
  lotTmp : TCustCtnHecLot50;
  ProTmp : TCustCtnHecPro50;
  semTmp : TCustCtnHecSem50;
{$ifdef UseWpTools}
  TableAff  : TAfficheur;
{$endif}

begin
  inherited;
  with TExpertEtiquette.create (self) do
  try
    Caption := Caption + ' pour '+MadTOB.TOB.NOM;
//    edtUnite.ItemID := MadTPR.TPR.IDUNITEUSAGE;
    if ShowModal = mrOk then
       begin
         Editeur := TEditeur (SendMessage (Application.MainForm.Handle,wm_SHOWEditeur,0,longint (Caption)));
{$ifdef UseWpTools}
         TableAff := TAfficheur.Create (self);
         try
           with TableAff,Dictionnaires,MadTOB do
           begin
             semTmp := TCtnDataset(grDetLot.DataSource.Dataset).CtnObject as  TCustCtnHecSem50;
             if semTmp = nil then exit;
             lotTmp := MLot.ObjectItems[setLot.RecNo-1] as TCustCtnHecLot50;
             s1 := 'lot :'+LOTTmp.Annee+' - '+SemTmp.NumeroLot+' - '+LotTmp.LIEU;
             S2 := tob.AttributeByName ('IdObtenteur').AsDictioItem;
             if (tob.idObtenteur <> tob.idDistributeur) and (tob.idDistributeur <> 0) then
                s2 := s2+' - '+Tob.AttributeByName ('idDistributeur').AsDictioItem;

             S2 := s2+crlf+tob.AttributeByName ('IdSpecification').AsDictioItem;
             s3 := '';
             j := 0;
             if SemTmp <> nil then
                for i := 0 to SemTmp.CtnList.Count-1 do
                begin
                  Obj := semTmp.ObjectItems[i];
                  s3 := s3+obj.AttributeByName ('idproduit').AsDictioItem+' - '+
                        obj.AttributeByName ('dose').AsString+' '+
                        obj.AttributeByName ('idUnite').AsDictioItem;
                  inc(j);
                  if j = 2 then
                     begin
                       j := 0;
                       s3 := s3+lf
                     end
                   else
                     s3 := s3+tab;
                end;
             s4 := 'Itb  : '+DateToStr (now);
             ChangePage (10,7.4);
             ChangeMarges (1.5,0,0,0);

             NumImage := 0;
(*
             if pos ('X',idclassement) <> 0 then
                NumImage := 0
               else
             if pos ('C',idclassement) <> 0 then
                NumImage := 1
               else
             if pos ('T',idclassement) <> 0 then
                NumImage := 2;
*)
             for i := 0 to edtNbEtiquettes.AsInteger-1 do
             begin
               ChangeFontSize (16);
               AjouteFontStyle ([afsBold]);
               Ecrit (MadTOB.TOB.NOM);
               SupprimeFontStyle ([afsBold]);
               ChangeFontSize (7);
               Ecrit(s1);
               ChangeFontSize (10);
               AjouteFontStyle ([afsBold]);
               Ecrit(s2);
               SupprimeFontStyle ([afsBold]);
               ChangeFontSize (7);
               Ecrit(s3);
               ChangeFontSize (12);
               AjouteFontStyle ([afsBold]);
               Ecrit ('Qté : '+FloatToStr(edtVolume.Value)+' '+IdToLibelle (iddic[diDicUniteMesure],edtUnite.ItemID,''));
               SupprimeFontStyle ([afsBold]);
               ChangeFontSize (7);
               Ecrit (edtCommentaire.Lines.Text);
(*
               if ImageList <> nil then
                  EcritBitMap (ImageList, numImage);
*)
               Ecrit(s4);
               SautPage;
             end;
           end;
         except
         end;

         if TableAff.NombreLigne <> 0 then
            TableAff.Visualise(Editeur.WPRichText);

         TableAff.Free;
{$endif}
       end;
  finally
    free;
  end;
end;


procedure TDetTOB.SpeedButton1Click(Sender: TObject);
var
  FExpTobChoixDON : TExpTobChoixDON;
  i : integer;

begin
  inherited;
  FExpTobChoixDON := TExpTobChoixDON.Create(Self);
  FExpTobChoixDON.FNavette := ListeDon;
  if FExpTobChoixDON.ShowModal = mrok then
     begin
       FExpTobChoixDON.Free;
       Label1.Caption := '';
       for i := 0 to ListeDon.Count-1 do
         Label1.Caption := Label1.Caption+' - '+IntToStr (Longint(ListeDon.Items [i]));
       ChoixDonneeChange(ListeDon);
     end;
end;

procedure TDetTOB.PCChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  FPreviousTabSheet := PC.ActivePage;
(*
  if PC.ActivePage = tsDescription then
     begin
       if not Assigned (FMad) then
          begin
            FMad := TMADClotureEssai.Create (self);
          end;
       FMad.QNIV_MOY.Datasource := nil;

       FMad.QBIB_NIV.Datasource := MADTOB.SBTOB;
       FMad.QBIB_NIV.Open;
       FMad.QBIB_SYN_MOY.Open;

       BrGrid.Datasource := FMad.DBIB_NIV;
       GridDon.Datasource := FMad.DBIB_SYN_MOY;
     end
   else
  if PC.ActivePage = tsResultat then
     begin
       if not Assigned (FMad) then
          begin
            FMad := TMADClotureEssai.Create (self);
          end;
       FMad.QBIB_NIV.Datasource := nil;

       FMad.QNIV_MOY.Datasource := MADTOB.SBTOB;
       FMad.QNIV_MOY.Open;
       GrResultat.Datasource := FMad.DNIV_MOY;
     end
   else
*)
  if PC.ActivePage = tsEssais then
     begin
       BrGrid.Datasource := nil;
       GridDon.Datasource := nil;
       FMad.Free;
       FMad := nil;
     end
   else
  if PC.ActivePage = tsResultat then
     begin
       GrResultat.Datasource := nil;
       FMad.Free;
       FMad := nil;
     end
   else
  if PC.ActivePage = tsPhoto then
     begin
//       MadTOB.MPHO.CtnMasterSource := nil;
       FMad.Free;
       FMad := nil;
     end
   else
  if PC.ActivePage = tsLots then
     begin
       MadTOB.BLOTS.Close;
     end
end;

procedure TDetTOB.PCLotsChange(Sender: TObject);
begin
  inherited;
  if PCLots.ActivePage = tsExperimentation then
     begin
       if not MadTOB.LotBIB.Active then
          MadTOB.LOTBIB.Open;
     end

end;

procedure TDetTOB.PCChange(Sender: TObject);
begin
  inherited;
  LectureSeule := true;

  if PC.ActivePage = tsEssais then
     begin
       if not Assigned (FMad) then
          begin
            FMad := TMADClotureEssai.Create (self);
          end;
       FMad.QNIV_MOY.Close;
       FMad.QNIV_MOY.Datasource := nil;

       FMad.QBIB_NIV.Datasource := MADTOB.SBTOB;
       FMad.QBIB_NIV.Open;
       FMad.QBIB_SYN_MOY.Open;

       BrGrid.Datasource := FMad.DBIB_NIV;
       GridDon.Datasource := FMad.DBIB_SYN_MOY;
     end
   else
  if PC.ActivePage = tsResultat then
     begin
       if not Assigned (FMad) then
          begin
            FMad := TMADClotureEssai.Create (self);
            ChoixDonneeChange(ListeDon);
          end;
       FMad.QBIB_NIV.Close;
       FMad.QBIB_NIV.Datasource := nil;

       if ListeDon.Count > 0 then
          begin
            FMad.QNIV_MOY.Datasource := MADTOB.SBTOB;
            FMad.QNIV_MOY.Open;
            GrResultat.Datasource := FMad.DNIV_MOY;
          end;
     end
   else
  if PC.ActivePage = tsInformations then
     begin
       if EditeurInformation = nil then
          begin
            EditeurInformation := TEditeurModal.Create (self);
            with EditeurInformation do
            begin
              BorderStyle := BsNone;
              Align := AlClient;
              parent := TSInformations;
              Panel2.Visible := false;
              IniManager.Open;
              Visible := true;
              MES.CtnMasterSource := madtob.TOB;
              MES.CtnMasterFields := 'IdentObj;idrecord:IdObjLoc';
              Mes.LinkFieldbyName := true; //false;
              readonly := skriv.Enabled;
              Show;

            end;
          end;
        LoadInformationsTOB;
        EditeurInformation.WPRichText.SetFocus;
     end
   else
  if PC.ActivePage = tsDescription then
     begin
       FMad.Free;
       FMad := nil;
     end
   else
  if PC.ActivePage = tsPublic then
     begin
       FMad.Free;
       FMad := nil;
     end
   else
  if PC.ActivePage = tsPhoto then
     begin
       if MadPHO <> nil then
          begin
            MadPHO.BPHO.Datasource := MadTOB.STOB;
            MadPHO.BPHO.Open;
          end;

(*
       MadTOB.MPHO.IDENTOBJ := MadTOB.TOB.IdentObj;
       Update;
       MadTOB.MPHO.Load;
       MadTOB.SetParamPHO.Refresh;

       MadTOB.MPHO.CtnMasterSource := MadTOB.TOB;
//       FMad.Free;
//       FMad := nil;
*)
     end
   else
   if PC.ActivePage = TSLots then
     begin
       MADTOB.BLOTS.Open;
     end;
end;

procedure TDetTOB.FormDestroy(Sender: TObject);
begin
  BrGrid.Datasource := nil;
  GridDon.Datasource := nil;
  GrResultat.Datasource := nil;
  ListeDon.Free;
  inherited;
end;

procedure TDetTOB.FormCreate(Sender: TObject);
begin
  inherited;
  ListeDon := TList.Create;
  MADTOB.LOTBIB.DataSource := nil; //MADTOB.SBLOTS;
end;

procedure TDetTOB.ToolButton2Click(Sender: TObject);
begin
  inherited;
  if PC.ActivePage = tsResultat then
     with TQExport.Create (self) do
     begin
       Query := FMad.QNIV_MOY;
       ExportClipBoard;
       Free;
     end;
 end;

procedure TDetTOB.TBAssistantTraitementLotMouseDown(Sender: TObject; Button: TMouseButton;  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.ObjTemp := (grLotsTraitement.Datasource.Dataset as TCtnDataset).CtnObject;//MADTOB.PRO;

end;

procedure TDetTOB.SetJPEGOptions(Sender: TObject);
var
  Temp: Boolean;
  Obj : TCustCtnParamHecPho50;

begin
(*
  Temp := DBImage.Picture.Graphic is TJPEGImage;
  if Temp then
    with TJPEGImage(DBImage.Picture.Graphic) do
    begin
      PixelFormat := TJPEGPixelFormat(Self.PixelFormat.ItemIndex);
      Scale := TJPEGScale(Self.Scale.ItemIndex);
      Grayscale := Boolean(Colorspace.ItemIndex);
//      Performance := TJPEGPerformance(Self.Performance.ItemIndex);
//      ProgressiveDisplay := Self.ProgressiveDisplay.Checked;
      Obj := GetPhotoEnCours;
      if Assigned (Obj) then
         Obj.Scale := longint(Scale);
      DBImage.Scale := Scale;
    end;
//  ProgressiveDisplay.Enabled := Temp
//    and TJPEGImage(DBImage.Picture.Graphic).ProgressiveEncoding;
//  DBImage.IncrementalDisplay := IncrementalDisplay.Checked;
*)
end;

procedure TDetTOB.DBNavigator1BeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TDetTOB.dbnvgrDBNavigLotBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  grLots.EndEdit;
  inherited;
    case Button of
    nbInsert :
      begin
        try
          GrLots.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.First;
          TDBNavigator(sender).Datasource.Dataset.Insert;
        except
        end;
          Abort;
      end;
  end;


end;

procedure TDetTOB.ToolButton4Click(Sender: TObject);
var
  Obj : TCustCtnParamHecPho50;

begin
  inherited;
(*
  if MadTOB.setParamPHO.State in [dsInsert,dsEdit] then
     MadTOB.setParamPHO.Post;
  if MadTOB.setParamPHO.RecordCount = 0 then
     begin
       MessageErreur (LoadResString(@ids_ImportePhoto));
       exit;
     end;
  MAP.ChargerImage.Execute;
  if MAP.ChargerImage.FileName = '' then exit;
  Obj := GetPhotoEnCours;
  try
    Obj.LoadFromFile(MAP.ChargerImage.Filename);
  except
    on EInvalidGraphic do;
//      DBImage.Picture.Graphic := nil;
  end;
  MadTOB.SetParamPHO.Refresh;
  SetJPEGOptions(Self);
*)
end;

function TDetTOB.GetPhotoEnCours : TCustCtnParamHecPho50;
begin
(*
  if MadTOB.setParamPHO.State in [dsInsert,dsEdit] then
     begin
       Result := MadTOB.setParamPHO.InsertedObject as TCustCtnParamHecPHO50;
       if Result = nil then
          Result:=(MadTOB.setParamPHO.CtnObject.ObjectDetails[MadTOB.SetParamPHO.RecNo-1] As TCustCtnParamHecPHO50);
     end
   else
     Result:=(MadTOB.setParamPHO.CtnObject.ObjectDetails[MadTOB.SetParamPHO.RecNo-1] As TCustCtnParamHecPHO50);
*)
end;

procedure TDetTOB.ToolButton5Click(Sender: TObject);
var
  Obj : TCustCtnParamHecPho50;

begin
  inherited;
(*
  if MadTOB.setParamPHO.State in [dsInsert,dsEdit] then
     MadTOB.setParamPHO.Post;
  if MadTOB.setParamPHO.RecordCount = 0 then
     begin
       MessageErreur (LoadResString(@Ids_ExportePhoto));
       exit;
     end;
  MAP.ExporterImage.Execute;
  if MAP.ExporterImage.FileName = '' then exit;
  Obj := GetPhotoEnCours;
  try
    Obj.IMAGE.SaveToFile(MAP.ExporterImage.Filename);
  except
  end;
*)
end;

procedure TDetTOB.DBPlancheClick(Sender: TObject);
begin
  inherited;
  ChargeDescription;
end;

procedure TDetTOB.ChargeDescription;
var
  OldRecno : longint;
  NewRecno : longint;

begin
  //Ajt 21.02.2011 : si pas de photo, si on clique sur l'image : message d'erreur.
  if not assigned(MADPHO)then
  exit;

  with MADPHO do
     with BPHO do
     begin
       DisableControls;
       OldRecno := Recno;
       NewRecno := DBPlanche.GetPhotoEnCours;

       if NewRecno <= RecordCount then
          begin
            Recno := NewRecno;
            PHO_DESC.idrecord := FieldByName ('Idrecord').AsInteger;
            PHO_DESC.IdentObj := FieldByName ('identobj').AsString;
            PHO_DESC.IdObjloc := FieldByName ('idobjloc').AsInteger;
            PHO_DESC.IdObj := FieldByName ('idobj').AsInteger;
            PHO_DESC.Load;
            Recno := OldRecno;
          end
        else
          PHO_DESC.ClearContent;
          EnableControls;
          PHO_DESC.Refresh;
     end;
end;

procedure TDetTOB.tbPhotoAjouterClick(Sender: TObject);
var
  dlgCreePhoto : TdlgCreePhoto;

begin
  inherited;
  if not tbPhotoAjouter.Enabled then exit;
  if not MAP.ChargerImage.Execute then exit;

  if MAP.ChargerImage.FileName = '' then exit;
  MAP.ChargerImage.InitialDir := ExtractFilePath(MAP.ChargerImage.Filename);

  try
//    MADPHO.ChargerPhoto (MAP.ChargerImage.FileName);
  except
  end;

  dlgCreePhoto := TdlgCreePhoto.Create (self);
  dlgCreePhoto.PHODataset := MadPHO.SetPHO_VUE;
  dlgCreePhoto.PHO := MadPHO.PHO_VUE;
  dlgCreePhoto.Datasource.DataSet := MadPHO.SetPHO_VUE;
  try
    if dlgCreePhoto.ShowModal = mrOk then
       begin
//         MADPHO.AjouterPhotoEnCours;
         DBPlanche.Refresh;
       end;
  finally
    dlgCreePhoto.Free;
  end;
end;

procedure TDetTOB.tbPhotoEnleverClick(Sender: TObject);
begin
  inherited;
//  MADPHO.SupprimerPhoto (DBPlanche.GetPhotoEnCours);
end;

procedure TDetTOB.tbPhotoExporterClick(Sender: TObject);
begin
  inherited;
  ChargeImage;
  if MAP.ExporterImage.Execute then
     begin
       if MAP.ExporterImage.FileName = '' then exit;
       MAP.ExporterImage.InitialDir := ExtractFilePath(MAP.ExporterImage.Filename);
       try
         MADPHO.PHO_VUE.IMAGE.SaveToFile(MAP.ExporterImage.Filename);
//         MADPHO.EcritJournalUsage;
       except
       end;
     end;
end;

procedure TDetTOB.ChargeImage;
var
  OldRecno : longint;
  NewRecno : longint;

begin
  with MADPHO do
     with BPHO do
     begin
       DisableControls;
       OldRecno := Recno;
       NewRecno := DBPlanche.GetPhotoEnCours;
       if NewRecno <= RecordCount then
          begin
            Recno := NewRecno;
            PHO_VUE.IdentObj := FieldByName ('identobj').AsString;
            PHO_VUE.IdObjLoc := FieldByName ('idObjLoc').AsInteger;
            PHO_VUE.IdObj := FieldByName ('idObj').AsInteger;
            PHO_VUE.Load;
            if PHO_VUE.Modified then
               begin
                 PHO_VUE.IMAGE.Clear;
                 PHO_VUE.Refresh;
               end;
            PHO_VUE.Load;
            Recno := OldRecno;
          end
        else
          PHO_VUE.ClearContent;
       EnableControls;
       PHO_VUE.Refresh;
     end;
end;

procedure TDetTOB.SkrivClick(Sender: TObject);
begin
  inherited;
  if EditeurInformation <> nil then
     EditeurInformation.readOnly := false;
end;

procedure TDetTOB.SkrivMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  ActiveControlsLot;
end;

procedure tDetTOB.ActiveControlsLot;
begin
  ReadOnlyControls ([grDetLot,DBNavigTraitementLot,grLotsTraitement,TBAssistantTraitementLot],grLots.Datasource.Dataset.RecordCount = 0);
  EnableControls ([DBNavigTraitementLot,TBAssistantTraitementLot],grLots.Datasource.Dataset.RecordCount <> 0);
end;

procedure TDetTOB.NOClick(Sender: TObject);
begin
  inherited;
  if EditeurInformation <> nil then
     EditeurInformation.readOnly := true;
  if (MadTOB.TOB.OneModified)  or EditeurObservationModified then
      begin
        if MessageDlg('Quitter sans sauver les modifications ?',mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
           exit;
      end;
end;

procedure TDetTOB.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := TSDescription;
end;

end.
