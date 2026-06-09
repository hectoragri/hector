{ 31/07/2006 17:44:58 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 26/06/2006 17:47:32 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 20/04/2006 16:56:08 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 16/03/2006 18:50:48 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 16:02:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 23/08/2005 17:55:16 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 22/08/2005 18:52:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 13/05/2005 18:26:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:36:32 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 13/05/2004 13:40:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/01/2004 15:13:40 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/11/2003 10:29:25 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/04/2003 11:58:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UDetBIB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uAform,UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,UMAD,
  Grids, dbgridsVert, dbGridVertPlus,Umessages, HeCtn, CtnHecExp50Lib,
  CtnHecAdr50Lib, CtnHecBib50Lib, DBGrids, dbGridPlus, Db, CtnHecPar50lib,
  CtnHecIar50Lib, CtnTreeView, slstbox, IniManager, JPSplitr, Yearplan,
  JvDBControls,Informations,
  HEYearPlanner,PageControlEx, JvExDBGrids, JvDBGrid, TeeProcs, TeEngine,
  Chart, uFramSig,
  ufrmDrawEngine, ufrmDrawEnginePropEdit,
  dfsSplitter;

type
  TDetBIB = class(TADetSimple)
    LPAR: TCtnObjectList;
    IAR: TCtnHECIAR50;
    PAR: TCtnHECPAR50;
    SetPAR: TCtnDataSet;
    setInfoCal: TCtnDataSet;
    DSInfoCal: TDataSource;
    btnAgrandir: TToolButton;
    PC: TPageControlEx;
    TSFicheEssai: TTabSheet;
    Gessai: TDBControlGridVert;
    TSExperimentateur: TTabSheet;
    GrEXP: TDBControlGridVert;
    PCAdresse: TPageControlEx;
    AdresseMaison: TTabSheet;
    GrAex: TDBControlGridVert;
    AdresseIndemnite: TTabSheet;
    GrAI: TDBControlGridVert;
    TSParcelleExp: TTabSheet;
    GrParcelle: TDBControlGridVert;
    JPSplitter3: TJPSplitter;
    TSInformation: TTabSheet;
    InfoLB: TSectionListBox;
    TSCalendrier: TTabSheet;
    PanelCalendrier: TPanel;
    JPSplitter1: TJPSplitter;
    Calendrier: THEYearPlanner;
    PCCal: TPageControlEx;
    TSDetailCal: TTabSheet;
    GRCalendrier: TDBControlGridVert;
    TSInfoCal: TTabSheet;
    GrInfoCal: TDBControlGridVert;
    JPSplitter2: TJPSplitter;
    PanelListe: TPanel;
    GrListeCalendrier: TDBControlGrid;
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    NAVIG: TDBNavigator;
    TSMeteo: TTabSheet;
    PCParcelle: TPageControlEx;
    TSCarte: TTabSheet;
    frmSig: TframeSig;
    TSPlan: TTabSheet;
    PanelPlan: TPanel;
    dfsSplitter1: TdfsSplitter;
    frmDrawEnginePropEdit: TfrmDrawEnginePropEdit;
    frmDrawEngine: TfrmDrawEngine;
    TSParcelle: TTabSheet;
    procedure OKClick(Sender: TObject);
    procedure GessaiRowExit(Sender: TObject);
    procedure GrEXPRowExit(Sender: TObject);
    procedure GrAexRowExit(Sender: TObject);
    procedure GrAIRowExit(Sender: TObject);
    procedure GessaiEnter(Sender: TObject);
    procedure GrEXPCloseUp(Sender: TObject; FieldName: String);
    procedure GessaiCloseUp(Sender: TObject; FieldName: String);
    procedure PCChange(Sender: TObject);
    procedure CtnTVClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure GessaiExit(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure GRCalendrierCloseUp(Sender: TObject; FieldName: String);
    procedure PCCalChange(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure CalendrierDblClick(StDays, EnDays, StMonth,EnMonth: Integer);
    procedure FormShow(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure btnAgrandirClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
  protected
    function getCanModify:Boolean; override;
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
    procedure CutCtnLink;
    function GetModified : boolean; override;
  private
    { Déclarations privées}
    OldIdentObj : string;
    DescObj : TCustomCtnObject;
    procedure ChargeInfoCal;
    procedure ChargeInfoGIS;
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
  Constantes,ObjetsStatutLib, UMAP, CtnHecCal50Lib,DictiosCtrls,CtnHecLoc50Lib,DBDateTime,
  uMadLoginHector,UMADLoc, UMADExp, uMADGis,ControlTools;

procedure TDetBIB.InterpreteMessage(WParam,Lparam:Longint);
var
 obj:TCustCtnHecCal50;

begin
  case Wparam of
    WpDetruitDispositif : //Code du msg de destruction du dispositif
       with Mad.Ess do
       begin //l'objet se charge en entier pour le suppress après
         Suppress;
         SendMessage(Application.MainForm.Handle,WM_UpdateTreeView,0,0)
       end;

    WpChargeBlocDefEssai :  //Message systématique de toute façon
      begin
        CutCtnLink;
        if PC.ActivePage = TSInformation then
           begin
             MADLoc.LOC.AsListItems (InfoLB); //Remplit le TreeView
           end;

        Mad.Ess.IdentObj := Mad.Bib.IdentObj;

        TSExperimentateur.TabVisible := Mad.Bib.IdentObjEx <> '';
        TSParcelle.TabVisible := TSExperimentateur.TabVisible;

        if Mad.BIB.IdentObjParc = Mad.BIB.IdentObj then
           begin
             if PC.ActivePage = TSParcelle then
                PC.ActivePage := TSFicheEssai;
           end;

        if Mad.BIB.IdentObjParc <> '' then
           begin
             TSParcelle.TabVisible := Mad.BIB.IdentObjParc <> Mad.BIB.IdentObj;
             TSParcelleExp.TabVisible := Mad.BIB.IdentObjParc <> Mad.BIB.IdentObj;
           end;
           
//        TSMeteo.TabVisible := Mad.BIB.IdentObjParc <> Mad.BIB.IdentObj;
        TSMeteo.TabVisible := false;

        if TSParcelle.tabvisible then
           begin
             if PC.ActivePage = TSParcelle then
                begin
                  ChargeInfoGIS;
                end;
           end;

         EnableControls ([skriv],MadLoginHector.param.HaveRight(Mad.BIB.CodeRegion));
      end;
    wpRefreshPlanner :
      begin
        Calendrier.RefreshPlanner;
        Calendrier.Invalidate;
      end;
    wpInsertPlanner :
      begin
        if MAD.setCAL.State = dsInsert then
             Obj := MAD.setCAL.InsertedObject as TCustCtnHecCAL50
           else
             Obj:=(MAD.LCAL.ObjectItems[MAD.SetCAL.RecNo-1] As TCustCtnHecCAL50);

        Obj.DateDebut := StrToDate (Calendrier.StrStartDate);
        Obj.DateFin := StrToDate (Calendrier.StrEndDate);
      end;
    wpScrollPlanner :
      begin
        if MAD.setCAL.State = dsInsert then
             Obj := MAD.setCAL.InsertedObject as TCustCtnHecCAL50
           else
             Obj:=(MAD.LCAL.ObjectItems[MAD.SetCAL.RecNo-1] As TCustCtnHecCAL50);

        if Obj.IDSOURCE = IdSourceNull then
           begin
             GrCalendrier.ReadOnly := false;
             GrListeCalendrier.ReadOnly := false;
           end
         else
           begin
             GrCalendrier.ReadOnly := true;
             GrListeCalendrier.ReadOnly := false;
           end;
      end;
  end;
end;

procedure TDetBIB.ChargeInfoGIS;
begin
  frmsig.GisReadWrite.DataSet:= MADGis.setShapeInfo;
  frmSig.ShapesObject := madGis.MShape;
  frmSig.ShapeInfo := madGis.ShapeInfo;
  frmSig.IdentObj := Mad.BIB.IdentObjParc; //Mad.PAR.IdentObjPar;
  frmSig.IdObjLoc := 0; //Mad.PAR.IdObj;
  frmSig.ShowGisImage;

(*
  frmsig.GisReadWrite.DataSet:= MADGis.setShapeInfo;
  frmSig.ShapesObject := madGis.MShape;
  frmSig.ShapeInfo := madGis.ShapeInfo;
  frmSig.IdentObj := Mad.PAR.IdentObjPar;
  frmSig.IdObjLoc := Mad.PAR.IdObj;
  frmSig.ShowGisImage;
*)

  MadGis.DrawEngine.IdentObj := Mad.BIB.IdentObjParc; //Mad.PAR.IdentObjPar;
  MadGis.Drawengine.IdObjLoc := 0; //Mad.PAR.IdObj;
  MadGis.DrawEngine.Load;
  MadGis.DrawEngine.IdentObj := Mad.BIB.IdentObjParc; //Mad.PAR.IdentObjPar;
  MadGis.Drawengine.IdObjLoc := 0; //Mad.PAR.IdObj;
  frmDrawEngine.LoadFromCtnObject(MadGis.DrawEngine);

end;

function TDetBIB.GetModified : boolean;
begin
  Result := MAD.Bib.OneModified;
end;

procedure TDetBIB.OKClick(Sender: TObject);
var
  st : string;

begin
  if MAD.ADR.Modified then
     begin
       St:='';
       if Trim (MAD.ADR.Denomination)='' then
          st:=''
        else
          St := Trim(MAD.ADR.Denomination)+' ';
       St := St + MAD.ADR.Nom+' '+MAD.ADR.Prenom+' '+MAD.ADR.Commune;
       St := Trim(St);
       if St <> MAD.EXP.Experimentateur then
          begin
            MAD.EXP.Experimentateur:= St;
            MAD.EXP.Modified := true;
          end;
     end;
  if MAD.Bib.Modified then
     begin
       MAD.BIB.TransferToDataset (MAD.BBib);
     end;
   Mad.Store (Mad.Bib);

  if frmSig.identobj <> '' then
  with MadGis do
  begin
    if (MShape.IdentObj = frmsig.IdentObj) and
       (MShape.IdObjLoc = frmsig.IdObjLoc) then
       begin
         MShape.modified := true;
         try
           MShape.StoreFromGIS(frmsig.GISReadWrite,ShapeInfo);
           MShape.Store;
         except
         end;
       end;

       if (DrawEngine.IdentObj = Mad.BIB.IdentObjParc) and
          (Drawengine.IdObjLoc = 0) then
          begin
            frmDrawEngine.StoreToCtnObject(DrawEngine);
            DrawEngine.Store;
          end;
  end;
  frmSig.ReadOnly := true;
  inherited;
end;

procedure TDetBIB.GessaiRowExit(Sender: TObject);
begin
  inherited;
  if GEssai.ReadOnly then exit;
  NO.Enabled:=true;
end;

procedure TDetBIB.GrEXPRowExit(Sender: TObject);
begin
  inherited;
  if gessai.readonly then exit;
  NO.enabled:=TRUE;
end;

procedure TDetBIB.GrAexRowExit(Sender: TObject);
begin
  inherited;
  if gessai.readonly then exit;
  No.enabled:=True;
end;

procedure TDetBIB.GrAIRowExit(Sender: TObject);
begin
  inherited;
  if gessai.readonly then exit;
  no.enabled:=true;
end;


procedure TDetBIB.GessaiEnter(Sender: TObject);
begin
  inherited;
  MessageEtatObjet (MAD.BIB);
end;

procedure TDetBIB.GessaiCloseUp(Sender: TObject; FieldName: String);
var
 rec:integer;

begin
  inherited;
  if (Sender is TDBLookUpComboBoxExper) then //Champ IdentObjEx
     begin
       MAD.EXP.IdentObj := TDBLookUpComboBoxExper(Sender).KeyValue;
       MAD.EXP.LoadWithOutMasterSource; //Reloade l'objet
       MAD.BIB.IdentObjParc := MAD.BIB.IdentObj;
       MAD.BIB.Parcelle := 'Essai '+copy (MAD.Bib.IdentObj,3,5);
       MAD.BIB.Modified := true;
       TSExperimentateur.TabVisible := true;
       TSParcelle.TabVisible := TSExperimentateur.TabVisible;
       MAD.IAR.IdentObj := MAD.EXP.IdentObj;
       MAD.IAR.LoadWithoutMasterSource;
//       PC.ActivePage := TSEssai;

     end;
  if (sender is TDBCtnLookupParcelle) then
      with sender As TDBCtnLookupParcelle do
      begin
        if trim(MAD.BIB.IdentObjEx)= '' then
           begin
             exit; //sécu
           end ;
        rec := ListSource.DataSet.RecNo-1; //Attention! RecNo Commence à 1
        if rec < 0 then exit;//vide
        MAD.BIB.Parcelle := ListSource.DataSet.FieldByname('nom').AsString;
        MAD.Bib.IdentObjParc := ListSource.DataSet.FieldByname('IdentObjPar').asString;
      end;
end;

procedure TDetBIB.GrEXPCloseUp(Sender: TObject; FieldName: String);
var
  St:string;
  S : string;

begin
  inherited;
  if AnsiComparetext (FieldName,'IdAdresse') = 0 then
     begin   //Actualise grille adresse
       S := TDBLookUpComboBoxIdAdresse(Sender).KeyValue;
       if S <> '' then
          begin
            MAD.ADR.IdAdresse:= StrToInt(S);
            if MAD.EXP.IdPaiement = 0 then
               MAD.EXP.IdPaiement := MAD.ADR.IdAdresse;
            MAD.ADR.LoadWithoutMasterSource;
            St:='';
            IF Trim(MAD.ADR.Denomination)='' Then
               st:=''
             else
               St := Trim(MAD.ADR.Denomination)+' ';
            St := St + MAD.ADR.Nom+' '+MAD.ADR.Commune;
            MAD.EXP.Experimentateur := St;
            MAD.EXP.Refresh;
            MAD.EXP.Modified := true;
          end;
     end
    else
     if AnsiComparetext (FieldName,'IdPaiement') = 0 then
        begin   //Actualise grille adresse
          S := TDBLookUpComboBoxIdAdresse(Sender).KeyValue;
          if S <> '' then
             begin
               MAD.ADRI.IdAdresse:= StrToInt(S);
               if MAD.EXP.IdAdresse = 0 then
                  begin
                    MAD.EXP.IdAdresse := MAD.ADRI.IdAdresse;
                    MAD.EXP.Refresh;
                  end;
               MAD.ADRI.LoadWithoutMasterSource;
             end;
        end;
end;

function TDetBIB.getCanModify: Boolean;
begin
  Result:=TRUE; //accès modifs sans condition
end;

procedure TDetBIB.CutCtnLink;
begin
  with MAD,MADLoc do
  case PC.ActivePage.PageIndex Of
    0 : begin //Débranche tout
          EXP.CtnMasterSource := nil;
          if IdMasterLoc <> 'BIB' then
             LLOC.CtnMaster := nil;
          MCAL.CtnMasterSource := nil;
        end;
    1 : begin  //débranche LOC et CAL
          if IdMasterLoc <> 'BIB' then
             LLOC.ctnMaster := nil;
          MCAL.CtnMasterSource := nil;
        end;
    2 : begin //débranche EXP et CAL
          EXP.CtnMasterSource := nil;
          MCAL.CtnMasterSource := nil;
        end;
    3 : begin //débranche EXP et LOC
          if IdMasterLoc <> 'BIB' then
             LLOC.ctnMaster := nil;
          EXP.CtnMasterSource := nil;
        end;
    4 : begin //débranche EXP et LOC
          if IdMasterLoc <> 'BIB' then
             LLOC.ctnMaster := nil;
          EXP.CtnMasterSource := nil;
        end;
  end;
end;

procedure TDetBIB.CtnTVClick(Sender: TObject);
begin
  inherited;
  if MadLoc.LLOC.count=0 then exit;
end;

procedure TDetBIB.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  with MAD do
  begin
    EXP.CtnMasterSource := nil;
    MadLoc.LLOC.CtnMaster := nil;
  end;
end;

procedure TDetBIB.GessaiExit(Sender: TObject);
begin
  inherited;
  MessageEtatObjet (MAD.BIB);
end;

(*
procedure TDetBIB.SetGrandFormat;
begin
  if FFormat = 9 then exit;
  SendMessage (Application.mainForm.Handle,WM_SETARRANGEMENT,0,9);
  FFormat:=9;
end;

procedure TDetBIB.SetPetitFormat;
begin
  SendMessage (Application.MainForm.handle,WM_SETARRANGEMENT,0,4);
  FFormat:=4;
end;
*)

procedure TDetBIB.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrListeCalendrier.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TDetBIB.GRCalendrierCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if (AnsiComparetext (FieldName,'DateDebut') = 0) or
     (AnsiComparetext (FieldName,'DateFin') = 0) then
     begin
       if Sender is TDBDateTimePicker then
          TDBDateTimePicker(Sender).UpdateData (Sender);
       with MAD.setCAL do
       begin
         if FieldByName ('DATEFIN').AsDateTime < FieldByName ('DATEDEBUT').AsDateTime then
            begin
              FieldByName ('DATEFIN').AsDateTime := FieldByName ('DATEDEBUT').AsDateTime;
            end;
       end;
       Calendrier.SetCal (MAD.MCal);
     end
   else
  if AnsiComparetext (FieldName,'IDTYPEOPERATION') = 0 then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData (Sender);
       with MAD.setCAL do
         FieldByName ('Couleur').AsInteger := CouleurOperation (FieldByName ('IDTYPEOPERATION').AsInteger);
     end;
end;

procedure TDetBib.ChargeInfoCal;
var
  ObjCal : TCustCtnHecCal50;
  Loc     : TCustCtnHecLoc50;

begin
  if MAD.setCAL.State = dsInsert then
     ObjCal := MAD.setCAL.InsertedObject as TCustCtnHecCAL50
   else
     ObjCal := (MAD.LCAL.ObjectItems[MAD.SetCAL.RecNo-1] As TCustCtnHecCAL50);

   if Assigned (DescObj) then
      Descobj.Free;

   Loc := TCustCtnHecLoc50.Create (self);
   Loc.IdInformation := ObjCal.IDINFORMATION;
   if Assigned (Loc) then
      DescObj := Loc.CreateObjectInfo (self);
    try
    if Assigned (DescObj) then
       with DescObj do
       begin
         CreateDataset := true;
//         CreateCtnLink := true;
//         CtnMasterSource := Loc;
//         CtnMasterfields := 'Identobj;IdObjLoc;';
         Modified := true;
         Locate ('idrecord',ObjCal.IDRECORDSOURCE);
       end;
    finally
      Loc.Free;
    end;
end;

procedure TDetBIB.PCCalChange(Sender: TObject);
begin
  inherited;
  if PCCal.ActivePage = TSInfoCal then
     begin
       ChargeInfoCal;
     end
   else
     begin
     end;
end;

procedure TDetBIB.ToolButton4Click(Sender: TObject);
var
  i : integer;

begin
  inherited;
  // Dates provenant de BIB
  if MAD.BIB.DateSemis > 10 then
     MAD.MCAl.AddDate (IdSemis,IdBetteraveSucriere,0,idsourceBIB,MAD.BIB.IdRecord,MAD.BIB.DateSemis,MAD.BIB.DateSemis,'Semis essai');
  if MAD.BIB.DateRecolte > 10 then
     MAD.MCAl.AddDate (IdRecolte,IdBetteraveSucriere,0,idsourceBIB,MAD.BIB.IdRecord,MAD.BIB.DateRecolte,MAD.BIB.DateRecolte,'Récolte essai');

  // Dates provenant de TYP
  MAD.Ess.ChargeListeDonnee;
  for i := 1 to MAD.Ess.Donnees.CountElement do
  begin
    if MAD.Ess.Donnees[i].DateRealisation > 10 then
       MAD.MCAl.AddDate (IdObservations,0,0,idsourceTYP,MAD.Ess.Donnees[i].IdRecord,MAD.Ess.Donnees[i].DateRealisation,MAD.Ess.Donnees[i].DateRealisation,MAD.Ess.Donnees[i].LibelleDonnee);
  end;

  // Dates provenant de LOC et autres ...
  MadLoc.IdMasterLOC := 'BIB';
  MADLoc.LLOC.CtnMaster := MAD.BIB;
  if MAD.BIB.IdentObj <> OldIdentObj then
     begin
// Attention recharge MCAL
//       MAD.BIB.Load;
//       MAD.LOC.AsListItems(InfoLB); //Remplit le TreeView
       OldIdentObj := MAD.BIB.IdentObj;
     end;

  for i := 0 to MADLoc.LOC.CountElement -1 do
  begin
  end;

  Calendrier.SetCal (MAD.MCal);
end;

procedure TDetBIB.CalendrierDblClick(StDays, EnDays, StMonth, EnMonth: Integer);
var
  Rec : integer;
begin
  inherited;
  GrListeCalendrier.UnselectAll;
  Rec := MAD.MCal.Locate (StrtoDate (Calendrier.StrCurrentDate));
  if Rec <> -1 then
     MAD.SetCal.Recno := Rec+1;
//  MAD.SetCAL.Locate ('DateDebut',StrtoDate (Calendrier.StrCurrentDate),[]);

end;

procedure TDetBIB.PCChange(Sender: TObject);
begin
  inherited;
  with MAD,MadLoc Do
  if PC.ActivePage = TSFicheEssai then
     begin //Débranche tout
        FormatFiche := TfPetit;
      end
    else
  if PC.ActivePage = TSExperimentateur then
     begin  //Branche EXP
        FormatFiche := TfPetit;
        ConnecteExperimentateur;
      end
    else
  if PC.ActivePage = TSInformation then
     begin //Branche LOC
        FormatFiche := TfPetit;
        MadLoc.IdMasterLOC := 'BIB';
        LLOC.CtnMaster := BIB;
        if BIB.IdentObj <> OldIdentObj then
           begin
             BIB.Load;
             LOC.AsListItems(InfoLB); //Remplit le TreeView
             OldIdentObj := BIB.IdentObj;
           end;
      end
    else
  if PC.ActivePage = TSCalendrier then
     begin //Branche Calendrier
        FormatFiche := TfGrand;
        Update;
        MCAL.CtnMasterSource := BIB;
        MCAL.CtnMasterFields := 'IDENTOBJ;';
        if MCAL.IdentObj <> BIB.IdentObj then
           begin
             MCAL.IdentObj := BIB.IdentObj;
             MCAL.LoadWithOutMasterSource; //Reloade l'objet
           end;
        Calendrier.SetCal (MCal);
      end
    else
  if PC.ActivePage = TSParcelle then
     begin
       ChargeInfoGIS;

     end;
end;

procedure TDetBIB.PCChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
//
end;

procedure TDetBIB.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := TSFicheEssai;
  formatFiche := Tfpetit;
  EnableControls ([skriv],MadLoginHector.param.HaveRight(Mad.BIB.CodeRegion));

  if (Mad.BIB.IdentObjParc <> '') and (Mad.BIB.IdentObjParc <> Mad.BIB.IdentObj) then
     begin
       TSMeteo.TabVisible := true;
       TSParcelleExp.TabVisible := true;
       TSParcelle.TabVisible := true;
(*
       frmsig.GisReadWrite.DataSet:= MADGis.setShapeInfo;
       frmSig.ShapesObject := madGis.MShape;
       frmSig.ShapeInfo := madGis.ShapeInfo;

*)

     end
   else
     begin
       TSMeteo.TabVisible := false;
       TSParcelleExp.TabVisible := false;
       TSParcelle.TabVisible := false;
     end;
  frmDrawEngine.PropEditForm :=Self.frmDrawEnginePropEdit;
end;

procedure TDetBIB.SkrivClick(Sender: TObject);
begin
  inherited;
  frmSig.ReadOnly := false;
end;

procedure TDetBIB.NOClick(Sender: TObject);
begin
  inherited;
  frmSig.ReadOnly := true;
end;

procedure TDetBIB.btnAgrandirClick(Sender: TObject);
begin
  inherited;
  If FormatFiche = TfPetit then
     FormatFiche := TfGrand
   Else
    FormatFiche := TfPetit;
end;

procedure TDetBIB.FormDestroy(Sender: TObject);
begin
  frmSig.ShapesObject := nil;
  frmSig.ShapeInfo := nil;
  frmsig.GisReadWrite.DataSet:= nil;
  inherited;
end;


end.
