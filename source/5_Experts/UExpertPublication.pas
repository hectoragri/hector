{ 06/06/2012 20:12:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/01/2005 10:41:06 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UExpertPublication;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  Grids, dbgridsVert, dbGridVertPlus, Db, HeCtn, StdCtrls,
  DragDropListBox, CtnHecTob_VARPubLib, CtnHecTOB_DONPubLib, CtnHecTob_VALPubLib,
  ctnHecTOBGROUPEPUBLib, DBCtrls, DBGrids,
  JvDBControls,
  dbGridPlus,
  PageControlEx, ExpertManager, CtnHecTOB_PUBLib, DblListBox, DictiosCtrls,
  FIBQuery, FIBDataSet,pFIBDataset,
  JvExDBGrids, JvDBGrid;

type
  TExpertPublication = class(TAexpert)
    TOB_PUB: TCtnHECTOB_PUB;
    setTOB_PUB: TCtnDataSet;
    STOB_PUB: TDataSource;
    GR: TDBControlGridVert;
    TS0Varietes: TTabSheet;
    TS1Groupes: TTabSheet;
    TS2Rubriques: TTabSheet;
    Panel2: TPanel;
    Panel4: TPanel;
    LTOB_DONPUB: TCtnObjectList;
    LTOB_VARPUB: TCtnObjectList;
    TOB_DONPUB: TCtnHECTOB_DONPUB;
    TOB_VARPUB: TCtnHECTOB_VARPUB;
    MTOB_DONPUB: TMasterCtnHECTOB_DONPUB;
    MTOB_VARPUB: TMasterCtnHECTOB_VARPUB;
    MTOBGROUPEPUB: TMasterCtnHECTOBGROUPEPUB;
    LTOB_GROUPEPUB: TCtnObjectList;
    TOBGROUPEPUB: TCtnHECTOBGROUPEPUB;
    Panel5: TPanel;
    SETTOBGROUPEPUB: TCtnDataSet;
    STOBGROUPEPUB: TDataSource;
    GRGroupes: TDBControlGrid;
    GRVGroupes: TDBControlGridVert;
    NavigGroupes: TDBNavigator;
    TabCRubriques: TTabControlEx;
    ExpertManager: TExpertManager;
    SourceVarietes: TDoubleListBox;
    SourceRubrique: TDoubleListBox;
    chkVarCommerciales: TCheckBox;
    Campagnes: TDicComboBox;
    Label1: TLabel;
    QVar: TpFIBDataSet;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GRCloseUp(Sender: TObject; FieldName: String);
    procedure SETTOBGROUPEPUBBeforeDelete(DataSet: TDataSet);
    procedure SETTOBGROUPEPUBAfterInsert(DataSet: TDataSet);
    procedure ExpertManagerChanging(Etape: Integer; AllowChange: Boolean);
    procedure ExpertManagerBeforeNext(Sender: TObject);
    procedure NavigGroupesBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure TabCRubriquesChanging(Sender: TObject; var AllowChange: Boolean);
    procedure TabCRubriquesChange(Sender: TObject);
    procedure SETTOBGROUPEPUBAfterDelete(DataSet: TDataSet);
    procedure SETTOBGROUPEPUBAfterPost(DataSet: TDataSet);
    procedure RubriquesMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure SourceVarietesRightChange(Sender: TObject);
    procedure SourceRubriqueRightChange(Sender: TObject);
    procedure chkVarCommercialesClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
    procedure TabCRubriquesUpdate;
  public
    { Déclarations publiques }
    CreateNewPublication : boolean;
    procedure Prepare;
  end;


implementation

{$R *.DFM}
uses
  CtnDbTools,CtnSysTools,Dictios,IdDictios, CtnConsts,UMadTOB,UMadLogin,CtnHecTob50Lib;

procedure TExpertPublication.btn_okClick(Sender: TObject);
var
  i,j,l : integer;
  DONTmp : TCustCtnHecTOB_DONPub;
  VARTmp : TCustCtnHecTOB_VARPub;
  MVALTmp : TMasterCtnHECTOB_VALPUB;
  VALTmp : TCustCtnHECTOB_VALPUB;
  NbRubriques,NbVarietes : integer;
  ObjTmp : TCustCtnHecTOBGROUPEPUB;
  MDonTmp : TCustomCtnObject;
  GraTmp : TCustCtnHECTOB_GRAPUB;

begin
  TOB_PUB.DateCreation := Date;
  TOB_PUB.IdAuteur := MADLogin.IdUtilisateur;
  TOB_PUB.IdPublication := Dictios.CreateNewItem (IdDic[DidicPublicationType],TOB_PUB.IdPublication,TOB_PUB.Nom,'');
  if TOB_PUB.Annee = '' then
     TOB_PUB.Annee := YearToString(Now);

  NbVarietes := SourceVarietes.ItemsRight.Count;
  if NbVarietes <> 0 then
     begin
       for i := 0 to SourceVarietes.ItemsRight.Count-1 do
       begin
         VarTmp := MTOB_VARPUB.LCreateAndAddCtnObject as TCustCtnHecTOB_VARPUB;
         VarTmp.CreateCtnLink := true;
         VarTmp.IDELEMENT := Dictionnaires.LibelleToID (idDic[diDicVarietes],SourceVarietes.ItemsRight[i],'');
         VarTmp.IDVARIETE := IdElementToCodeObjet (VarTmp.IdElement);
         VarTmp.ORDRETIRAGE := i+1;
         VarTmp.CreateCtnLink := true;
         for l := 0 to MTOBGROUPEPUB.CountElement -1 do
         begin
           // Création des radars
           GraTmp := VarTmp.LCreateAndAddCtnObject as TCustCtnHECTOB_GRAPUB;
           GraTmp.IDPUBLICATION := VarTmp.IDPUBLICATION;
           GraTmp.IDVARIETE := VarTmp.IDVARIETE;
           ObjTmp := MTOBGROUPEPUB.ObjectItems[l] as TCustCtnHecTOBGroupePub;
           GraTmp.IDGROUPEDONNEE := ObjTmp.IDGROUPEDONNEE;
           GraTmp.FORMATIMAGE := 'JPG';
           GraTmp.IdTypeGraphique := 0;
           GraTmp.Modified := true;
         end;
       end;
     end;


  for l := 0 to MTOBGROUPEPUB.CountElement -1 do
  begin
    ObjTmp := MTOBGROUPEPUB.ObjectItems[l] as TCustCtnHecTOBGroupePub;
    MDonTmp := ObjTmp.CtnObjectByClassName (MTOB_DONPUB.ClassName);
    NbRubriques := MDonTmp.CountElement;
    if NbVarietes*NbRubriques <> 0 then
       begin
         MVALTmp := TMasterCtnHECTOB_VALPUB.Create (self);
         try
           MVALTmp.CreateCtnLink := true;
           for i := 0 to NbRubriques -1 do
           begin
             MVALTmp.ClearAllContent;
             DonTmp := MDonTmp.ObjectItems [i] as TCustCtnHecTOB_DONPUB;
             DonTmp.AFFICHEVALEUR := ObjTmp.AFFICHEVALEUR;
             DonTmp.AFFICHETEMOIN := ObjTmp.AFFICHETEMOIN;
             MVALTmp.IDOBJDON := DonTmp.IDOBJ;
             MVALTmp.IDPUBLICATION := TOB_PUB.IdPublication;
             MVALTmp.IDGROUPEDonnee := DonTmp.IDGroupeDonnee;
             for j := 0 to NbVarietes -1 do
             begin
               ValTmp := MValTmp.LCreateAndAddCtnObject as TCustCtnHecTOB_VALPUB;
               VarTmp := MTOB_VARPUB.ObjectItems [j] as TCustCtnHecTOB_VARPUB;
               ValTmp.IDOBJDON := DonTmp.IDOBJ;
               ValTmp.IDELEMENTVAR := VarTmp.IDELEMENT;
             end;

           MVALTmp.Store;
         end;
       finally
         MVALTmp.Free;
       end;
     end;
  end;

  if CreateNewPublication then
     begin
       TOB_PUB.Store;

       if not MADTOB.BTOB_PUB.Transaction.inTransaction then
          MADTOB.BTOB_PUB.Transaction.Active := true;
       MADTOB.BTOB_PUB.Append;
       TOB_PUB.TransferToDataSet(MADTOB.BTOB_PUB);
     end;

  inherited;
end;

procedure TExpertPublication.FormShow(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
  Btn_Ok.Enabled := false;
  SourceVarietes.ItemsLeft := Dictionnaires.Dictionnaire (idDic[diDicVarietes],'');
  SourceRubrique.ItemsLeft := Dictionnaires.Dictionnaire (idDic[diDicPublicationRubrique],'');
  TOBGROUPEPUB.CreateCtnLink := true;
  if not CreateNewPublication then
     begin
//       MTOB_DONPUB.ctnmastersource := MTOBGROUPEPUB;
//       MTOB_DONPUB.CtnMasterFields := 'IDPUBLICATION;IDGROUPEDONNEE;';
     end;
end;

procedure TExpertPublication.GRCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if Trim(TOB_PUB.Nom)= '' then
     begin
//       Btn_OK.enabled := false;
       Btn_Neste.enabled := false;
       exit;
     end;
  if (TOB_PUB.Nom <> '') then
     begin
//       Btn_OK.Enabled := true;
       Btn_Neste.enabled := true;
     end;
end;

procedure TExpertPublication.SETTOBGROUPEPUBBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  try
    TabCRubriques.Tabs.Delete (Dataset.Recno-1);
  except
  end;
end;

procedure TExpertPublication.SETTOBGROUPEPUBAfterInsert(DataSet: TDataSet);
begin
  inherited;
  Dataset.Post;
end;

procedure TExpertPublication.ExpertManagerChanging(Etape: Integer; AllowChange: Boolean);
begin
  inherited;
  if (ExpertManager.PageControl.ActivePage = TS1Groupes) then
     begin
       if MTOBGROUPEPUB.CountElement = 0 then
          begin
            ShowMessage ('Vous devez créer des groupes de rubriques');
            AllowChange := false;
          end;

     end;
end;

procedure TExpertPublication.ExpertManagerBeforeNext(Sender: TObject);
var
  i : integer;
  ObjTmp : TCtnHecTOBGROUPEPUB;
  AllowChange : boolean;

begin
  inherited;
  if (ExpertManager.PageControl.ActivePage = TS1Groupes) then
     begin
       if SETTOBGROUPEPUB.State in [dsEdit,dsInsert] then
          SETTOBGROUPEPUB.Post;
       TabCRubriques.TabIndex := 0;
     end
   else
  if (ExpertManager.PageControl.ActivePage = TS2Rubriques) then
     begin
       TabCRubriquesChanging(self,AllowChange);
     end;
end;

procedure TExpertPublication.NavigGroupesBeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TExpertPublication.TabCRubriquesChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  TabCRubriquesUpdate;
end;

procedure TExpertPublication.TabCRubriquesUpdate;
var
  ObjTmp : TCustCtnHecTOBGROUPEPUB;
  MDonTmp : TCustomCtnObject;
  i : integer;
  NbRubriques : integer;
  DONTmp : TCustCtnHecTOB_DONPub;

begin
  ObjTmp := MTOBGROUPEPUB.ObjectItems[TabCRubriques.TabIndex] as TCustCtnHecTOBGroupePub;
  MDonTmp := ObjTmp.CtnObjectByClassName (MTOB_DONPUB.ClassName);
  NbRubriques := SourceRubrique.ItemsRight.Count;
  if NbRubriques <> 0 then
     begin
       MDONTmp.CtnList.FreeAll;
       for i := 0 to SourceRubrique.ItemsRight.Count-1 do
       begin
         DonTmp := MDONTmp.LCreateAndAddCtnObject as TCustCtnHecTOB_DONPUB;
         DonTmp.DATECREATION := Date;
         DonTmp.IDRUBRIQUEPUBLICATION := Dictionnaires.LibelleToID (idDic[diDicPublicationRubrique],SourceRubrique.ItemsRight[i],'');
         DonTmp.LIBELLE := SourceRubrique.ItemsRight[i];
       end;
     end;
end;

procedure TExpertPublication.TabCRubriquesChange(Sender: TObject);
var
  ObjTmp : TCustCtnHecTOBGROUPEPUB;
  MDonTmp : TCustomCtnObject;
  DONTmp : TCustCtnHecTOB_DONPub;
  i : integer;
  NbRubriques : integer;

begin
  inherited;
  ObjTmp := MTOBGROUPEPUB.ObjectItems[TabCRubriques.TabIndex] as TCustCtnHecTOBGroupePub;
  MDonTmp := ObjTmp.CtnObjectByClassName (MTOB_DONPUB.ClassName);
  SourceRubrique.ItemsLeft.Clear;
  SourceRubrique.ItemsLeft := Dictionnaires.Dictionnaire (idDic[diDicPublicationRubrique],'');
  SourceRubrique.ItemsRight.Clear;
  for i := 0 to MDonTmp.CountElement -1 do
  begin
    DonTmp := MDonTmp.ObjectItems [i] as TCustCtnHecTOB_DONPUB;
    SourceRubrique.ItemsRight.Add (DonTmp.LIBELLE);
    with SourceRubrique.ItemsLeft do
     Delete (IndexOf (DonTmp.LIBELLE));
  end;
end;

procedure TExpertPublication.SETTOBGROUPEPUBAfterDelete(DataSet: TDataSet);
begin
  inherited;
  if Dataset.RecordCount = 0 then
     ExpertManager.BtnSuite.Enabled := false;
end;

procedure TExpertPublication.SETTOBGROUPEPUBAfterPost(DataSet: TDataSet);
var
  ObjTmp : TCustCtnHecTOBGROUPEPUB;

begin
  inherited;
  ExpertManager.BtnSuite.Enabled := true;
  ObjTmp := MTOBGROUPEPUB.ObjectItems[Dataset.Recno-1] as TCustCtnHecTOBGroupePub;
  if Dataset.RecordCount <= TabCRubriques.Tabs.Count then
     begin
       TabCRubriques.Tabs [Dataset.recno-1] := ObjTmp.Nom;
       exit;
     end;
  try
    if Dataset.recno = Dataset.RecordCount then
       TabCRubriques.Tabs.Add (ObjTmp.Nom)
     else
       TabCRubriques.Tabs.Insert(Dataset.recno-1,ObjTmp.Nom)
  except
  end;
end;

procedure TExpertPublication.RubriquesMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  TabCRubriquesUpdate;
end;

procedure TExpertPublication.SourceVarietesRightChange(Sender: TObject);
begin
  inherited;
  if SourceVarietes.ItemsRight.Count <> 0 then
     Btn_Neste.enabled := true
    else
     Btn_Neste.enabled := false;
end;

procedure TExpertPublication.SourceRubriqueRightChange(Sender: TObject);
var
  i : integer;
  ObjTmp : TCustCtnHecTOBGROUPEPUB;
  MDonTmp : TCustomCtnObject;

begin
  inherited;
  TabCRubriquesUpdate;
  for i := 0 to MTOBGROUPEPUB.CountElement -1 do
  begin
    ObjTmp := MTOBGROUPEPUB.ObjectItems[i] as TCustCtnHecTOBGroupePub;
    MDonTmp := ObjTmp.CtnObjectByClassName (MTOB_DONPUB.ClassName);
    if MDonTmp.CountElement = 0 then
       begin
         Btn_Neste.enabled := false;
         exit;
       end;
  end;
  Btn_Neste.enabled := true;
end;

procedure TExpertPublication.chkVarCommercialesClick(Sender: TObject);
begin
  inherited;
  if chkVarCommerciales.Checked then
     begin
//       Campagnes.Enabled := true;
       with QVar do
       begin
         Params[0].Asinteger := Campagnes.ItemID;
         Open;
//         SourceVarietes.ItemsLeft := Dictionnaires.Dictionnaire (idDic[diDicVarietes]);
         SourceVarietes.ItemsLeft.Clear;
         while not QVAR.EOF do
         begin
           SourceVarietes.ItemsLeft.Add (FieldByName ('nom').AsString);
           QVAR.Next;
         end;
         Close;
       end;
     end
   else
     begin
//       Campagnes.Enabled := false;
       SourceVarietes.ItemsLeft.Clear;
       SourceVarietes.ItemsLeft := Dictionnaires.Dictionnaire (idDic[diDicVarietes],'');
     end;
end;

procedure TExpertPublication.FormCreate(Sender: TObject);
begin
  inherited;
  CreateQuery (self,QVAR,stAliasHector_Base,nil);
//  BTOB.Unidirectional := false;
  QVAR.Transaction.Active := true;
end;

procedure TExpertPublication.Prepare;
var
  i : integer;

begin
(*
  for i := 0 self. to MDonTmp.CountElement -1 do
  begin
    DonTmp := MDonTmp.ObjectItems [i] as TCustCtnHecTOB_DONPUB;
    self.SourceVarietes.ItemsRight.Add (DonTmp.LIBELLE);
    with SourceRubrique.ItemsLeft do
     Delete (IndexOf (DonTmp.LIBELLE));
  end;
*)
end;

end.
