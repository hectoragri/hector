{ 22/12/2015 09:39:53 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 21/12/2015 23:08:20 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 13/08/2010 22:13:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/11/2007 15:23:11 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:20:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:39:44 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 29/11/2004 19:00:34 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 01/06/2004 17:44:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/10/2003 17:11:59 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 16/10/2003 18:58:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit uDetTOB_PUB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, dbgridsVert, dbGridVertPlus, PageControlEx, DBGrids,
  JvDBControls,
  dbGridPlus, JPSplitr, ieview, imageenview, ievect,
  dbimageenvect, dbimageen, DB, JvExDBGrids, JvDBGrid;

type
  TdetTOB_PUB = class(TADetSimple)
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    GRDescription: TDBControlGridVert;
    TSRubriques: TTabSheet;
    TSVarietes: TTabSheet;
    TSValeurs: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    JPSplitter1: TJPSplitter;
    GrVRubriques: TDBControlGridVert;
    Panel3: TPanel;
    Panel4: TPanel;
    JPSplitter2: TJPSplitter;
    NavigVarietes: TDBNavigator;
    GRVarietes: TDBControlGrid;
    Panel5: TPanel;
    JPSplitter3: TJPSplitter;
    Panel6: TPanel;
    GRValeurs: TDBControlGrid;
    ToolBarValeur: TToolBar;
    btnCreerModules: TToolButton;
    ToolButton5: TToolButton;
    TSGroupes: TTabSheet;
    Panel7: TPanel;
    Panel8: TPanel;
    JPSplitter4: TJPSplitter;
    NavigGroupes: TDBNavigator;
    GRGroupes: TDBControlGrid;
    GRVGroupes: TDBControlGridVert;
    TabCRubriques: TTabControlEx;
    GrRubriques: TDBControlGrid;
    TabCValeurs: TTabControlEx;
    ToolBarValeurGen: TToolBar;
    ToolButton6: TToolButton;
    GRRubValeurs: TDBControlGrid;
    TabCRadars: TTabControlEx;
    ToolBar1: TToolBar;
    btnDessineRadar: TToolButton;
    ScrollBoxGraphique: TScrollBox;
    btnAjouterXY: TToolButton;
    btnEnleverXY: TToolButton;
    btnProprietes: TToolButton;
    ToolBar2: TToolBar;
    btnAjouterRubrique: TToolButton;
    btnSupprimeRubrique: TToolButton;
    ImageEnDBView1: TImageEnDBView;
    btnCopierTous: TToolButton;
    btnCopieListe: TToolButton;
    procedure GRVVarietesCloseUp(Sender: TObject; FieldName: String);
    procedure NavigVarietesBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure NAVIGRubriquesBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure GrRubriquesCloseUp(Sender: TObject; FieldName: String);
    procedure OKClick(Sender: TObject);
    procedure GRValeursCloseUp(Sender: TObject; FieldName: String);
    procedure GRValeursColExit(Sender: TObject);
    procedure NavigGroupesBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure TabCRubriquesChange(Sender: TObject);
    procedure TabCValeursChange(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure btnCreerModulesClick(Sender: TObject);
    procedure btnDessineRadarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TabCRadarsChange(Sender: TObject);
    procedure btnAjouterXYClick(Sender: TObject);
    procedure btnProprietesClick(Sender: TObject);
    procedure btnAjouterRubriqueClick(Sender: TObject);
    procedure btnSupprimeRubriqueClick(Sender: TObject);
    procedure btnEnleverXYClick(Sender: TObject);
    procedure btnCopierTousClick(Sender: TObject);
    procedure btnCopieListeClick(Sender: TObject);
  private
    { Déclarations privées }
    TABRadarActive : boolean;
    RecGRAPUB : longint;
    procedure LinkRubriques (value : integer);
    procedure VerifieStockage;
  protected
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;


implementation

uses
  Constantes,ClipBrd,Variants,UMadTOB,CtnHecTOB_VARPUBLib,DictiosCtrls,
  CtnHecTob50Lib,CtnHecTOB_VALPUBLib,UExpertPublication,
  HeCtn,CtnHECTOBGROUPEPUBLib,CtnHecTOB_DONPubLib,
  UMAP,UMessages,UDlgGrapheXY,CtnConsts,CtnSysTools,
  UdlgNouvelleRubrique,Dictios,IdDictios;

{$R *.DFM}

procedure TdetTOB_PUB.FormShow(Sender: TObject);
begin
  inherited;
  PC.ActivePage := TSDescription;
  InterpreteMessage (WpRefreshDetTOB_PUB,0);
end;


procedure TDetTOB_PUB.InterpreteMessage(WParam,Lparam:Longint);
var
  i : integer;
  ObjTmp : TCustCtnHecTOBGROUPEPUB;
  MDonTmp : TCustomCtnObject;
  ObjGra : TCustCtnHECTOB_GRAPUB;

begin
  case wParam of
    WpBeforeScrollTOB_VARPUB :
      begin
        with MADTOB do
        begin
          RecGRAPUB := SetTOB_GRA.RecNo;
//          TABCRadars.Tabs.Clear;
        end;
        if not TABRadarActive then
           TABCRadars.TabIndex := 0;
      end;
    WpAfterScrollTOB_VARPUB :
      begin
        if not TABRadarActive then
           begin
             with MADTOB do
             begin
               TABCRadars.Enabled := false;
               TABCRadars.Tabs.Clear;
               SetTOB_GRA.Active := true;
               for i := 0 to SetTOB_GRA.RecordCount -1 do
               begin
                 ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [i] as TCustCtnHECTOB_GRAPUB;
                 TABCRadars.Tabs.Add (ObjGra.Nom);
               end;
             end;
             TABCRadars.TabIndex := RecGRAPUB-1;
             TABCRadars.Enabled := true;
             TabCRadarsChange(Self);
           end;
      end;
    WpAfterScrollTOB_GRAPUB :
      begin
        if not TABRadarActive then
           TABCRadars.TabIndex := 0;
      end;
    WpRefreshDetTOB_PUB :
      begin
        TABCRubriques.Tabs.Clear;
        TABCValeurs.Tabs.Clear;
        TABCRadars.Tabs.Clear;
        for i := 0 to MadTOB.MTOBGROUPE.CountElement -1 do
        begin
          ObjTmp := MadTOB.MTOBGROUPE.ObjectItems[i] as TCustCtnHecTOBGroupePub;
          TABCRubriques.Tabs.Add (ObjTmp.Nom);
          TABCValeurs.Tabs.Add (ObjTmp.Nom);
        end;
        LinkRubriques (0);
      end;
  end;
end;

procedure TDetTOB_PUB.LinkRubriques (Value : integer);
begin
  if MAdTOB.SetTOBGROUPE.RecordCount >= value+1 then
     MAdTOB.SetTOBGROUPE.Recno := value+1;
end;


procedure TdetTOB_PUB.TabCRubriquesChange(Sender: TObject);
begin
  inherited;
  LinkRubriques (TABCRubriques.TabIndex);
end;

procedure TdetTOB_PUB.TabCRadarsChange(Sender: TObject);
var
  ObjGroupe : TCustCtnHECTOBGROUPEPUB;
  ObjGra : TCustCtnHECTOB_GRAPUB;
  i,j : integer;

begin
  inherited;
  ObjGra := nil;
  TabRadarActive := true;
  try
    LinkRubriques (TABCRadars.TabIndex);
    with MADTOB do
    begin
      ObjGroupe := SetTOBGROUPE.CtnObject.ObjectDetails [SetTOBGROUPE.RecNo-1] as TCustCtnHECTOBGROUPEPUB;
//      Vérification de la présence des Radars
(*
      j := 0;
      for i := 0 to LTOB_GRA.Count -1 do
      begin
        ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [i] as TCustCtnHECTOB_GRAPUB;
        if ObjGra.IDTYPEGRAPHIQUE := 0 then
           inc (j);
      end;
      if j < setTOBGroupe.RecordCount then
         begin
         end;
*)
      if SetTOB_GRA.RecordCount < TABCRadars.TabIndex+1 then
         begin
           SetTOB_GRA.Edit;
           SetTOB_GRA.Append;
           SetTOB_GRA.Post;
           ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [SetTOB_GRA.RecNo-1] as TCustCtnHECTOB_GRAPUB;
           ObjGra.FORMATIMAGE := 'JPG';
           ObjGra.IDGROUPEDONNEE := ObjGroupe.IDGROUPEDONNEE;
           ObjGra.IDRECORDGROUPEDON := ObjGroupe.IDRecord;
           if SetTOBGROUPE.RecordCount >= TABCRadars.TabIndex+1 then
              begin
                ObjGra.idTypeGraphique := 0;
                ObjGra.NOM := ObjGroupe.NOM;
              end
            else
              begin
                ObjGra.idTypeGraphique := 1;
                ObjGra.IDGROUPEDONNEE := ((TABCRadars.TabIndex+1)*100)+1;
                ObjGra.NOM := 'Graphique XY';
                TABCRadars.Tabs[TABCRadars.TabIndex] := ObjGRA.Nom;
              end;
         end;
      SetTOB_GRA.Recno := TABCRadars.TabIndex+1;

      if ObjGra = nil then
         ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [SetTOB_GRA.RecNo-1] as TCustCtnHECTOB_GRAPUB;
    end;

    if ObjGra <> nil then
       begin
         if ObjGra.IDTYPEGRAPHIQUE = 1 then
            btnProprietes.Visible := true
          else
//            btnProprietes.Visible := false;
            btnProprietes.Visible := true;
       end;
  finally
    TabRadarActive := false;
  end;
end;

procedure TdetTOB_PUB.TabCValeursChange(Sender: TObject);
begin
  inherited;
  LinkRubriques (TABCValeurs.TabIndex);
end;

procedure TdetTOB_PUB.GRVVarietesCloseUp(Sender: TObject; FieldName: string);
var
  Obj : TCustCtnHecTOB_VARPUB;

begin
  inherited;
  if FieldName = 'idelement' then
  if Sender is TDBDicComboBox then
     TDBDicComboBox(Sender).UpdateData(Sender);
  MADTOB.TOB_VAR.IDVARIETE := IdElementToCodeObjet (MADTOB.TOB_VAR.IdElement);

(*
  if (sender is TDBDicComboBox) then
     begin
       if setTOB_VARPUB.State = dsInsert then
          Obj := setTOB_VARPUB.InsertedObject as TCustCtnHecTOB_VARPUB
        else
          Obj:=(setTOB_VARPUB.CtnObject.ObjectDetails[SetTOB_VARPUB.RecNo-1] as TCustCtnHecTOB_VARPUB);
    Obj.IdVariete := IdElementToCodeObjet((Sender as TDbDicComboBox).Value);
  end;
*)
end;

procedure TdetTOB_PUB.NavigVarietesBeforeAction(Sender: TObject; Button: TNavigateBtn);
var
  Expert : TExpertPublication;

begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrVarietes.UnselectAll;
          MadTOB.LTOB_VAR.EnabledAddInsert := true;

//          TDBNavigator(sender).Datasource.Dataset.Append;
// Assistant à afficher avec la publication
          Expert := TExpertPublication.Create (self);
          try
            Expert.MTOB_DONPUB.ctnmastersource := Expert.MTOBGROUPEPUB;
            Expert.MTOB_DONPUB.CtnMasterFields := 'IDPUBLICATION;IDGROUPEDONNEE;';
            Expert.TOB_PUB.IDPUBLICATION := Madtob.TOB_PUB.IDPUBLICATION;

            Expert.Tob_pub.load;

(*
            Expert.MTOB_DONPUB.idpublication := Expert.TOB_PUB.IDPUBLICATION;
            Expert.MTOB_DONPUB.Load;
*)

            Expert.Prepare;
            if Expert.ShowModal = mrOk then
               begin
                 Expert.Tob_Pub.Store;
                 MadTob.TOB_PUB.modified := true;
                 MadTob.TOB_PUB.Load;
               end;
          finally
            Expert.Free;
          end;
          MadTOB.LTOB_VAR.EnabledAddInsert := false;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TdetTOB_PUB.NAVIGRubriquesBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrRubriques.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TdetTOB_PUB.GrRubriquesCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
//
end;

procedure TdetTOB_PUB.OKClick(Sender: TObject);
begin
  inherited;
  MADTOB.TOB_PUB.Store;
  MADTOB.TOB_PUB.TransferToDataSet(MADTOB.BTOB_PUB);

  try
    Dictios.CreateNewItem (IdDic[DidicPublicationType],MADTOB.TOB_PUB.IdPublication,MADTOB.TOB_PUB.Nom,'');
  except
  end;
end;

procedure TdetTOB_PUB.GRValeursCloseUp(Sender: TObject; FieldName: String);
var
  ObjTmp : TCustCtnHECTOB_VALPUB;

begin
  inherited;
  if (FieldName ='Valeur') or (FieldName ='ValeurModule') then
     with MadTOB do
     begin
       ObjTmp := SetTOB_VAL.CtnObject.ObjectItems [setTOB_VAL.Recno-1] as TCustCtnHECTOB_VALPUB;

       if Assigned (ObjTmp) then
          begin
//            TOB_DON.GenereModule(ObjTmp.Image,ObjGroupe,TOB_PUB.LongueurModule,TOB_PUB.LargeurModule,ObjTmp.Valeur,ObjTmp.ValeurModule);
            ObjTmp.Modified := true;
          end;
     end;
end;

procedure TdetTOB_PUB.GRValeursColExit(Sender: TObject);
var
  ObjTmp : TCustCtnHECTOB_VALPUB;

begin
  inherited;
  with MadTOB do
  begin
    ObjTmp := SetTOB_VAL.CtnObject.CtnMasterSource.ObjectItems [setTOB_VAL.Recno-1] as TCustCtnHECTOB_VALPUB;

    if Assigned (ObjTmp) then
       begin
//         TCustCtnHECTOB_DONPUB(SetTOB_DON.CtnObject.ObjectDetails[SetTOB_DON.Recno-1]).GenereModule(ObjTmp.Image,ObjGroupe,TOB_PUB.LongueurModule,TOB_PUB.LargeurModule, ObjTmp.Valeur,ObjTmp.ValeurModule);
         ObjTmp.Modified := true;
       end;
  end;
end;

procedure TdetTOB_PUB.NavigGroupesBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrGroupes.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TdetTOB_PUB.PCChange(Sender: TObject);
var
  ObjGra : TCustCtnHECTOB_GRAPUB;
  ObjGroupe : TCustCtnHECTOBGroupePUB;
  i : integer;

begin
  inherited;
  if PC.ActivePage = TSVarietes then
     with MADTOB do
     begin
       TABCRadars.Tabs.Clear;
       if SetTob_Gra.RecordCount < SetTobGroupe.RecordCount then
          begin
            for i := 0 to SetTOBGroupe.RecordCount -1 do
            begin
              ObjGroupe := SetTOBGRoupe.CtnObject.ObjectDetails [i] as TCustCtnHECTOBGroupePUB;
              TABCRadars.Tabs.Add (ObjGroupe.NOM);
            end;
          end
        else
          begin
            for i := 0 to SetTOB_GRA.RecordCount -1 do
            begin
              ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [i] as TCustCtnHECTOB_GRAPUB;
              TABCRadars.Tabs.Add (ObjGra.Nom);
            end;
          end;
     end;
exit;
  if PC.ActivePage = TSRubriques then
     begin
       TABCRubriques.TabIndex := MAdTOB.SetTOBGROUPE.Recno-1;
     end
   else
  if PC.ActivePage = TSValeurs then
     begin
       TABCValeurs.TabIndex := MAdTOB.SetTOBGROUPE.Recno-1;
     end
   else
  if PC.ActivePage = TSVarietes then
     begin
     end;
end;

procedure TdetTOB_PUB.btnCreerModulesClick(Sender: TObject);
var
  ObjVal,ObjVal1,ObjVal2 : TCustCtnHECTOB_VALPUB;
  ObjDon : TCustCtnHECTOB_DONPUB;
  ObjDon1,ObjDon2 : TCustCtnHECTOB_DONPUB;
  ObjGroupe : TCustCtnHECTOBGROUPEPUB;
  Rec : longint;
  i : integer;
  V : double;
  DonRecno : integer;
  VARTmp : TCustCtnHecTOB_VARPub;

begin
  inherited;
  with MadTOB do
  begin
    ObjDON := TCustCtnHECTOB_DONPUB(SetTOB_DON.CtnObject.ObjectDetails[SetTOB_DON.Recno-1]);
    ObjGroupe := SetTOBGROUPE.CtnObject.ObjectDetails [SetTOBGROUPE.RecNo-1] as TCustCtnHECTOBGROUPEPUB;
    DonRecno := SetTOB_DON.Recno;
    ObjDon1 := nil;
    ObjDon2 := nil;
    SetTOB_VAL.DisableControls;
    Rec := SetTOB_VAL.Recno;
    if ObjDon.IDRUBRIQUEPUBLICATION = rbEquPoidsRichesse then
       begin
         if SetTOB_DON.Locate ('IDRUBRIQUEPUBLICATION',rbPoids,[]) then
            ObjDon1 := TCustCtnHECTOB_DONPUB(SetTOB_DON.CtnObject.ObjectDetails[SetTOB_DON.Recno-1]);
         if SetTOB_DON.Locate ('IDRUBRIQUEPUBLICATION',rbRichesse,[]) then
            ObjDon2 := TCustCtnHECTOB_DONPUB(SetTOB_DON.CtnObject.ObjectDetails[SetTOB_DON.Recno-1]);
         SetTOB_DON.Recno := DonRecNo;
       end;

    try
      for i := 0 to SetTOB_VAL.RecordCount -1 do
      begin
        ObjVal := SetTOB_VAL.CtnObject.CtnMasterSource.ObjectItems [i] as TCustCtnHECTOB_VALPUB;

        // Vérifie les objets VAR
        varTmp := MTOB_VAR.CtnList.Locate ('idelement',VarArrayOf([ObjVal.IDELEMENTVAR])) as TCustCtnHecTOB_VARPub;
        if VarTmp = nil then
           begin
             VarTmp := MTOB_VAR.LCreateAndAddCtnObject as TCustCtnHecTOB_VARPUB;
//             VarTmp.CreateCtnLink := true;
             VarTmp.IDELEMENT := ObjVal.IDELEMENTVAR;
             VarTmp.IDVARIETE := IdElementToCodeObjet (ObjVal.IdElementVar);
             VarTmp.ORDRETIRAGE := i+1;
           end;

        if ObjDon.IDRUBRIQUEPUBLICATION = rbEquPoidsRichesse then
           begin
             if (ObjDon1 = nil) or (ObjDon2 = nil ) then
                exit;
             ObjVal1 := ObjDon1.CtnObjectByClassName ('TMasterCtnHECTOB_VALPUB').ObjectItems[i] as TCustCtnHECTOB_VALPUB;
             ObjVal2 := ObjDon2.CtnObjectByClassName ('TMasterCtnHECTOB_VALPUB').ObjectItems[i] as TCustCtnHECTOB_VALPUB;
             ObjDon.GenereModule2D(ObjVal.Image.Memory,ObjGroupe,TOB_PUB.LongueurModule,TOB_PUB.LargeurModule, ObjDon1,ObjDon2,ObjVal1.Valeur,ObjVal1.ValeurModule,ObjDon1.VALEURMOY,ObjVal2.Valeur,ObjVal2.ValeurModule,ObjDon2.VALEURMOY);
           end
         else
           begin
             ObjVal := SetTOB_VAL.CtnObject.CtnMasterSource.ObjectItems [i] as TCustCtnHECTOB_VALPUB;
             ObjDon.GenereModule(ObjVal.Image.Memory,ObjGroupe,TOB_PUB.LongueurModule,TOB_PUB.LargeurModule, ObjVal.Valeur,ObjVal.ValeurModule,ObjDon.VALEURMOY);
           end;
        ObjVal.Modified := true;
        ObjVal.TAILLEIMAGE := ObjVal.IMAGE.Size;
      end;
    finally
      SetTOB_VAL.Recno := Rec;
      SetTOB_VAL.EnableControls;
    end;
  end;
end;

procedure TdetTOB_PUB.btnDessineRadarClick(Sender: TObject);
var
  ObjGra : TCustCtnHECTOB_GRAPUB;
  ObjVar : TCustCtnHECTOB_VARPUB;
  ObjGroupe : TCustCtnHECTOBGROUPEPUB;
  Rec : longint;
  RecGra : longint;
  ObjVarRef : TCustCtnHECTOB_VARPUB;
  ObjGraRef : TCustCtnHECTOB_GRAPUB;
  i,j : integer;

begin
  inherited;

  with MADTOB do
  begin
    Rec := SetTOB_VAR.RecNo;
    RecGra := SetTOB_GRA.RecNo;
    ObjVarRef := SetTOB_VAR.CtnObject.ObjectDetails [0] as TCustCtnHECTOB_VARPUB;
//    ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [SetTOB_GRA.RecNo-1] as TCustCtnHECTOB_GRAPUB;
    ObjGraRef := SetTOB_GRA.CtnObject.ObjectDetails [SetTOB_GRA.RecNo-1] as TCustCtnHECTOB_GRAPUB;

    ObjGroupe := SetTOBGROUPE.CtnObject.ObjectDetails [SetTOBGROUPE.RecNo-1] as TCustCtnHECTOBGROUPEPUB;
    if ObjGraRef = nil then exit;
    for i := 0 to SetTOB_VAR.RecordCount-1 do
    begin
      ObjVar := SetTOB_VAR.CtnObject.ObjectDetails [i] as TCustCtnHECTOB_VARPUB;
//      ObjGra := ObjVar.ObjectItems[Recgra-1] as TCustCtnHECTOB_GRAPUB;
      ObjGra := ObjVar.CtnList.Locate ('idgroupedonnee',objgraref.idgroupedonnee) as TCustCtnHECTOB_GRAPUB;
      if ObjGra = nil then
         begin
           ObjGra := ObjVar.LCreateAndAddCtnObject as TCustCtnHECTOB_GRAPUB;
           if ObjGraRef.IDTYPEGRAPHIQUE = 0 then
              begin
                ObjGra.IDGROUPEDONNEE := ObjGroupe.IDGROUPEDONNEE;
                objGra.NOM := objGroupe.NOM;
                ObjGra.Libelle := 'Radar performances : '+ObjGroupe.Nom;
                ObjGra.PublicInternet := ObjGraRef.PublicInternet;
              end
            else
              with ObjGra do
              begin
                IDGROUPEDONNEE := ObjGraRef.IDGROUPEDONNEE;
                NOM := objGraRef.NOM;
                Libelle := objGraRef.Libelle;
                Titre := objGraRef.Titre;
                IdRecordGroupeDon := ObjGraRef.IDRecordGroupeDon;
                IDRecordDonX := ObjGraRef.IDRecordDonX;
                IDRecordDonY := ObjGraRef.IDRecordDonY;
                InverseX := ObjGraRef.InverseX;
                InverseY := ObjGraRef.InverseY;
                MaxAxeX := ObjGraRef.MaxAxeX;
                MaxAxeY := ObjGraRef.MaxAxeY;
                MinAxeX := ObjGraRef.MinAxeX;
                MinAxeY := ObjGraRef.MinAxeY;
                IdTypeGraphique := ObjGraRef.IDTYPEGRAPHIQUE;
                CouleurFond := ObjGraRef.CouleurFond;
                CouleurMarge := ObjGraRef.CouleurMarge;
                PublicInternet := ObjGraRef.PublicInternet;
              end;

           ObjGra.IDVARIETE := ObjVar.IDVARIETE;
           ObjGra.IDRECORDGROUPEDON := ObjGroupe.IDRecord;
           objGra.FORMATIMAGE := 'JPG';
         end;

      if ObjGra.IDTYPEGRAPHIQUE = 0 then
         begin
           TOB_PUB.GenereRadar (ObjGra.Image.Memory,ObjVar,ObjGroupe,ObjGra.FORMATIMAGE);
           objGra.NOM := objGroupe.NOM;
           ObjGra.TAILLEIMAGE := ObjGra.IMAGE.Size;
           ObjGra.PublicInternet := ObjGraRef.PublicInternet;
           ObjGra.Modified := true;
         end
       else
         begin
           with ObjGra do
           begin
             NOM := objGraRef.NOM;
             Titre := objGraRef.Titre;
             IdRecordGroupeDon := ObjGraRef.IDRecordGroupeDon;
             IDRecordDonX := ObjGraRef.IDRecordDonX;
             IDRecordDonY := ObjGraRef.IDRecordDonY;
             InverseX := ObjGraRef.InverseX;
             InverseY := ObjGraRef.InverseY;
             MaxAxeX := ObjGraRef.MaxAxeX;
             MaxAxeY := ObjGraRef.MaxAxeY;
             MinAxeX := ObjGraRef.MinAxeX;
             MinAxeY := ObjGraRef.MinAxeY;
             CouleurFond := ObjGraRef.CouleurFond;
             CouleurMarge := ObjGraRef.CouleurMArge;
             PublicInternet := ObjGraRef.PublicInternet;
           end;
           TOB_PUB.GenereXY (ScrollBoxGraphique,ObjGra,ObjVar,MTOB_Var,MTOBGroupe.CtnDetail as TCustCtnHECTOBGROUPEPUB);
           if not ObjGra.Modified then
              ObjVar.Suppress (ObjGra);
         end;

    end;
    SetTOB_VAR.RecNo := Rec;
    SetTOB_GRA.Refresh;
  end;
end;

procedure TdetTOB_PUB.btnAjouterXYClick(Sender: TObject);
begin
  inherited;
  TABCRadars.Tabs.Add('Graphique XY');
end;

procedure TdetTOB_PUB.btnProprietesClick(Sender: TObject);
var
  Obj : TCustomCtnObject;
  ObjGroupe : TCustCtnHECTOBGROUPEPUB;

begin
  inherited;
  with TDlgGrapheXY.Create (self) do
  try
    MadTobLocal := MadTob;
    with MadTob do
      ObjGra := SetTOB_GRA.CtnObject.ObjectDetails [SetTOB_GRA.RecNo-1] as TCustCtnHECTOB_GRAPUB;
    if ObjGra.IDTYPEGRAPHIQUE = 0 then
       begin
         if ObjGra.Libelle = '' then
            begin
              ObjGroupe := MadTob.SetTOBGROUPE.CtnObject.ObjectDetails [MadTob.SetTOBGROUPE.RecNo-1] as TCustCtnHECTOBGROUPEPUB;
              ObjGra.Libelle := 'Radar performances : '+ObjGroupe.Nom;
            end;
       end;

    if ShowModal = mrok then
       begin
         ObjGra.Libelle := edLibelle.Text;
         if edNom.Text = '' then
            ObjGra.NOM := edLibelle.Text
           else
            ObjGra.NOM := edNom.Text;
         ObjGra.Titre := edTitre.Text;
         objGra.PublicInternet := chkPublic.Checked;
         if ObjGra.IDTYPEGRAPHIQUE = 1 then
            begin
              ObjGra.InverseX := chkInverseX.checked;
              ObjGra.InverseY := chkInverseY.checked;
              ObjGra.MaxAxeX := _Str2Real(MaxAxeX.text);
              ObjGra.MaxAxeY := _Str2Real(MaxAxeY.text);
              ObjGra.MinAxeX := _Str2Real(MinAxeX.text);
              ObjGra.MinAxeY := _Str2Real(MinAxeY.text);
              ObjGra.CouleurFond := CouleurFond.Color;
              ObjGra.CouleurMarge := CouleurMarge.Color;
              Obj := edGroupe.Items.Objects[edGroupe.Itemindex] as TCustomCtnObject;
              if Obj <> nil then
                 ObjGra.IDRecordGroupeDon := Obj.IdRecordValue
               else
                 ObjGra.IDRecordGroupeDon := 0;
              Obj := edAxeX.Items.Objects[edAxeX.Itemindex] as TCustomCtnObject;
              if Obj <> nil then
                 ObjGra.IDRecordDonX := Obj.IdRecordValue
               else
                 ObjGra.IDRecordDonX := 0;
              Obj := edAxeY.Items.Objects[edAxeY.Itemindex] as TCustomCtnObject;
              if Obj <> nil then
                 ObjGra.IDRecordDonY := Obj.IdRecordValue
               else
                 ObjGra.IDRecordDonY := 0;
            end;
       end;
  except
    Free;
  end;
end;

procedure TdetTOB_PUB.btnAjouterRubriqueClick(Sender: TObject);
var
  i,j : integer;
  ObjGroupe : TCustCtnHecTOBGROUPEPUB;
  ObjVar : TCustCtnHECTOB_VARPUB;
  ObjDon : TCustCtnHECTOB_DONPUB;
  ObjVal : TCustCtnHECTOB_VALPUB;
  MVALTmp : TMasterCtnHECTOB_VALPUB;

begin
  inherited;
  with TDlgNouvelleRubrique.Create (self) do
  try
    if ShowModal = mrok then
       with MadTob do
       begin
         ObjGroupe := SetTOBGROUPE.CtnObject.ObjectDetails [SetTOBGROUPE.RecNo-1] as TCustCtnHECTOBGROUPEPUB;
         for i := 0 to SourceRubrique.ItemsRight.Count -1 do
         begin
           ObjDON := SetTOB_DON.CtnObject.LCreateAndAddCtnDetail as TCustCtnHECTOB_DONPUB;
           ObjDon.CreateCtnLink := true;

           ObjDon.DATECREATION := Date;
           ObjDon.IDRUBRIQUEPUBLICATION := Dictionnaires.LibelleToID (idDic[diDicPublicationRubrique],SourceRubrique.ItemsRight[i],stAliasHector_base);
           ObjDon.LIBELLE := SourceRubrique.ItemsRight[i];
           ObjDon.Modified := true;

           MValTmp := ObjDon.CtnObjectByClassName ('TMasterCtnHECTOB_VALPUB') as TMasterCtnHECTOB_VALPUB;
           MValTmp.IDPUBLICATION := ObjGroupe.IDPUBLICATION;
           MVAlTmp.IDGROUPEDONNEE := ObjDon.IDGROUPEDONNEE;
           MVAlTmp.IDOBJDON := ObjDon.IDOBJ;
           for j := 0 to SetTOB_VAR.RecordCount-1 do
           begin
             ObjVal := MValTmp.LCreateAndAddCtnObject as TCustCtnHecTOB_VALPUB;
             ObjVar := SetTOB_VAR.CtnObject.ObjectDetails [j] as TCustCtnHECTOB_VARPUB;
             ObjVAL.IDOBJDON := ObjDon.IDOBJ;
             ObjVal.IDPUBLICATION := ObjGroupe.IdPublication;
             ObjVAL.IDGROUPEDonnee := ObjDon.IDGroupeDonnee;
             ObjVal.IDOBJDON := ObjDon.IDOBJ;
             ObjVal.IDELEMENTVAR := ObjVar.IDELEMENT;
             ObjVal.Modified := true;
           end;
           SetTOB_DON.CtnObject.Refresh;
         end;
       end;
  finally
    Free;
  end;
end;

procedure TdetTOB_PUB.VerifieStockage;
var
  i,j : integer;
  ObjGroupe : TCustCtnHecTOBGROUPEPUB;
  ObjVar : TCustCtnHECTOB_VARPUB;
  ObjDon : TCustCtnHECTOB_DONPUB;
  ObjVal : TCustCtnHECTOB_VALPUB;
  MVALTmp : TMasterCtnHECTOB_VALPUB;

begin
  inherited;
(*
       with MadTob do
       begin
         ObjGroupe := SetTOBGROUPE.CtnObject.ObjectDetails [SetTOBGROUPE.RecNo-1] as TCustCtnHECTOBGROUPEPUB;
         for i := 0 to tob_Don.CountElement -1 do
         begin
           ObjDON := tob_DON.ObjectItems[i] as TCustCtnHECTOB_DONPUB;

           MValTmp := ObjDon.CtnObjectByClassName ('TMasterCtnHECTOB_VALPUB') as TMasterCtnHECTOB_VALPUB;
           MValTmp.IDPUBLICATION := ObjGroupe.IDPUBLICATION;
           MVAlTmp.IDGROUPEDONNEE := ObjDon.IDGROUPEDONNEE;
           MVAlTmp.IDOBJDON := ObjDon.IDOBJ;
           if MValTmp.CountElement <> SetTOB_VAR.RecordCount then
           for j := 0 to SetTOB_VAR.RecordCount-1 do
           begin
             ObjVal := MValTmp.LCreateAndAddCtnObject as TCustCtnHecTOB_VALPUB;
             ObjVar := SetTOB_VAR.CtnObject.ObjectDetails [j] as TCustCtnHECTOB_VARPUB;
             ObjVAL.IDOBJDON := ObjDon.IDOBJ;
             ObjVal.IDPUBLICATION := ObjGroupe.IdPublication;
             ObjVAL.IDGROUPEDonnee := ObjDon.IDGroupeDonnee;
             ObjVal.IDOBJDON := ObjDon.IDOBJ;
             ObjVal.IDELEMENTVAR := ObjVar.IDELEMENT;
             ObjVal.Modified := true;
           end;
           SetTOB_DON.CtnObject.Refresh;
         end;
       end;
*)
end;


procedure TdetTOB_PUB.btnSupprimeRubriqueClick(Sender: TObject);
var
  ObjDon : TCustCtnHECTOB_DONPUB;

begin
  inherited;
  with MadTOB do
  begin
    ObjDON := TCustCtnHECTOB_DONPUB(SetTOB_DON.CtnObject.ObjectDetails[SetTOB_DON.Recno-1]);
    ObjDon.Suppress;
    SetTOB_DON.Refresh;
  end;
end;

procedure TdetTOB_PUB.btnEnleverXYClick(Sender: TObject);
var
  ObjGra : TCustCtnHECTOB_GRAPUB;
  ObjVar : TCustCtnHECTOB_VARPUB;
  Rec : longint;
  RecGra : longint;
  ObjGraRef : TCustCtnHECTOB_GRAPUB;
  i,j : integer;

begin
  inherited;

  with MADTOB do
  begin
    Rec := SetTOB_VAR.RecNo;
    RecGra := SetTOB_GRA.RecNo;
    ObjGraRef := SetTOB_GRA.CtnObject.ObjectDetails [SetTOB_GRA.RecNo-1] as TCustCtnHECTOB_GRAPUB;

    for i := 0 to SetTOB_VAR.RecordCount-1 do
    begin
      ObjVar := SetTOB_VAR.CtnObject.ObjectDetails [i] as TCustCtnHECTOB_VARPUB;
      ObjGra := ObjVar.CtnList.Locate ('idgroupedonnee',objgraref.idgroupedonnee) as TCustCtnHECTOB_GRAPUB;
      if ObjGra <> nil then
         ObjVar.Suppress (ObjGra);
    end;
    SetTOB_VAR.RecNo := Rec;
    SetTOB_GRA.Refresh;
  end;
end;

procedure TdetTOB_PUB.btnCopieListeClick(Sender: TObject);
var
  s : string;
  i : integer;

begin
  inherited;
  GrValeurs.SelectAll;
end;

procedure TdetTOB_PUB.btnCopierTousClick(Sender: TObject);
begin
  inherited;
  // Verification des données
  VerifieStockage;
  GrValeurs.SelectAll;
  GRVAleurs.PasteFromClipboard;
end;

end.
