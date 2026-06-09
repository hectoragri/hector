{ 03/12/2012 22:28:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/08/2012 21:42:00 (GMT+2:00) > [escriou2] checked in   }
{ 24/08/2012 22:58:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2012 22:58:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2012 18:30:38 (GMT+2:00) > [escriou2] checked in   }
unit UExpertDeplacementLOC;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Grids,
  dbgridsVert, dbGridVertPlus, Data.DB, HeCtn, CtnHecLoc50Lib, Vcl.DBGrids,
  JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.Mask, CtnDbCtrls, UMessages,
  CtnHecPar50lib, CtnHecExp50Lib, FIBDataSet, pFIBDataSet, FIBQuery, pFIBQuery,
  FIBDatabase, pFIBDatabase, HeGenericCtnObject, AdvCombo, Lucombo, HistoryCombo,
  JvExExtCtrls, JvNetscapeSplitter;

type
  TExpertDeplacementLOC = class(TAexpert)
    rgOptionsDeplacement: TRadioGroup;
    TSChangeProprietaire: TTabSheet;
    TSDeplacementInfoIntra: TTabSheet;
    grInfo: TDBControlGridVert;
    GrInfoLocalisation: TDBControlGridVert;
    SLOC: TDataSource;
    Panel2: TPanel;
    Panel4: TPanel;
    TSDeplacementInfoInter: TTabSheet;
    Panel5: TPanel;
    Panel6: TPanel;
    Label1: TLabel;
    Panel7: TPanel;
    Label2: TLabel;
    dbl: TDBLookup;
    ckMigreAussiInfos: TCheckBox;
    TmpLOC: TCtnHecloc50;
    SetLocTmp: TCtnDataSet;
    LLocTmp: TCtnObjectList;
    ASource: TDataSource;
    BPAR: TpFIBDataSet;
    grLPARSource: TDBControlGrid;
    PAR: TCtnHECPAR50;
    DatasetPAR: TCtnDataSet;
    SourcePAR: TDataSource;
    BoxParcelleTarget: TComboBox;
    Panel8: TPanel;
    EdtParcelleName: TEdit;
    BEXP: TpFIBDataSet;
    ASource2: TDataSource;
    Panel9: TPanel;
    EdtChercheExp: THistoryComboBox;
    BoxParcelleTarget2: TComboBox;
    EdtParcelleName2: TEdit;
    grEXP: TDBControlGrid;
    TmpEXP: TCtnHECEXP50;
    SetEXPTemp: TCtnDataSet;
    SEXP: TDataSource;
    grLOCSource: TDBControlGridVert;
    grEXPSource: TDBControlGridVert;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel10: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    procedure rgOptionsDeplacementClick(Sender: TObject);
    procedure grInfoCloseUp(Sender: TObject; FieldName: string);
    procedure btn_okClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure BoxParcelleTargetChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure EdtChercheExpKeyPress(Sender: TObject; var Key: Char);
    procedure grEXPMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BoxParcelleTarget2Change(Sender: TObject);
  private
    fStrChercheExploitation : string;
    function ChangeTypeProprietaire(locsource : TCustCtnHecLoc50;clecible : ansistring): boolean;
    { Déclarations privées }
    procedure SetIdentObj(aLOC:TCustCtnHECLOC50=nil);
  public
    { Déclarations publiques }
    LOCLocal: TCustCtnHecLoc50; //Attrib par l'appelant.
    procedure Cherche (str: string);
  end;



implementation

{$R *.dfm}
uses
  CtnHecIpr50Lib, CtnHecBib50Lib,
  Constantes, ctnhecana50lib,
  Informations,
  DictiosCtrls,
  ControlTools,CtnDbTools,CtnConsts,
  UMad, UMadlogin,
  uMadLoc, UMADExp;


procedure TExpertDeplacementLOC.FormCreate(Sender: TObject);
begin
  inherited;
  CreateQuery (self,BPAR,stAliasHector_Base,nil);
  BPAR.Unidirectional := false;
  BPAR.Transaction.Active;
  CreateQuery (self,BEXP,stAliasHector_Base,nil);
  BEXP.Unidirectional := false;
  BEXP.Transaction.Active;
end;


