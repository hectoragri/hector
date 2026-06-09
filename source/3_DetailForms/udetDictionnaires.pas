{ 13/06/2018 17:54:17 (GMT+2:00) > [herve.escriou] checked in   }
{ 02/06/2018 21:09:38 (GMT+2:00) > [herve.escriou] checked in   }
{ 03/05/2018 18:00:51 (GMT+2:00) > [herve.escriou] checked in   }
{ 14/04/2018 09:59:59 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 19:44:27 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 01:08:41 (GMT+2:00) > [sysdba] checked in   }
unit udetDictionnaires;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, Grids, dbgridsVert, dbGridVertPlus, DBGrids,
  JvExDBGrids, JvDBGrid, dbGridPlus, JPSplitr, PageControlEx, DragDropListBox,
  DictiosCtrls, DblListBox, JvExExtCtrls, JvNetscapeSplitter,
//  dfsSplitter,
  DblDicListBox, Data.DB;

type
  TdetDictionnaires = class(TADetSimple)
    btnExporterCSV: TToolButton;
    Panel1: TPanel;
    grDid: TDBControlGridVert;
    pc: TPageControlEx;
    TSGestionElement: TTabSheet;
    PanelDic: TPanel;
    TSChoixElement: TTabSheet;
    ChoixElements: TDoubleListBox;
    PanelDicGauche: TPanel;
    PanelDicDetail: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    grDicdetail: TDBControlGridVert;
    PaneldicHaut: TPanel;
    DBNavigDic: TDBNavigator;
    grDic: TDBControlGrid;
    JvNetscapeSplitter2: TJvNetscapeSplitter;
    PCDetail: TPageControlEx;
    TSSousDictionnaire: TTabSheet;
    lbSousDictionnaire: TDicListBox;
    TSTexteLong: TTabSheet;
    TSSynonymes: TTabSheet;
    MemoTexteLong: TDBMemo;
    MemoSynonymes: TDBMemo;
    tsCategorie: TTabSheet;
    ChoixCategories: TDoubleDicListBox;
    TSAgroEdi: TTabSheet;
    grAgroEdi: TDBControlGrid;
    NavAgroEdi: TDBNavigator;
    dfsSplitter1: TJvNetscapeSplitter;
    btnImporter: TToolButton;
    btnAjoutItems: TToolButton;
    btnExportMongodb: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure btnExporterCSVClick(Sender: TObject);
    procedure grDidCloseUp(Sender: TObject; FieldName: string);
    procedure FormShow(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure NavAgroEdiBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure btnImporterClick(Sender: TObject);
    procedure btnAjoutItemsClick(Sender: TObject);
    procedure btnExportMongodbClick(Sender: TObject);
    procedure grDicBeforePast(Sender: TObject; var aDoPast: Boolean);
  private
    { Déclarations privées }
    procedure CanEditDictios;
    procedure ActualiseChoixCategorie;
    procedure SauveChoixCategorie;
    procedure SauveChoixVisible;
    procedure ActualiseAgroEdi;
    procedure SauveAgroEdi;
  protected
    function getCanModify: boolean; override;
    procedure InterpreteMessage (WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;

(*
type
  TLangRec = record
    lcid: UInt32;
    cultureCode: string;
    cultureName: string;
    langName: string;
    nativeLangName: string;
  end;

const
{$I DKL_LanguageCodes.inc}
*)

implementation

uses
  uMADDic, UMADLogin,idDictios,Dictios,
//  uExpertDic_items,
  UExpertDIC, ObjetsStatutLib,
  uMessages,ctnsystools,
  Clipbrd,Controltools,
  dkLang ;

{$R *.dfm}


procedure TDetDictionnaires.CanEditDictios;
begin
//  skriv.Enabled :=

  if IntegerIsIn(madDic.DID.IdObj,[
(*
                                      idDic[diDicVarietes],
                                      idDic[diDicProduitHerbicide],
                                      idDic[diDicProduitInsecticide],
                                      idDic[diDicProduitFongicide],
                                      idDic[diDicProduitInsFongicide],
                                      idDic[diDicProduitInsHerbicide],
                                      idDic[diDicProduitNematicide],
                                      idDic[diDicProduitMolluscicide],
                                      iddic[diDicProduitAdjuvant],
                                      iddic[diDicProduitMouillant],
                                      idDic[diDicProduitBiostimulant],
                                      idDic[diDicMatiereActive],
                                      idDic[diDicEngraisChimique],
                                      idDic[diDicEngraisOligo],
                                      idDic[diDicAmendementCA],
                                      idDic[diDicAmendementORG],
                                      idDic[diDicAmendementMG],
*)

                                      idDic[diDicUtilisateurWebtheque],
                                      idDic[diDicNiveauDesherbage],
                                      idDic[diDicGroupeDossierWebtheque],
                                      idDic[diDicAuteursPhototheque],
                                      idDic[diDicAuteursWebtheque],
                                      idDic[diDicModerateursWebtheque],
                                      idDic[diDicAuteursPhoto],
                                      idDic[diDicListeUtilisateursHector]
                                      ]) then
  begin
    ReadOnlyControls([DBNavigDic,grDic,grDicdetail, MemoTexteLong,MemoSynonymes,ChoixElements],True);
    EnableControls([DBNavigDic],false);
  end;
end;

procedure TDetDictionnaires.InterpreteMessage (WParam,Lparam:Longint);
var
  t : boolean;
  i : integer;
  j :integer;

begin
  case Wparam of
    WpAfterScrollDIC : //afterscroll
      begin
        if MadDic.Dic.IdSousDictionnaire <> 0 then
           lbSousDictionnaire.IDDictionary := MadDic.Dic.IdSousDictionnaire
         else
           lbSousDictionnaire.Dictionary := didicVide;
        ActualiseChoixCategorie;
      end;
    WpBeforeScrollDIC : //afterscroll
      begin
        SauveChoixCategorie;
      end;
    wpRefresDetail :
      begin
        if madDic.DID.IdObjSource <> 0 then
           begin
             PC.ActivePage := self.TSChoixElement;
             ChoixElements.ItemsLeft.Clear;
             ChoixElements.ItemsRight.Clear;
             ChoixElements.ItemsLeft.AddStrings(Dictionnaires.Dictionnaire (madDic.DID.IdObjSource,madDic.DID.lcid,madDic.DID.idCulture,Dictionnaires.Databasename));
             ChoixElements.ItemsRight.AddStrings(Dictionnaires.Dictionnaire (madDic.DID.IdObj,madDic.did.lcid,madDic.DID.idCulture,Dictionnaires.Databasename));
             // verification de la liste droite
             i := 0;
             while (i < ChoixElements.ItemsRight.count) do
             begin
               j := ChoixElements.ItemsLeft.IndexOf(ChoixElements.ItemsRight[i]);
               if j < 0 then
                  ChoixElements.ItemsRight.Delete(i)
                else
                  inc (i);
             end;
             // vide la liste gauche
             for i := 0 to ChoixElements.ItemsRight.Count - 1 do
             begin
               j := ChoixElements.ItemsLeft.IndexOf(ChoixElements.ItemsRight[i]);
               ChoixElements.ItemsLeft.Delete(j);
             end;
           end
         else
           begin
             PC.ActivePage := self.TSGestionElement;
           end;

//        CanEditDictios;
      end;
  end;
end;

procedure TdetDictionnaires.NavAgroEdiBeforeAction(Sender: TObject;  Button: TNavigateBtn);
begin
  inherited;
	case Button of
		nbPost :
			begin
				Abort;
			end;
		nbInsert :
			begin
				try
					if (sender as TDBNavigator).Datasource.Dataset.State in [dsInsert,dsEdit] then
						 (sender as TDBNavigator).Datasource.Dataset.Post;
						 (sender as TDBNavigator).Datasource.Dataset.Append;
				except
				end;
				Abort;
			end;
	end;
end;

function TDetDictionnaires.getCanModify: Boolean;
begin
  Result := MADLogin.IsAdministrateur;
end;


procedure TdetDictionnaires.grDicBeforePast(Sender: TObject; var aDoPast: Boolean);
type
  TCol = record
    colID : integer;
    colName : string;
  end;
var
  s,s2 : string;
  i,j : Integer;
  InsertRows : integer;
  InsertCols : integer;
  oldRecno : integer;
  cols : array of TCol;
  lCol : TCol;
  colIdElement : integer;

  procedure CopyRowFromClipBoard (aValue: string);
  var
    ki : integer;
    Co : integer;
    c : TCol;

  begin
    if dgIndicator in GrDic.Options then
       Co := 1
     else
       Co := 0;

    for ki := 0 to GrDic.Columns.Count-1 do
    begin
      for c in cols do
      begin
        if SameText (GrDic.columns[ki].FieldName,c.ColName) then
           begin
             GrDic.cells[ki,0] := ReadSubstring([#9,#13,#$A,#$D],aValue,c.colID+1);
             Break;
           end;
      end;
    end;
  end;



begin
  inherited;
  // copie les items en tenant compte de idelement
  // test la grille active et le contenu du presse papier
  // 2 colonnes : numéric;string
  s := ClipBoard.AsText;
  if s = '' then exit;
   InsertRows := DecryptRowCount (#10,s);

   InsertCols := DecryptColCount (#13,#9,s);
   If InsertRows * InsertCols = 0 then exit;
   oldRecno := grDic.Datasource.Dataset.Recno;
   grDic.BeginUpdate;
   try
     S2 := ReplaceStrStr (ReadSubstring([#10],s,1),#$D,'');
     setLength(cols,0);
     colIdelement := -1;
     // recherche des colonnes à coller
     for i := 0 to InsertCols-1 do
     begin
       lcol.colName := ReadSubstring([#9,#13,#$A,#$D],s2,i+1);
       lcol.colID := i;
       cols := cols+[lcol];
       if SameText (lcol.colName,'idelement') then
          colIdElement := i;
     end;

     for i := 2 to InsertRows do
     begin
       S2 := ReplaceStrStr (ReadSubstring([#10],s,i),#$D,'');
       if s2 <> '' then
          begin
            if grDic.Datasource.Dataset.Locate ('idelement',ReadSubstring([#9,#13,#$A,#$D],ReplaceStrStr (S2,#$A,'')+#10,colIdElement+1),[]) then
               begin
                 if (not (grDic.Datasource.Dataset.Eof)) then
                    begin
                      grDic.Datasource.Dataset.Edit;
                    end;

                 S2 := ReplaceStrStr (S2,#$A,'');
                 CopyRowFromClipBoard (S2+#10);
                 grDic.Datasource.Dataset.Post;
               end;
           end;

       end

   finally
     grDic.Datasource.Dataset.Recno := oldRecno;
     grDic.EndUpdate;
   end;


  aDoPast := false;
end;

procedure TdetDictionnaires.grDidCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  //
end;

procedure TdetDictionnaires.FormCreate(Sender: TObject);
var
  langRec: TLangRec;
  s : string;

begin
  inherited;
  if Maddic = nil then
     begin
       Application.CreateForm(TMADDic, MADDic);
       MADdic.Prepare;
     end;

  for langRec in LangRecs do
  begin
    s := langRec.cultureCode+'-'+langRec.cultureName+' - '+langRec.langName+'-'+langRec.nativeLangName;
//    cbLangsource.Items.Add(s);
//    cbLangTarget.Items.Add(s);
//    CreateNewItem (939,dictionnaires.LCID, LangRec.lcID,LangRec.cultureName+ ' - '+LangRec.cultureCode,LangRec.cultureCode);
  end;

  PC.ActivePage := self.TSGestionElement;
end;

procedure TdetDictionnaires.FormShow(Sender: TObject);
begin
  inherited;
  if MadDic.DID.IdObjSource=0 then
     PC.ActivePage := self.TSGestionElement
   else
     PC.ActivePage := self.TSChoixElement;
   CanEditDictios;
   ChoixCategories.leftDictionary := diDicDictioCategorieElement;
end;

procedure TdetDictionnaires.OKClick(Sender: TObject);
(*
var
  obj : TMasterCtnHecDic_visible;
  o : TCustCtnHecDic_visible;
  i , j, c : integer;
*)

begin
  inherited;
  Dictios.CreateNewItem (IdDic[DidicDictionnaireApplication],Dictionnaires.lcid,MadDic.DID.IdCulture,MadDic.DID.idobj,
              MadDic.DID.LCIDStr+'-'+IntToStr (MadDic.DID.IdCulture)+'-'+MadDic.DID.Famille+'-'+MadDic.DID.sousFamille,
              '',0,madDic.DiD.IdObj,0,0,true);
  MadDic.DID.DateModification := now;
  MadDic.DID.Store;
  if MadDic.DID.IdObjSource <> 0 then
     begin
       SauveChoixVisible;
     end;

  SauveChoixCategorie;
   // Rafraichit les dictionnaires

   // mise à jour de la fiche browse
  MADDic.DID.TransferToDataSet(MadDic.BDID);

  Dictios.Dictionnaires.DeCharge(MadDic.DID.IdObj,madDic.did.lcid,madDic.did.idculture,true,'');

  // rafraichir les dictionnaires catégorie, unité,...
  ChoixCategories.leftDictionary := diDicVide;
  ChoixCategories.leftDictionary := diDicDictioCategorieElement;
end;

procedure TdetDictionnaires.SauveAgroEdi;
begin

end;

procedure TdetDictionnaires.SauveChoixCategorie;
var
  msyn : TMasterCtnHecDicsyn;
  o : TCustCtnHecDicsyn;
  odic : TCustCtnHecDic50;
  i , j, c : integer;

begin
  begin
    odic := maddic.Did.CurrentObjectItems as TCustCtnHecDic50;
    if odic = nil then Exit;
    msyn := odic.CtnObjectByClassName('TMasterCtnHecDicsyn') as TMasterCtnHecDicsyn;
    if msyn= nil then Exit;
       // suppression
    j := 0;
    c := MSyn.countElement;
    for i := c-1 downto 0 do
    begin
      o := MSyn.ObjectItems[i]as TCustCtnHecDicsyn;
      if o<>nil then
         j := ChoixCategories.ItemsRight.IndexOf(Dictios.Dictionnaires.IdToLibelle(o.IdDictionnaire_f,msyn.lcid,msyn.idculture, o.IdElement_f,''));
         if j= -1  then
            msyn.CtnList.Suppress(o);
    end;
    // Ajoute
    for i := 0 to ChoixCategories.ItemsRight.Count - 1 do
    begin
      j := Dictios.Dictionnaires.LibelleToID(idDic [diDicDictioCategorieElement],msyn.lcid,msyn.idculture, ChoixCategories.ItemsRight[i],'');
      if msyn.CtnList.Locate('idelement_f',j) = nil then
         begin
           o := msyn.CtnList.CreateAndAddCtnObject as TCustCtnHecDicsyn;
           o.IdElement_f := j;
           o.IdDictionnaire_f := idDic [diDicDictioCategorieElement];
           o.LCID_f := msyn.LCID;
         end;
    end;
//    msyn.store;
  end;
end;

procedure TdetDictionnaires.ActualiseAgroEdi;
begin

end;

procedure TdetDictionnaires.ActualiseChoixCategorie;
var
  msyn : TMasterCtnHecDicsyn;
  i : integer;
  o : TCustCtnHecDicsyn;
  odic : TCustCtnHecDic50;
  s : AnsiString;
  j : integer;

begin
  begin
    ChoixCategories.RightBox.Clear;
    ChoixCategories.leftBox.Dictionary := diDicvide;
    ChoixCategories.leftBox.Dictionary := diDicDictioCategorieElement;
    odic := maddic.Did.CurrentObjectItems as TCustCtnHecDic50;
    if odic = nil then Exit;
    msyn := odic.CtnObjectByClassName('TMasterCtnHecDicsyn') as TMasterCtnHecDicsyn;
    if msyn= nil then Exit;
    MSyn.IdDictionnaire :=  odic.IdDictionnaire;
    MSyn.IdElement := odic.IdElement;
//    MSyn.Load;
    for i := 0 to MSyn.CountElement-1 do
    begin
      o := MSyn.ObjectItems[i] as TCustCtnHecDicsyn;
      s := o.AttributeByName('idelement_f').AsDictioItem;
      ChoixCategories.RightBox.Items.Add(s);
      j := ChoixCategories.leftBox.Items.indexOf(s);
      ChoixCategories.leftBox.Items.Delete(j);
    end;
  end;
end;

procedure TdetDictionnaires.SauveChoixVisible;
var
  obj : TMasterCtnHecDic_visible;
  o : TCustCtnHecDic_visible;
  i , j, c : integer;

begin
  obj := TMasterCtnHecDic_visible.Create(self);
  try
    obj.CreateCtnLink := true;
    obj.IdDictionnaire := MadDic.DID.IdObj;
    obj.LCID := Maddic.did.lcid;
    obj.IdCulture := Maddic.did.IdCulture;
    obj.load;
    // suppression
    j := 0;
    c := obj.countElement;
    for i := c-1 downto 0 do
    begin
      o := obj.ObjectItems[i]as TCustCtnHecDic_visible;
      if o<>nil then
         j := ChoixElements.ItemsRight.IndexOf(Dictios.Dictionnaires.IdToLibelle(MadDic.DID.IdObjSource,MadDic.DID.lcid,MadDic.DID.idculture, o.IdElement,''));
      if j= -1  then
         obj.CtnList.Suppress(o);
    end;
    // Ajoute
    for i := 0 to ChoixElements.ItemsRight.Count - 1 do
    begin
      j := Dictios.Dictionnaires.LibelleToID(MadDic.DID.IdObjSource,MadDic.DID.lcid,MadDic.DID.idculture, ChoixElements.ItemsRight[i],'');
      if obj.CtnList.Locate('idelement',j) = nil then
         begin
           o := obj.CtnList.CreateAndAddCtnObject as TCustCtnHecDic_visible;
           o.IdElement := j;
           o.lcid := Maddic.did.lcid;
           o.IdCulture := Maddic.did.IdCulture;
           o.Visible := true;
           o.Actif := true;
           o.idrecord := o.GetNewId;
           o.IdOrdre := o.idrecord;
         end;
    end;
    obj.store;
  finally
    obj.free;
  end;
end;

procedure TdetDictionnaires.SkrivClick(Sender: TObject);
begin
  inherited;
  if BorderStyle= bsSizeable then // dialogue
     begin

     end;
   CanEditDictios;
end;



procedure TdetDictionnaires.btnExporterCSVClick(Sender: TObject);
begin
  inherited;
//

  Clipboard.AsText := Dictionnaires.DictionnaireAsCSV2(MadDic.did.IdObj,madDic.did.lcid,MadDic.DID.idculture,false,'',false);
end;

procedure TdetDictionnaires.btnExportMongodbClick(Sender: TObject);
begin
  inherited;

  ActiveProgressBarDlg ('Export du dictionnaire dans la base PostgreSql');
  try
    ProgressBarDlg (30);
    MadDic.ExportPGSQL;
    MadDic.DID.DateExport := now;
    ProgressBarDlg (80,'Export terminé');
    MadDic.DID.Store (['dateexport']);
    MADDic.DID.TransferToDataSet(MadDic.BDID);
  finally
    DesactiveProgressBarDlg;
  end;
end;

procedure TdetDictionnaires.btnAjoutItemsClick(Sender: TObject);
var
  expert : TExpertDIC;

begin
  inherited;
  expert := TExpertDIC.Create(self);
  try
    expert.rgImport.itemIndex := 1;
    expert.IdDictionnaire := MadDic.DID.IdObj;
    expert.lcid := MadDic.did.lcid;
    expert.IdCulture := MadDic.DID.IdCulture;
    expert.ShowModal;
    if Expert.Modalresult = mrok then
       Begin
         //refresh de la grille
         MadDic.DID.Modified := true;
         MadDic.DID.load;
       End;

  finally
    expert.Free;
  end;
end;

procedure TdetDictionnaires.btnImporterClick(Sender: TObject);
var
  Expert : TExpertDIC;

begin
  Expert := TExpertDIC.Create (nil);
  try
    Expert.IdDictionnaire := MadDic.DID.IdObj;
    expert.lcid := MadDic.did.lcid;
    expert.IdCulture := MadDic.DID.IdCulture;
    Expert.ShowModal;
    if Expert.Modalresult = mrok then
       Begin
         MadDic.DID.Modified := true;
         MadDic.DID.load;
       End;
  finally
    Expert.Free;
  end;
end;

end.
