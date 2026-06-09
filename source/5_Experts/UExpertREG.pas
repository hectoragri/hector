{ 23/02/2017 23:20:15 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.126)  }
{ 25/11/2015 23:16:57 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.63.82)  }
{ 14/04/2015 23:44:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 14/04/2015 20:38:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 18/01/2015 18:35:33 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.26)  }
{ 14/01/2015 23:52:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 14/03/2014 12:36:02 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 03/01/2008 17:45:44 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 19/11/2007 11:59:00 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 25/10/2006 15:31:17 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 14/11/2005 17:01:04 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2005 12:12:32 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 29/04/2005 18:09:26 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:41:19 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 27/10/2004 15:41:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 21/04/2004 14:52:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UExpertREG;

  // Expert prévu pour des regroupements MULTILOCAUX seulement

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, Db, CtnHecIde50Lib, HeCtn, CtnHecReg50Lib, CtnHecToc50Lib,
  ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, DBGrids, dbGridPlus, Grids,
  UMadTemp,dbgridsVert, dbGridVertPlus, StdCtrls, Mask, DBCtrls,
  DictiosCtrls,UMessagesDialogs,UMessages,
  JvDBControls,
  IniManager, JvExDBGrids, JvDBGrid;

type
  TExpertREG = class(TAexpert)
    TOCSource: TCtnHECTOC50;
    setTOC: TCtnDataSet;
    DTOC: TDataSource;
    SREG: TDataSource;
    SIDE: TDataSource;
    SetIDE: TCtnDataSet;
    SetREG: TCtnDataSet;
    TSProtocole: TTabSheet;
    TSDescription: TTabSheet;
    TSSelectionEssai: TTabSheet;
    TSChoixEssai: TTabSheet;
    ETAPE: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    DBLookupTOC: TDBLookupComboBox;
    Label3: TLabel;
    MaskEdit1: TMaskEdit;
    Label12: TLabel;
    Label1: TLabel;
    GrNouveauRegroupement: TDBControlGridVert;
    Label13: TLabel;
    Panel2: TPanel;
    Label11: TLabel;
    Gr: TDBControlGrid;
    btnEnvoi1Essai: TSpeedButton;
    btnRetire1Essai: TSpeedButton;
    btnEnvoiTousEssais: TSpeedButton;
    btnRetireTousEssais: TSpeedButton;
    Lst: TDBControlGrid;
    Label15: TLabel;
    CH: TLabel;
    Label14: TLabel;
    GrIDECalcul: TDBControlGrid;
    Label9: TLabel;
    Label16: TLabel;
    Label4: TLabel;
    DicAnnee: TDicComboBox;
    rbCreerNouveau: TRadioButton;
    rbCreerAPartir: TRadioButton;
    dbListReg: TDBLookupComboBox;
    dsRegLkp: TDataSource;
    LIDE: TCtnObjectList;
    REG: TCtnHECREG50;
    IDE: TCtnHECIDE50;
    STOCLkp: TDataSource;
    procedure btn_forrigeClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure btnEnvoi1EssaiClick(Sender: TObject);
    procedure btnRetire1EssaiClick(Sender: TObject);
    procedure btnEnvoiTousEssaisClick(Sender: TObject);
    procedure btnRetireTousEssaisClick(Sender: TObject);
    procedure DBLookupTOCCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DicAnneeCloseUp(Sender: TObject);
    procedure rbCreerAPartirClick(Sender: TObject);
    procedure rbCreerNouveauClick(Sender: TObject);
    procedure dbListRegCloseUp(Sender: TObject);
  private
    { Déclarations privées}
    FFirstPage:integer;
    MADTemp : TMADTemp;
    CanFollow : BOOLEAN;
    FCreateNew:Boolean;
    procedure Btns;
    Procedure RemplitIDE;
    procedure AjouteEssaiRegroupement;
  Private
    Procedure SetCreateNewREG (Value:boolean);
  protected

  public
    { Déclarations publiques}
    AjouteEssaiNouveauProtocole : boolean;
    Property CreateNewReg:Boolean Read FCreateNew Write SetCreateNewREG;
  end;


implementation

{$R *.DFM}

uses
  CtnHecBib50Lib,Constantes, UMADREG, controlTools,UMADLookup,UMadLogin;


Procedure TExpertREG.Btns;
BEGIN
  inherited;
END;

procedure TExpertREG.btn_okClick(Sender: TObject);
begin
  REG.CleAnnee:= - StrToInt(reg.Annee);
  if rbCreerAPartir.checked  then
     begin
       if AjouteEssaiNouveauProtocole then
          begin
            AjouteEssaiRegroupement;
          end
        else
          begin
            REG.Modified := true;
            Reg.Load; // charge le modéle
            DBLookupTOCCloseUp(Sender);  //Créé les clés du nouveau regroupement
            Reg.ResetIdentObj; // change les clés de tous les objets du regroupement source
            REG.IdAuteur := MadLogin.Param.IdUtilisateur;
            Reg.IdTypeAcces := idTypeAccesGroupe;
            reg.IdTypeAnalyse := idAnalyseAvecAjustement;
            Reg.IdTypeEdition := idTypeAccesGroupe;
          end;
     end;

  If CreateNewReg THEN
      begin
        REG.Modified := true;
        REG.IdAuteur := MadLogin.Param.IdUtilisateur;
        REG.STORE;
        MADREG.BREG.Transaction.Active;
        MADREG.BREG.Insert;
        REG.TransferToDataset (MADREG.BREG);
        Inherited;
        MADREG.REG.IdentObj := REG.IdentObj;
        MADREG.REG.Load;
      end
    else
      REG.STORE;
  Inherited;
  MadReg.Reg.modified := true;
  Madreg.REG.load;
end;

(*
PROCEDURE TExpertREG.PoolDeChoix;
VAR
  i:integer; {Filtre les PROTOCOLES disponibles les années choisies}

BEGIN
  MadTEmp.BToc2.Open;
  MADTemp.FiltreAnnee:=':';
  MADTemp.FiltreAnneeProtocole:=':';
  FOR i:=0 TO ListBox1.Items.count-1 DO
  BEGIN
    MADTemp.FiltreAnnee:=MADTemp.FiltreAnnee+ListBox1.Items[i]+';';
  END;
  with MADTemp do
  begin
    BTOC2.DisableControls;
    BTOC2.filtered:=TRUE;
    BTOC2.refresh;
    BTOC2.enableControls;
  end;
END;

*)

procedure TExpertREG.btn_nesteClick(Sender: TObject);
begin
  Inherited;
  case PC.activePage.pageIndex of
   1:begin
       REG.CleAnnee:=-StrToInt(reg.Annee);
       Btn_neste.enabled := False;

     end;
   3:Btn_Neste.enabled:=False;
   4:begin
       if not CreateNewReg then
          GrIDECalcul.DataSource.DataSet.Refresh;

       Btn_OK.Enabled := true;
     ENd;
  END;
end;

procedure TExpertREG.btn_forrigeClick(Sender: TObject);
begin
  MADTemp.BIBREG.Filtered := false;
  Inherited;
  Btn_Forrige.enabled := not (PC.activePage.pageIndex=FfirstPage);
  Btn_OK.enabled := false;
End;

procedure TExpertREG.DBLookupTOCCloseUp(Sender: TObject);
var
  a,b:char;
  st,aux:string;

  procedure DonneCode;
  var
    st : string;
    CodeOk : boolean;

  begin
    CodeOk := false;
    repeat
      St := Copy (formatDateTime('yyyy',Now),3,2);
      St := Copy (Reg.Annee,3,2);
     if not rbCreerAPartir.checked then
        St := st + STOCLkp.dataset.fieldbyname('codeprotocole').Asstring + A + B+'@'
//        st := DBlookupTOC.Text
      else
        st := st+copy(Reg.IdentObj,3,3)+A+B+'@';

      MadTemp.RegExist.Close;
{$ifdef UseFIBFibPlus}
      MadTemp.RegExist.Params.ByName ['IdentObj'].AsString := St;
{$endif}
      MadTemp.RegExist.Open;
      if MadTemp.RegExist.RecordCount <> 0 then
         begin
           A := st [6];
           B := st [7];
           if A = 'Z' then
              A := 'a';
           if ord(A) <122 then
              A := Chr (Ord (A)+1)
            else
              begin
                B := Chr (Ord (B)+1);
                A := 'A';
              end;
         end
       else
         begin
           Maskedit1.Text := A+B;
           CodeOk := true;
         end;
    until CodeOk;
  end;

begin
  A := 'A';
  B := MadLogin.Param.CodeRegion[1];
  if (CreateNewReg) or (AjouteEssaiNouveauProtocole) then
       if not rbCreerAPartir.checked then
        with MADTemp do
        begin
          BIBReg.Close;
{$ifdef UseFIBFibPlus}
          BIBReg.Params.ByName ['identobjtoc'].AsString := STOCLkp.dataset.fieldbyname('identobj').Asstring;
{$endif}
          bibreg.Open;
        end;

  if (MADTemp.BIBREG.RecordCount = 0) and (not rbCreerAPartir.checked) then
     begin
       Btn_Neste.enabled := false;
       St := Format(Spasdessai,[DBlookupTOC.text,REG.Annee]);
       ShowMessage(st);
     end
   else
     begin
       if CreateNewReg then
          DonneCode;

       with REG,MadTemp do
       begin
         if rbCreerAPartir.checked then
            TOCSource.Identobj := REG.Identobjtoc
          else
            TOCSource.Identobj := STOCLkp.Dataset.FieldByName ('identobj').AsString;

         TOCSource.Load;
         if CreateNewReg then
            begin
              IdentObj := Copy(annee,3,2) + TOCSource.CodeProtocole+A+B+'@';
              TypeRegroup := TOCSource.TypeExperimentation+' - '+ TOCSource.TypeEssai;
              VerifieDonnee := true;
              VerifieNiveau := true;
              UtiliseCodeNiveau := true;
//              IdProtocole := TOC.IdRecord;
              Identobjtoc := TOCSource.Identobj;
              DateRealisation := now;
            end;
       end;
       GrNouveauRegroupement.refresh;
       Btn_Neste.enabled := True;
     end;
end;

procedure TExpertREG.FormCreate(Sender: TObject);
begin
  Inherited;
  Application.CreateForm (TMADTemp,MADTemp);
  STOCLkp.DataSet.Active := true;
  PC.ActivePage := PC.Pages[0];
end;

procedure TExpertREG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  MADTemp.free;
  MadLookup.REGLkp.Active := false;
  MadLookup.TOCLkpRegroupement.Active := false;
  Inherited;
end;

procedure TExpertReg.RemplitIDE;
var
  Obj : TCustctnHecIDE50;
  o : TCustCtnHecBib50;
  st : string;
  i : integer;

begin
  st := Gr.DataSource.DataSet.fieldByName('IdentObj').AsString;
  if Reg.countElement > 0 then
     begin
       for i := 0 to Reg.CountElement-1 do //vérifie s'il n'y est pas déjà
        if (Reg.ObjectItems[i] as TCUSTctnHecIDE50).idObjessai = St then
           exit;
     end;

  Obj := Reg.LCreateAndAddCtnObject as TCustctnHECIDE50;
  Obj.CreateCtnLink := true;
  Obj.IdentObj := REG.IdentObj;
  obj.idObj := Reg.CtnDetail.GetNewId;
  obj.idRecord := obj.IdObj;
  Obj.IdObjEssai := st;
  o := Obj.Implantation;
  o.Identobj := ST;
  o.Load;
  Obj.Annee := reg.Annee;
  Obj.Modified := true;
end;

procedure TExpertREG.AjouteEssaiRegroupement;
begin

end;

procedure TExpertREG.btnEnvoi1EssaiClick(Sender: TObject);
var
 i:Integer;

begin
  if GR.selectedRows.Count = 0 then
     begin
       RemplitIDE;
     end
   else
     begin
       for i := 0 to Gr.selectedRows.count-1 do
       begin
         Gr.DataSource.DataSet.bookMark := Gr.SelectedRows.Items[i];
         RemplitIDE;
       end;
     end;
   Btn_Neste.Enabled:=((Reg.CountElement<>0)=TRUE);
end;

procedure TExpertREG.btnEnvoiTousEssaisClick(Sender: TObject);
var
 i:Integer;

begin
  {Toute la liste}
  MadTEmp.BibREG.First;
  while not MadTEMP.BIBREG.EOF do
  begin
    RemplitIDE;
    MadTemp.BibReg.Next;
  end;
  Btn_Neste.Enabled:=((Reg.CountElement<>0)=TRUE);
end;


procedure TExpertREG.btnRetire1EssaiClick(Sender: TObject);
begin
  Lst.SelectedRows.delete;
  Btn_Neste.Enabled:=((Reg.CountElement<>0)=TRUE);
end;

procedure TExpertREG.btnRetireTousEssaisClick(Sender: TObject);
var
  i:Integer;

begin
  i := Reg.CountElement;
  if i=0 then exit;
  Lst.SelectedRows.Clear;
  repeat
    Dec(i);
    REG.Suppress(REG.ObjectItems[i]);
  until i<=0;
  Btn_Neste.enabled := false;
end;

procedure TExpertREG.SetCreateNewREG (Value: boolean);
var
 i : Integer;
 p,d,st : string;
 Protocole : string;

begin
  FCreateNew:=Value;
  if value  then //Cas d'une création de regroupement
     begin
(*
       REGtemp := TCtnHecREG50.CreateWithDataSet(self);
       RegTemp.CreateCtnLink := true;
       REGTemp.ClearAllContent;
*)
       PC.ActivePage := TSParametres;//Page Accueil
(*
       SetREG.CtnObject := REGTEMP;
       SetIDE.CtnObject := RegTemp.CtnList.CtnDetail;
*)
       SetReg.Active := true;
       SetIde.Active := true;
       REG.IdAuteur := MadLogin.Param.IdUtilisateur;
       Reg.IdTypeAcces := idTypeAccesGroupe;
       reg.IdTypeAnalyse := idAnalyseAvecAjustement;
     end
   else //Cas où on veut modifier un REG Existant
     begin
       PC.ActivePage := TSSelectionEssai;
       if AjouteEssaiNouveauProtocole then
          begin
            PC.ActivePage:=TSProtocole;
            PC.ActivePage := TSParametres;//Page Accueil
          end;

(*
       SREG.dataSet := MadREG.SetREG;
       SIDE.DataSet := MADREG.SetIDE;
*)

(*
       SetREG.CtnObject := REGTEMP;
       SetIDE.CtnObject := RegTemp.CtnList.CtnDetail;
       SetReg.Active := true;
       SetIde.Active := true;
       MadReg.ConnecteRegroupement;
*)

       REG.Identobj := MadReg.Reg.IdentObj;
       REG.Load;
       Protocole := REG.IdentObjtoc;

       TOCSource.Identobj := MadReg.Reg.IdentobjToc;
       TOCSource.Load;
       Protocole := TOCSource.identobj;
       with MADTemp.BIBReg do
       begin
         Close;
{$ifdef UseFIBFibPlus}
         Params.ByName ['identobjtoc'].AsString := Protocole;
{$endif}
         Open;
       end;

       St:=Format(Spasdessai,[Protocole,REG.Annee]);

       if MADTemp.BIBREG.RecordCount = 0 then
          begin
            Btn_Neste.enabled:=false;
            ShowMessage(st);
          end
        else
          begin
            GrNouveauRegroupement.refresh;
            Btn_Neste.enabled:=True;
          end;
     end;
   FFirstPage := PC.ActivePage.pageindex;
   //Partie identique quel que soit le cas

  ConfirmCancel := false;
  CanFollow := true;
  TOCSource.ClearContent;
  if Reg.Annee = '' then
     Reg.Annee := FormatDateTime('yyyy',Now);
  DicAnnee.text := reg.Annee;
  DicAnneeCloseUp(Self);
end;

procedure TExpertREG.DicAnneeCloseUp(Sender: TObject);
begin
  inherited;
// Prépare la requete des protocoles
  Reg.annee := DicAnnee.text;
  with MADLookup.TOCLkpRegroupement do
  begin
    Close;
    Params.ByName['annee'].AsString := dicAnnee.Text;
    Open;
  end;
  btn_Neste.enabled:=(dicAnnee.text<>'');
end;

procedure TExpertREG.rbCreerAPartirClick(Sender: TObject);
begin
  inherited;
  if rbCreerAPartir.Checked then
     begin
       EnableControls([dbListReg], true);
       EnableControls([DicAnnee], false);
       MadLookup.REGLkp.Active := false;
       MadLookup.REGLkp.SelectSQL.text := Madreg.BREG.selectsql.text;
       MadLookup.REGLkp.Active := true;
       dbListReg.Datafield := 'identobj';
     end;
end;

procedure TExpertREG.rbCreerNouveauClick(Sender: TObject);
begin
  inherited;
  if rbCreerNouveau.Checked then
     begin
       EnableControls([dbListReg], false);
       EnableControls([DicAnnee], true);
     end;

end;

procedure TExpertREG.dbListRegCloseUp(Sender: TObject);
begin
  inherited;
//
  Btn_Neste.enabled := false;
  Btn_OK.enabled := true;
end;

end.