procedure TExpertDeplacementLOC.rgOptionsDeplacementClick(Sender: TObject);
begin
  inherited;
  if LOCLocal.CtnMasterSource.ClassName='TCtnHECBIB50' then
    case rgOptionsDeplacement.ItemIndex of
     0 : begin
      VisibleControls ([TSDeplacementInfoInter,TSDeplacementInfoIntra],false);
      VisibleControls ([TSChangeProprietaire],true);
      btn_Neste.Enabled:=true;
      btn_ok.Enabled:=false;
      ckMigreAussiInfos.Enabled:=false;
      btn_nesteClick(Sender);
     end;
     1 : begin
      VisibleControls ([TSDeplacementInfoInter,TSChangeProprietaire],false);
      VisibleControls ([TSDeplacementInfoIntra],true);
      btn_Neste.Enabled:=true;
      btn_ok.Enabled:=false;
      ckMigreAussiInfos.Enabled:=false;
      btn_nesteClick(Sender);
     end;
     2 : begin
      VisibleControls ([TSDeplacementInfoIntra,TSChangeProprietaire],false);
      VisibleControls ([TSDeplacementInfoInter],true);
      btn_Neste.Enabled:=true;
      ckMigreAussiInfos.Enabled:=true;
      btn_ok.Enabled:=false;
      btn_nesteClick(Sender);
     end;
    end
    else
     begin
       ShowMessage('Le deplacement des informations ne peut se faire que depuis la base ESSAI :'+#13+'Créer un essai temporaire s''il le faut!');
			 pc.ActivePage:=TSParametres;
     end;
end;


procedure TExpertDeplacementLOC.btn_nesteClick(Sender: TObject);
var
s : AnsiString;
ExpSource : AnsiString;
begin
  inherited;
  btn_forrige.Enabled:=(pc.ActivePage<>TSParametres);
  btn_Neste.Enabled:=False;
   case rgOptionsDeplacement.ItemIndex of
     0: begin
          tmploc.IdentObj := loclocal.IdentObj;
          tmploc.IdInformation := loclocal.IdInformation;
          tmploc.IdObjLoc := loclocal.IdObjLoc;
          tmploc.load;
          pc.ActivePage:=TSChangeProprietaire;
        end;
     1: begin
          PAR.IdentObjEx := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx;
          PAR.IdentObjPar := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc;
          PAR.Load;
          ExpSource := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx;
          BPAR.SelectSQL.Text := 'select * from hecpar50 p where p.identobjex='''+ ExpSource+''' and p.identobjpar<> '''+PAR.IdentObjPar+'''';
          BPAR.Active := True;
          BPAR.First;
          while not BPAR.Eof do
           begin
             s:=BPAR.FieldByName('IdentobjPar').AsAnsiString;
             if s<>PAR.IdentObjPar then
               BoxParcelleTarget.Items.Add(s);
             BPAR.Next;
           end;
          BPAR.Active := False;
          pc.ActivePage:=TSDeplacementInfoIntra;
        end;
     2: begin
          if LocLocal.IdProprietaire=idPropEssai then
           begin
             showmessage('Il s''agit d''une information liés à l''essai!' +#13
               + 'Veuillez changer le propriétaire de l''information une première fois (par exemple à la parcelle), '
               + 'Transferer cette information à une autre exploitation '
               + 'puis depuis l''essai cible changer une deuxième fois le propriètaire de l''information');
           end;
          tmploc.IdentObj := loclocal.IdentObj;
          tmploc.IdInformation := loclocal.IdInformation;
          tmploc.IdObjLoc := loclocal.IdObjLoc;
          tmploc.load;
          TmpEXP.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx;
          TmpEXP.Load;
          pc.ActivePage:=TSDeplacementInfoInter;
        end;
   end;
  btn_ok.Enabled:=True;
end;


procedure TExpertDeplacementLOC.grInfoCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if AnsiCompareText (FieldName,'IdLocalisation') = 0 then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData(Sender);
     end
   else
  if AnsiCompareText (FieldName,'IdInformation') = 0 then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData(Sender);
     end
   else
  if (AnsiCompareText (FieldName,'IdProprietaire') = 0) then
     begin
       if Sender is TDBDicComboBox then
           TDBDicComboBox(Sender).UpdateData(Sender);
       SetIdentObj;
     end;
    btn_ok.Enabled:=true;
end;


procedure TExpertDeplacementLOC.SetIdentObj(aLOC:TCustCtnHECLOC50=nil);
var
 idInfo:integer;

begin
  aloc := tmploc;
  //1er CAS=>INFOS ESSAIS
  if (LOCLocal.CtnMasterSource is TCustCtnHECBIB50) then
   begin
     if aloc.IdInformation= IDInfoIndemnites then
       aLOC.IdProprietaire := IdPropEssai;
     if aLOC.IdProprietaire = 0 then
      begin
        if (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc <> '') and
          (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc<> TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj) then
          aLOC.IdProprietaire := IdPropParcelle
        else
          aLOC.IdProprietaire := IdPropEssai;
      end;
     if (aLOC.IdProprietaire = idPropParcelle) then
      begin
        if (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx = '') or
          (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc = '') then
         begin
           aLOC.IdProprietaire := IdPropEssai;
           aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj;
         end
         else
          begin
            aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc;
            aLOC.Proprietaire:= TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).Parcelle;
          end;
         end
         else
           if aLOC.IdProprietaire = idPropExploitation then
            begin
              if TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx = '' then
                aLOC.IdProprietaire := IdPropEssai
            else
             begin
               aLOC.IdentObj := TCustCtnHECBIB50(LOCLocal.CtnMasterSource).IdentObjEx;
               aLOC.IDProprietaire := IdPropExploitation;
               aLOC.proprietaire :='Exploitation '+aLOC.Identobj;
               aLOC.Idlocalisation := IdExploitation ;
               Label2.Caption := aLOC.proprietaire;
             end;
            end
            else
             begin
               aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj;
               aLOC.Proprietaire:='Essai '+Copy(aLOC.IdentObj,3,5);
             end;
            end
           else
  //2e cas=>INFOS PARCELLES
             if (LOCLocal.CtnMasterSource is TCustCtnHECPAR50) then
              begin
                aLOC.IdentObj := TCustCtnHECPAR50(LOCLocal.CtnMasterSource).IdentObjPar;
                aLOC.IDProprietaire := IdPropParcelle;
                aLOC.proprietaire :=(LOCLocal.CtnMasterSource as TCustCtnHECPAR50).nom;
              end
              else
  //3e cas=>INFOS EXPLOITATION
              if (LOCLocal.CtnMasterSource is TCustCtnHECEXP50) then
               begin
                 aLOC.IdentObj := TCustCtnHECEXP50(LOCLocal.CtnMasterSource).IdentObj;
                 aLOC.IDProprietaire := IdPropExploitation;
                 aLOC.proprietaire :='Exploitation '+(LOCLocal.CtnMasterSource AS TCustCtnHECEXP50).Experimentateur;
                 aLOC.Idlocalisation:=IdExploitation ;
                 Label2.Caption := aLOC.proprietaire;
               end;
              end;


procedure TExpertDeplacementLOC.BoxParcelleTargetChange(Sender: TObject);
var
 aExp,aPar : AnsiString;

begin
  inherited;
   aExp := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx;
   aPar := BoxParcelleTarget.Text;
   BPAR.SelectSQL.Text := 'select * from hecpar50 p where p.identobjex='''+ AExp +''' and p.identobjpar='''+ Apar + '''';
   BPAR.Active := True;
   EdtParcelleName.Text := BPAR.FieldByName('Nom').AsAnsiString;
   BPAR.Active := False;
end;


procedure TExpertDeplacementLOC.BoxParcelleTarget2Change(Sender: TObject);
var
 aExp,aPar : AnsiString;

begin
  inherited;
   aExp := grEXP.DataSource.DataSet.FieldByName('Identobj').AsString;
   aPar := BoxParcelleTarget2.Text;
   BPAR.SelectSQL.Text := 'select * from hecpar50 p where p.identobjex='''+ AExp +''' and p.identobjpar='''+ Apar + '''';
   BPAR.Active := True;
   EdtParcelleName2.Text := BPAR.FieldByName('Nom').AsAnsiString;
   BPAR.Active := False;
end;


procedure TExpertDeplacementLOC.btn_forrigeClick(Sender: TObject);
begin
  inherited;
  PC.ActivePage:= TSParametres;
end;


procedure TExpertDeplacementLOC.btn_okClick(Sender: TObject);
var
  aLoc : TCustCtnHecloc50;

begin
  inherited;
  case rgOptionsDeplacement.ItemIndex of
    //changer uniquement type de propriétaire d'une information
    0: begin
    ChangeTypeProprietaire(loclocal,tmploc.IdentObj);
    end;
    //changer le propriétaire d'une infos parcelle ds la même exploitation
    //passe d'une parcelle à l'autre sur même exploitation
    1: begin
       if LOCLocal.IdProprietaire=idPropParcelle Then
        begin
          grInfoCloseUp(Sender,'IdProprietaire');
          tmploc.Proprietaire := EdtParcelleName.Text;
          ChangeTypeProprietaire(loclocal,BoxParcelleTarget.Text);
        end
        else
          begin
            ShowMessage('Vous ne pouvez pas faire cette action! Il faut une information parcellaire!');
            pc.ActivePage:=TSParametres;
          end;
    end;
    //changer le propriétaire d'une infos parcelle ds une autre exploitation
    2: begin
      if LOCLocal.IdProprietaire=idPropParcelle Then
        begin
          grInfoCloseUp(Sender,'IdProprietaire');
          tmploc.Proprietaire := EdtParcelleName2.Text;
          ChangeTypeProprietaire(loclocal,BoxParcelleTarget2.Text);
        end;
      if LocLocal.IdProprietaire=idPropExploitation then
        begin
          grInfoCloseUp(Sender,'IdProprietaire');
          tmpLoc.proprietaire :='Exploitation '+ grEXP.DataSource.DataSet.FieldByName('identobj').AsString;
          ChangeTypeProprietaire(loclocal,grEXP.DataSource.DataSet.FieldByName('identobj').AsString);
        end;
      if LocLocal.IdProprietaire=idPropEssai then Exit;
    end;
  end;
end;


procedure TExpertDeplacementLOC.EdtChercheExpKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if Key = Chr(13) then
     begin
       EdtChercheExp.DoChange(sender);
       key := Chr(0);
       Cherche(EdtChercheExp.Text);
       exit;
     end;
end;


procedure TExpertDeplacementLOC.Cherche (str: string);
var
  SaveCursor: TCursor;

begin
   str:=trim(str);
   if ((fStrChercheExploitation = str) and (str<>''))   then exit;

     bexp.Active := false; //<------------------------- déclenche les évènements de store et load

     if (trim(str)='') then  //rech vide en fait.
     bExp.selectsql.text := 'select * from hecexp50 order by experimentateur'
   else
    begin
      bExp.selectsql.text :=
        'WITH CTEA AS ('+
        'SELECT e.* '+
        'FROM TS$Select_and(''HECEXP50'', '''+str+''', 0) ts1 '+
        'JOIN hecexp50 e on e.fts_id=ts1.obj_id '+
        'UNION all '+
        'SELECT e.* '+
        'FROM TS$Select_and(''HECADR50'', '''+str+''', 0) ts2 '+
        'LEFT JOIN hecadr50 adr on adr.fts_id=ts2.obj_id '+
        'JOIN hecexp50 e on e.idadresse=adr.idadresse'+
        ') '+
        'SELECT DISTINCT * FROM CTEA ORDER BY UPPER(CTEA.Experimentateur)'
    end;

  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crSQLWait;
    bexp.Active := true;
  finally
    Screen.Cursor := SaveCursor;
  end;
  fStrChercheExploitation := str;
end;


procedure TExpertDeplacementLOC.grEXPMouseUp(Sender: TObject;
	Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
 ExpSource,s : String;
begin
  inherited;
  BoxParcelleTarget2.Clear;
  ExpSource := grEXP.DataSource.DataSet.FieldByName('identobj').AsString;
  BPAR.SelectSQL.Text := 'select * from hecpar50 p where p.identobjex='''+ ExpSource+'''';
  BPAR.Active := True;
  BPAR.First;
  while not BPAR.Eof do
   begin
     s:=BPAR.FieldByName('IdentobjPar').AsAnsiString;
     if s<>PAR.IdentObjPar then
     BoxParcelleTarget2.Items.Add(s);
     BPAR.Next;
   end;
     BPAR.Active := False;
end;


function TExpertDeplacementLOC.ChangeTypeProprietaire(locsource : TCustCtnHecLoc50 ; clecible : ansistring): boolean;
var
aObjectInfo : TCustomCtnObject;
loctmp :TCustCtnHecloc50;

begin
    if (MessageDLg('Changer le type de propriètaire de la mesure ?',MtConfirmation,[Mbyes,MbNo],0)=mrYes) then
     Begin
          loctmp := TCtnHecloc50.createWithDataset(nil);
          try
            loctmp.IdentObj := locsource.IdentObj;
            loctmp.IdInformation := locsource.IdInformation;
            loctmp.IdObjLoc := locsource.IdObjLoc;
            loctmp.Load;
            locTmp.GetObjectInfo;
            loctmp.modified := true;
            loctmp.load;
            //showmessage (TCustCtnHECANA50(locTmp.GetObjectInfo).identobj);
            loctmp.SetAllFieldValue('identobj',clecible);
            loctmp.IdProprietaire:= tmpLOC.IdProprietaire;
            loctmp.Proprietaire := tmploc.Proprietaire;
            loctmp.store;
            loctmp.identobj := locsource.IdentObj;
            loctmp.load;
            loctmp.suppress;
          finally
            loctmp.free;
          end;
     end;

end;


end.
