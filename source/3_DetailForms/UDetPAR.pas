{ 11/02/2015 23:50:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 02/06/2014 13:02:01 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 27/05/2014 23:08:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2014 18:52:24 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 26/05/2014 23:30:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.176)  }
{ 26/05/2014 16:08:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.176)  }
{ 01/04/2014 20:54:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/10/2013 23:27:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/08/2013 22:23:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 23:51:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/05/2012 21:40:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/02/2011 23:41:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 04/01/2011 22:51:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 02/01/2011 00:50:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 15/12/2010 23:11:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/12/2010 00:16:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/06/2010 00:43:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/05/2010 21:08:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 11/06/2008 18:49:15 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 27/05/2008 13:25:49 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 14/03/2007 22:27:10 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 28/09/2006 18:38:16 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit UDetPAR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uAform,UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  UMessages,HeCtn, CtnHecPar50lib, Grids, dbgridsVert, dbGridVertPlus, Spin, DBGrids,
  dbGridPlus, CtnTreeView, IniManager,
//  slstbox,
  JPSplitr, PageControlEx,
  JvExDBGrids, JvDBGrid,Informations, ImgList, GISShape, GISImage,
  Constantes,SVOLegend,DataFields,UModalEditeur,CtnHecLoc50Lib, 
  uFramSig, Menus, GISReadWrite, SVODataGrid,
//  dfsSplitter,
  ufrmDrawEngine, ufrmDrawEnginePropEdit, OleCtrls, SHDocVw,
  uFrrameGoogleMap, JvExExtCtrls, JvNetscapeSplitter;

type
  TDetPAR = class(TADetSimple)
    PanelGRExp: TPanel;
    btnAgrandir: TToolButton;
    PC: TPageControlEx;
    TSParcelle: TTabSheet;
    Panel1: TPanel;
    GrParcelle: TDBControlGridVert;
    TSCarte: TTabSheet;
    frmSig: TframeSig;
    TSPlanEssais: TTabSheet;
    PanelPlanMasse: TPanel;
    frmDrawEnginePropEdit: TfrmDrawEnginePropEdit;
    frmDrawEngine: TfrmDrawEngine;
    TSGoogleMap: TTabSheet;
    frmGooglemap: TframeGoogleMap;
    TSObservations: TTabSheet;
    TSExploitation: TTabSheet;
    GrEXP: TDBControlGridVert;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    PCExploitation: TPageControlEx;
    TSAdresseExploitation: TTabSheet;
    GrAex: TDBControlGridVert;
    TSAdresseIndemnite: TTabSheet;
    GrAI: TDBControlGridVert;
    TSListeParcelle: TTabSheet;
    grPar: TDBControlGrid;
    TSListeEssais: TTabSheet;
    DBControlGrid1: TDBControlGrid;
    GRUsage: TDBControlGrid;
    SplitterPlanMasse: TJvNetscapeSplitter;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAgrandirClick(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure Copytoclipboard1Click(Sender: TObject);
    procedure GrEXPCloseUp(Sender: TObject; FieldName: string);
    procedure GrParcelleCloseUp(Sender: TObject; FieldName: string);
  protected
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
    function GetModified : boolean; override;
  private
    { Déclarations privées}
    EditeurObservation : TEditeurModal;
    LOC : TCtnHecLoc50;
    fSaveX : integer;
    fSavey : integer;
    procedure ChargePlanMasse;
    procedure CreerPlanMasse (AIdentObj : string; AIdObj : integer ;ADrawEngine : TfrmDrawEngine);
    procedure ChargeGoogleMap;
    procedure ChargeInfoGIS;
    function EditeurObservationModified : boolean;
    procedure LoadObservations;
    procedure RefreshAdresse(AIdAdresse : longint);
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
  CtnsysTools,Variants,ControlTools,SVODbfUnit,uDlgSelectXYFieldsForm,DrawMarkUnit,
  ObjetsStatutLib,TextFileParser,JpegConv,UMadExp,UMadLoc,UMAP, uMADGis, GraphicStylesOnly,
  PointTypeOnly, udlgGridUnit, CtnHecSigShapesLib,udglShapeInfo,
  CtnHecExp50Lib,
  CtnHecBib50Lib,CtnHecCar50Lib,udlgCtnObjectAttributes,uMadLogin,
  SCDrawingShapes,SCDrawingSurface, InternetTools,CtnDbTools;


procedure TDetPar.LoadObservations;
begin
  if EditeurObservation = nil then
     begin
  if PC.ActivePage = TSObservations then
     begin
        FormatFiche := TfPetit;
        MadLoc.IdMasterLOC := 'PAR';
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
//        OldIdentObj := MadExp.BIB.IdentObj;
      end;
     end
   else
  if EditeurObservation <> nil then
     with EditeurObservation do
     begin
//       Mad.Ess.load;
       Mes.IdentObj := MADExp.SParBase.Dataset.FieldByName('identobjpar').AsString;
       if loc = nil then
          LOC := TCtnHecLoc50.CreateWithDataset(self);
       if MADExp.SParBase.Dataset.FieldByName('IdObjLocInfo').AsInteger= 0 then
          begin
            with LOC do
            begin
              IdentObj := MADExp.SParBase.Dataset.FieldByName('identobjpar').AsString;
              DateCreation := Date;
              DateModification := Date;
              IdProprietaire := IdPropEssai;
              Description := 'Observation sur la parcelle';
              IdLocalisation := IdParcelle;
              Proprietaire:=MADExp.SParBase.Dataset.FieldByName('nom').AsString;
              IdAuteur := MadLogin.Param.IdUtilisateur;
              LOC.IdInformation := IDInfoObservationsGenerales;
              Mes.ClearContent;
            end;
          end
        else
          begin
            LOC.IdentObj := MADExp.SParBase.Dataset.FieldByName('identobjpar').AsString;
            LOC.IdInformation := IDInfoObservationsGenerales;
            LOC.IdObjLoc :=  MADExp.SParBase.Dataset.FieldByName('IdObjLocInfo').AsInteger;
            LOC.Load;
            Mes.IdObjLoc := MADExp.SParBase.Dataset.FieldByName('IdObjLocInfo').AsInteger;
            Mes.Load;
          end;
     end;
end;

function TDetPar.EditeurObservationModified : boolean;
begin
  Result := false;
  if EditeurObservation <> nil then
     if EditeurObservation.WpRichText.modified then Result := true;
end;

procedure TDetPAR.OKClick(Sender: TObject);
var
  mc:TBookMark;

begin
  inherited;
  if TSParcelle.tabvisible then
     begin
       if MADLoc.IdMasterLOC = 'PAR' then
          frmGoogleMap.ChangeLatLongParcelle(MadExp.setPARBasePar)
        else
       if MADLoc.IdMasterLOC = 'PAREXP' then
          frmGoogleMap.ChangeLatLongParcelle(MadExp.setPARBaseEXP)
        else
          frmGoogleMap.ChangeLatLongParcelle(MadExp.setPARBasePar);


       frmGoogleMap.setActiveGMDragging (false);
     end;
  frmSig.ReadOnly := true;

  if self.EditeurObservation <> nil then
     self.EditeurObservation.IniManager.SetReadonly(true);

  //Code de stockage liste parcelles=>Store du master
  with MadExp,MadGis do
  begin
  if MADExp.PArcelleEnCours.Modified then
     begin
       MADExp.ParcelleEnCours.TransferToDataset (MADExp.BPAR);
     end;

    StoreParcelle; //EXPbaseEXP.Store;

    if frmSig.identobj <> '' then
       begin
         MShape.IdentObj := frmsig.IdentObj;
         MShape.IdObjLoc := frmsig.IdObjLoc;
         MShape.modified := true;
         try
           MShape.StoreFromGIS(frmsig.GISReadWrite,ShapeInfo);
           MShape.Store;
         except
         end;
       end;

    if (DrawEngine.IdentObj = MadExp.ParbasePar.IdentObjPar) and
       (Drawengine.IdObjLoc = MadExp.ParbasePar.idobj) then
       begin
         frmDrawEngine.StoreToCtnObject(DrawEngine);
         DrawEngine.Store;
       end;
  end;

   if EditeurObservation <> nil then
      begin
        if MadExp.ParcelleEnCours.IdObjLocInfo = 0 then
           begin
             LOC.IdObjLoc := CreateIdCtnObject (LOC);
             LOC.IdRecord := LOC.IdObjLoc;

             MadExp.ParcelleEnCours.IdObjLocInfo := LOC.IdObjLoc;
             EditeurObservation.Mes.Identobj := LOC.Identobj;
             EditeurObservation.Mes.IdObjLoc := LOC.IdObjLoc;
             LOC.Store;
             MadExp.ParcelleEnCours.Store;
           end;

        if EditeurObservationModified then EditeurObservation.Mes.Modified := true;
        EditeurObservation.Mes.Store;
      end;

end;

procedure TDetPAR.NOClick(Sender: TObject);
begin
  inherited;
  if TSParcelle.tabvisible then
     frmGoogleMap.setActiveGMDragging (false);
  frmSig.ReadOnly := true;
  if self.EditeurObservation <> nil then
     self.EditeurObservation.IniManager.SetReadonly(true);

  if (MadExp.ParcelleEnCours.OneModified) or EditeurObservationModified then
      begin
        if MessageDlg('Quitter sans sauver les modifications ?',mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
           exit;
      end;
end;

procedure TDetPAR.SkrivClick(Sender: TObject);
begin
  inherited;
  if TSParcelle.tabvisible then
     frmGoogleMap.setActiveGMDragging (true);
  frmSig.ReadOnly := false;
  if self.EditeurObservation <> nil then
     self.EditeurObservation.IniManager.SetReadonly(false);
end;

procedure TdetPar.CreerPlanMasse (AIdentObj : string; AIdObj : integer ;ADrawEngine : TfrmDrawEngine);
var
  i,j : integer;
  c : TCtnHecCar50;
  b : TCustCtnHecBib50;
  l : TSCDeLayer;
//  s : TSCDeShapeBase;
  s : TSCDeRectangle;
  su : TSCDeSurface;
  dep : longint;

begin
  dep := 1;
  c := TCtnHecCar50.CreateWithDataset(self);
  ADrawEngine.SCCAD.BeginUpdate;
  try
    for i := 0 to MadExp.MBIB.CountElement-1 do
    with ADrawEngine do
    begin
      b := MadExp.MBIB.Objectitems[i] as TCustCtnHecBib50;
      c.IdentObj := b.IdentObj;
      c.load;
      // Ajout de couche : une couche par essai
      // Dessin de bloc de l'essai ligne colonne + Allées
      // Dessin des allées
      // Dessin des parcelles
      // Chercher la couche essai
      l := nil;
      for j := 0 to SCCAD.LayerCount -1 do
      begin
        l := SCCAD.Layers[j];
        if l.Name = b.IdentObj then
           Break;
        l := nil;
      end;
      if l = nil then
         begin
           l := TSCDeLayer.Create(SCCAD);
           l.name := b.IdentObj;
           SCCAD.Add(l);
           s := TSCDeRectangle.Create(sccad,l);
           s.name := b.IdentObj;
           s.Text := b.IdentObj;
           s.MoveTo(1,dep);
           inc(dep,(c.Lignes*40)+40);
           s.Resize(c.Colonnes*20,c.Lignes*40);
           l.Add(s);
         end;
    end;
  finally
    ADrawEngine.SCCAD.EndUpdate;
    c.Free;
  end;
end;

procedure TDetPar.ChargePlanMasse;
begin
  with MadGis,MadExp do
  begin
    DrawEngine.IdentObj := ParbasePar.IdentObjPar; //Mad.PAR.IdentObjPar;
    Drawengine.IdObjLoc := ParbasePar.IdObj; //Mad.PAR.IdObj;
    DrawEngine.Load;

    DrawEngine.IdentObj := ParbasePar.IdentObjPar; //Mad.PAR.IdentObjPar;
    Drawengine.IdObjLoc := ParbasePar.IdObj; //Mad.PAR.IdObj;
    frmDrawEngine.LoadFromCtnObject(DrawEngine);

    // si vide création des essais de la parcelle
    CreerPlanMasse (DrawEngine.IdentObj,Drawengine.IdObjLoc,frmDrawEngine);
  end;
end;

procedure TDetPar.ChargeInfoGIS;
begin
//  if PCInfoParcelles.ActivePage = TSCarte then
     begin
       frmsig.GisReadWrite.DataSet:= MADGis.setShapeInfo;
       frmSig.ShapesObject := madGis.MShape;
       frmSig.ShapeInfo := madGis.ShapeInfo;
//       frmSig.IdentObj := MadExp.ParbasePar.IdentObjPar;
//       frmSig.IdObjLoc := MadExp.ParbasePar.IdObj;
       frmSig.IdentObj := MadExp.ParcelleEnCours.IdentObjPar;
       frmSig.IdObjLoc := MadExp.ParcelleEnCours.IdObj;
       frmSig.ShowGisImage;
     end
end;

procedure TDetPAR.ChargeGoogleMap;
var
  ds : TDataSet;

begin
  if MADLoc.IdMasterLOC = 'PAR' then
     ds := MadExp.setPARBasePar
   else
  if MADLoc.IdMasterLOC = 'PAREXP' then
     ds := MadExp.setPARBaseEXP;

(*
  frmGoogleMap.Latitude := MadExp.ParcelleEnCours.Latitude;
  frmGoogleMap.Longitude := MadExp.ParcelleEnCours.Longitude;
  frmGoogleMap.Zoom := MadExp.ParcelleEnCours.Zoom;
  frmGoogleMap.Adresse := MadExp.ParcelleEnCours.Commune;
  frmGoogleMap.CodeInsee := MadExp.ParcelleEnCours.CodeInsee;
  frmGoogleMap.Nom := MadExp.ParcelleEnCours.Nom;
*)
  frmGoogleMap.ChargeGoogleMap(ds,MadExp.ParcelleEnCours.Latitude,
                               MadExp.ParcelleEnCours.Longitude,
                               MadExp.ParcelleEnCours.Zoom,
                               MadExp.ParcelleEnCours.Commune,
                               MadExp.ParcelleEnCours.CodeInsee,
                               MadExp.ParcelleEnCours.Nom);
end;

procedure TDetPAR.FormShow(Sender: TObject);
begin
  MADLoc.IdMasterLOC := 'PAR';
//  MADLoc.LOC.AsListItems(InfoLB); //Remplit le TreeView
//  PCInfoParcelles.ActivePage := TSInfos;
  PC.ActivePage := TSparcelle;
  formatFiche := Tfpetit;
  dbText1.Datasource := MADExp.SParBase;

  MadExp.MBIB.KeyFieldCount := 2;
  MadExp.DBIB.KeyFieldCount := 2;
  MadExp.MBIB.CtnMasterSource := nil;
  MadExp.DBIB.CtnMasterFields := 'IdentObjEx:IdentObjEx;IdentObjParc:IdentObjParc;';

  with frmsig do
  begin
    GisReadWrite.DataSet:= MADGis.setShapeInfo;
    ShapesObject := madGis.MShape;
    ShapeInfo := madGis.ShapeInfo;
  end;

  frmDrawEngine.PropEditForm :=Self.frmDrawEnginePropEdit;
//  IF pc.ActivePage = TsPlanEssais Then
     ChargePlanMasse;
  inherited;
end;

procedure TDetPar.InterpreteMessage(WParam,Lparam:Longint);
var
  s : string;

begin
  case wparam of
    wpUpdateNodePAR,
    WpActualisePAR :
     begin
//       MADLoc.LOC.AsListItems(InfoLB); //Remplit le TreeView

       MadExp.MBIB.IdentObjEx := MadExp.PARBasePar.IdentObjEx;
       MadExp.MBIB.IdentObjParc := MadExp.PARBasePar.IdentObjPar;
       MadExp.MBIB.Load;


       if PC.ActivePage = TSGoogleMap then
          begin
            ChargeGoogleMap;
          end
        else
       if PC.ActivePage = TSCarte then
          begin
            ChargeInfoGis;
          end;

//       IF pc.ActivePage = TsPlanEssais Then
          ChargePlanMasse;
     end;
  end;
end;

function TdetPAR.GetModified : boolean;
begin
  Result := MadExp.GetModifiedParcelle; // MADExp.ExpBaseExp.oneModified;
end;

procedure TDetPAR.RefreshAdresse(AIdAdresse : longint);
var
  st : string;

begin
  MADExp.ADRBaseExp.IdAdresse:= AIdAdresse;
  if MADExp.EXPBaseExp.IdAdresse = 0 then
     begin
       MADExp.EXPBaseExp.IdAdresse := MADExp.ADRBaseExp.IdAdresse;
       grAex.ReadOnly := true;
     end;
  if MADExp.EXPBaseExp.IdPaiement = 0 then
     begin
       MADExp.EXPBaseExp.IdPaiement := MADExp.ADRBaseExp.IdAdresse;
       grAex.ReadOnly := true;
     end;
  MADExp.ADRBaseExp.LoadWithoutMasterSource;
  St:='';
  IF Trim(MADExp.ADRBaseExp.Denomination)='' Then
     st:=''
   else
     St := Trim(MADExp.ADRBaseExp.Denomination)+' ';
  St := St + MADExp.ADRBaseExp.Nom+' '+MADExp.ADRBaseExp.Commune;
  MADExp.EXPBaseExp.Experimentateur := St;
  MADExp.EXPBaseExp.Refresh;
  MADExp.EXPBaseExp.Modified := true;

  grAex.ReadOnly := false;
end;

procedure TDetPAR.GrEXPCloseUp(Sender: TObject; FieldName: string);
var
  St:string;
  S : string;

begin
  inherited;
  if AnsiComparetext (FieldName,'IdAdresse') = 0 then
     begin   //Actualise grille adresse
//       S := TDBLookUpComboBoxIdAdresse(Sender).KeyValue;
       S := TDBLookUpIdAdresse(Sender).KeyValue;
       if S <> '' then
          begin
            RefreshAdresse(StrToInt(s));
          end;
     end
    else
     if AnsiComparetext (FieldName,'IdPaiement') = 0 then
        begin   //Actualise grille adresse
//          S := TDBLookUpComboBoxIdAdresse(Sender).KeyValue;
          S := TDBLookUpIdAdresse(Sender).KeyValue;
          if S <> '' then
             begin
               MADExp.ADRBaseExp.IdAdresse:= StrToInt(S);
               if MADExp.EXPBaseExp.IdAdresse = 0 then
                  begin
                    MADExp.EXPBaseExp.IdAdresse := MADExp.ADRBaseExp.IdAdresse;
                    grAi.ReadOnly := true;
                    MADExp.EXPBaseExp.Refresh;
                  end;
               MADExp.ADRBaseExp.LoadWithoutMasterSource;
               grAi.ReadOnly := false;
             end;
        end;

end;

procedure TDetPAR.GrParcelleCloseUp(Sender: TObject; FieldName: string);
var
  s : string;

begin
  inherited;
  if AnsiComparetext (FieldName,'IdentobjEx') = 0 then
     begin   //Actualise grille adresse
          S := TDBLookupExperimentateur(Sender).KeyValue;
          if S <> '' then
             begin
               MADExp.ExpBaseExp.IdentObj:= S;
               MADExp.ExpBaseExp.LoadWithoutMasterSource;
             end;

     end;
end;

procedure TDetPAR.btnAgrandirClick(Sender: TObject);
begin
  inherited;
  If FormatFiche = TfPetit then
     FormatFiche := TfGrand
   Else
    FormatFiche := TfPetit;
end;

procedure TDetPAR.PCChange(Sender: TObject);
begin
  inherited;
  IF PC.ActivePage = TsParcelle Then
     begin
       FormatFiche := TfPetit;
     end
   else
  IF PC.ActivePage = TsCarte Then
     begin
       FormatFiche := TfPetit;
       ChargeInfoGis;
     end
   else
  IF PC.ActivePage = TsGoogleMap Then
     begin
       FormatFiche := TfPetit;
       ChargeGoogleMap;
     end
    else
  if PC.ActivePage = TSObservations then
     begin
        FormatFiche := TfPetit;
        MadLoc.IdMasterLOC := 'BIB';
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
//        OldIdentObj := BIB.IdentObj;
      end
   else
  IF PC.ActivePage = TsPlanEssais Then
     begin
//       ChargePlanMasse;
     end;
end;

procedure TDetPAR.Copytoclipboard1Click(Sender: TObject);
begin
  inherited;
  frmSig.GISImage.CopyToClipboard;
end;

end.
