 unit UExpertBIB_2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db,
  CtnHecPar50lib, CtnHecAdr50Lib, CtnHecExp50Lib, CtnHecBib50Lib,
  CtnHecCar50Lib, CtnHecIpr50Lib, HeCtn, CtnHecToc50Lib, StdCtrls, DBCtrls,
  Mask, DictiosCtrls, Grids, dbgridsVert, dbGridVertPlus,
  ObjetsBlocDefEssai,UMessages, DBTables,UMessagesDialogs, CtnHecIar50Lib;

type
  TExpertBIB_2 = class(TAexpert)
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    Entree: TRadioGroup;
    TOC: TCtnHECTOC50;
    setTOC: TCtnDataSet;
    STOC: TDataSource;
    Lipr: TCtnObjectList;
    ipr: TCtnHECIPR50;
    setipr: TCtnDataSet;
    sipr: TDataSource;
    AuxCAR: TCtnHECCAR50;
    Setcar: TCtnDataSet;
    Scar: TDataSource;
    BIB: TCtnHECBIB50;
    SetBIB: TCtnDataSet;
    SBIB: TDataSource;
    CtnObjectList1: TCtnObjectList;
    EXP: TCtnHECEXP50;
    SetEXP: TCtnDataSet;
    ADR: TCtnHECADR50;
    PAR: TCtnHECPAR50;
    SetPAR: TCtnDataSet;
    Grid1: TDBControlGridVert;
    Panel2: TPanel;
    RealiserPermutation: TCheckBox;
    CreerDapresProtocole: TCheckBox;
    PermutationNonSouhaitee: TDBCheckBox;
    Panel4: TPanel;
    Grid2: TDBControlGridVert;
    Panel5: TPanel;
    Label1: TLabel;
    Panel6: TPanel;
    Label5: TLabel;
    Panel7: TPanel;
    Label6: TLabel;
    BoxCopyEss: TDBLookupComboBox;
    Permute: TCheckBox;
    GrCAR: TDBControlGridVert;
    Label4: TLabel;
    Label3: TLabel;
    AnneeBox: TDicComboBox;
    Label2: TLabel;
    MaskEdit1: TMaskEdit;
    GrillecreationManuelle: TDBControlGridVert;
    IAR: TCtnHECIAR50;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure AnneeBoxChange(Sender: TObject);
    procedure Grid1CloseUp(Sender: TObject; FieldName: String);
    procedure MaskEdit1Change(Sender: TObject);
    procedure GrillecreationManuelleCloseUp(Sender: TObject;
      FieldName: String);
    procedure RealiserPermutationClick(Sender: TObject);
    procedure Grid2CloseUp(Sender: TObject; FieldName: String);
    procedure BoxCopyEssCloseUp(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure AnneeBoxKeyPress(Sender: TObject; var Key: Char);
    procedure MaskEdit1KeyPress(Sender: TObject; var Key: Char);

  private
    { Déclarations privées}
    CopieCodeToc,CopieCodeIpr,CopieCodeBIB,CodeDispACopier:String;
    Function ChargeFiche(CodEssai:string):Boolean;
    Procedure VideFiche;//met les params à zéro
    Function VerifieOK:BOOLEAN;
    Function DispositifExisteDeja(Codessai:string):BOOLEAN;
    Procedure EnleveDispositifExistant;
  public
    { Déclarations publiques}
  end;

  
implementation

{$R *.DFM}
uses umad,UMADTemp;

procedure TExpertBIB_2.FormCreate(Sender: TObject);
begin
  inherited;
  MADTemp := TMADTemp.Create(self);
  MADTemp.BBIB.Active:=TRUE;
  BoxCopyEss.ListSource := MADTemp.SBBIB;
end;

procedure TExpertBIB_2.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  MADTemp.BBIB.active:=false;
end;


procedure TExpertBIB_2.FormShow(Sender: TObject);
begin
  inherited;
  AnneeBox.text:=FormatDateTime('yyyy',Now);
  VideFiche;
end;

procedure TExpertBIB_2.btn_nesteClick(Sender: TObject);
begin
  Btn_Forrige.Enabled:=True;

  CASE PC.ActivePage.PageIndex OF
  0:BEGIN
       CASE Entree.ItemIndex OF
        0:Begin
            Panel7.visible:=False;
            Label5.Caption:=LoadResString(@SCreeDisManu);
            GrCar.readonly:=False;
            grCar.Color:=ClWhite;
            GrCar.cursor:=Crdefault;
            PC.ActivePage:=TabSheet3;
            Btn_Neste.Enabled:=False;
           
          end;
        1:Begin
             inherited; //va sur pg suivante
             Btn_neste.Enabled:=FALSE;

          end;
        2:Begin
              PC.ActivePage:=TabSheet3;
              Btn_Neste.enabled:=False;
              Label5.caption:=LoadResString(@SCreeDisDepuisAutreEssai);
              Panel7.visible:=True;
              GrCAR.ReadOnly:=True;
              GrCar.Color:=ClSilver;
              GrCar.Cursor:=CrNO;

          end;
        End;//SSCSEOF
     END;
  1:BEGIN
       Inherited;
       AnneeBox.Text:=BIB.Annee;
       MaskEdit1.text:=BIB.codeProtocole+BIB.CodeImplantation+BIB.CodeRegion;
       IF BIB.CodeImplantation<>'' then
       btn_Neste.enabled:=True else Btn_Neste.Enabled:=FALSE;
    END;
  2:BEGIN
       IF BIB.IdentObj<>'' then
       begin
         IF entree.ItemIndex=1 Then
         begin


         End;
          //

          IF DispositifExisteDeja(BIB.IdentObj)=TRUE THEN
          IF (MessageDLG(Format(LoadResString(@SFicheExisteDeja),[Bib.IdentObj]),
          MtConfirmation,[MbYes,MbNo],0)=MrNo) then
          Begin
              EXIT;
          end else
          begin  //Cas où on est d'accord pour remplacer le dispositif...
             ChargeFiche(Bib.IdentObj); //autres params
          end;
        end;
       inherited;
       IF Entree.ItemIndex=1 Then
       Begin
          Btn_Neste.Enabled:=False;
          Btn_OK.enabled:=TRUE;
       end;
    End;
  3:BEGIN
       Inherited;
       Btn_Ok.enabled:=True;
       BoxCopyess.listSource := MADTemp.SBBIB;
       Btn_Neste.enabled:=false;
     END;
  END;//Gros Case OF
end;


procedure TExpertBIB_2.btn_forrigeClick(Sender: TObject);
begin
   Btn_OK.enabled:=false;
   CASE PC.ActivePage.PageIndex OF
   1:BEGIN
       VideFiche;
       AnneeBox.text:=FormatDateTime('yyyy',now);
       MaskEdit1.text:='';
       Pc.activepage:=TabSheet1;
       Btn_Neste.Enabled:=TRUE;
       Btn_Forrige.Enabled:=False;
       Btn_OK.enabled:=False;
    END;
  2:BEGIN
       IF Entree.ItemIndex=1 THEN
       begin
          videfiche;
          AnneeBox.text:=FormatDateTime('yyyy',now);
          MaskEdit1.text:='';
          Inherited;
          Btn_Neste.Enabled:=False;
          Btn_OK.Enabled:=false;
       end else
       begin
           videfiche;
           AnneeBox.text:=FormatDateTime('yyyy',now);
           MaskEdit1.text:='';
           PC.ActivePage:=TabSheet1;
           Btn_Forrige.enabled:=false;
           Btn_Neste.enabled:=TRUE;
           btn_OK.enabled:=False;
       End;
    End;
  3:BEGIN
     Inherited;

      BIB.IdentObjEx:='';
      Bib.identobjParc:='';
      BIB.lieuEssai:='';
      BIB.Parcelle:='';

      IF entree.ItemIndex=1 THEN //creat.TOC
      Begin
        Btn_Neste.enabled:=VerifieOK;
        Btn_OK.Enabled:=VerifieOK;
      end else
      Begin
        Btn_Neste.enabled:=False;
        Btn_OK.Enabled:=false;
        VideFiche;
        AnneeBox.text:=FormatDateTime('yyyy',now);
        MaskEdit1.text:='';
      end;
    END;
  4:BEGIN
       Inherited;
       Btn_Neste.enabled:=TRUE;
       Mad.ess.identobj:=bib.identobj;
       Mad.ess.LoadAll; //Nouvel essai
       AuxCar.CopyContentFrom(Mad.ess.description);
       MADTemp.BBIB.active:=false;
    END;
  END;//Gros Case OF
end;

//Cas où l'essai existe déjà
Function TExpertBIB_2.ChargeFiche(CodEssai: string):BOOLEAN;
begin
   result:=False;
   IF Length(CodeSsai)<>8 THEN Exit;
  (* VideFiche;*)
   BIB.IdentObj:=CodEssai;
   BIB.LOAD;
   Result:=BIB.LoadResult;
   IF result=False then Exit;
   EXP.IdentObj:=BIB.IdentObjEx;
   Exp.Load;
   ADR.idAdresse:=Exp.IdAdresse;
   ADR.LOAD;
end;

procedure TExpertBIB_2.VideFiche;
Var
  DateDepart:string;
  dt:TDate;
begin
  BIB.ClearContent;
  TOC.ClearContentAll;
  AuxCAR.clearContent;
  Exp.ClearContentAll;
  Adr.ClearContent;
  BIB.Annee:=FormatDateTime('yyyy',NOW);
  BIB.CleAnnee:=-StrToInt(biB.Annee);
   //met le calendrier au 1er janvier de l'année en cours
  DateDepart:='01/01/'+Copy(BIB.Annee,3,2);
  Dt:=StrToDate(datedepart);
  BIB.DateImplantation:=dt;
  BIB.DateSemis:=dt;
  BIB.DateRecolte:=dt;
  BIB.dateCloture:=dt;
  BIB.valide:=false;
  BIB.Cloture:=False;
end;


procedure TExpertBIB_2.AnneeBoxChange(Sender: TObject);
begin
  If length(anneeBox.text)<>4 then
  BEGIN
    Bib.annee:='';
    btn_neste.enabled:=VerifieOK;
    Btn_Ok.enabled:=false; //y
    exit;
  END;
  BIB.Annee:=AnneeBox.text;
  BIB.CleAnnee:=-1*StrToInt(AnneeBox.text);
  IF Trim(BIB.IdentObj)<>'' Then
  Bib.IdentObj:=copy(Bib.identObj,3,6);
  btn_neste.enabled:=verifieOk;
  Btn_Ok.enabled:=False;
end;



procedure TExpertBIB_2.Grid1CloseUp(Sender: TObject; FieldName: String);
Var
  st:string;
  Rec:Longint;
  IPRtemp:TCustCtnHecIPR50;

begin
  inherited;
  IF FieldName='Annee' Then
  begin
     ipr.refresh;
  end;

  IF sender is TDblookUpComboBoxProtocole Then
     Begin
       IF BIB.IdProtocole<>0 THEN
          Begin
            BIB.CodeImplantation:='';
            Bib.CodeRegion:='';
            Toc.idRecord:=BIB.IdProtocole; 
            TOC.LOAD;
            CopieCodeTOC:=Toc.IdentObj;
            IF TOC.LoadResult=true then
               begin
                 AuxCAR.IdentObj := CopieCodeTOC;
                 AuxCar.Load;
                 IF not AuxCAR.LoadResult then
                    begin
                      ShowMessage(Format(LoadResString(@SProtocoleSansCAR),[CopieCodeTOC]));
                      AuxCAR.ClearContent;
                    end;

                 BIB.CodeProtocole:=TOC.CodeProtocole;
                 BIB.Rubrique:=TOC.rubrique;
                 Bib.TypeExperimentation:=Toc.TypeExperimentation;
                 Bib.typeEssai:=TOC.typeEssai;
                 RealiserPermutation.Checked:= not TOC.permutation;
               end;
          end;
     end
   else
     If Sender is TdbCtnLookUpImplantation then
        With sender As TDBctnLookupImplantation do  //Implantation essai
        Begin
          IF BIB.IdProtocole=0 Then EXIT;
          rec:=ListSource.dataSet.RecNo-1;
          if rec<0 then rec:=0;
          IPRtemp:=NIL;
          IprTemp:=TOC.CtnList.ObjectItems[Rec] AS TCustCtnHecIPR50;
          If IPRTemp<>NIL then
             IF Length(IprTemp.identObj)=8 Then
                BEGIN
                  CopieCodeIpr:=IprTemp.IdentObj; //FAIT
                  IF Trim(BIB.annee)='' then
                  BIB.annee:=FormatDateTime('yyyy',Now);
                  Bib.cleAnnee:=-StrToInt(Bib.annee);
                  BIB.IdentObj:=copy(BIB.annee,3,2)+Copy(IprTemp.identObj,3,5)+'#';
                  BIB.CodeRegion:=IprTemp.codeRegion;
                  BIB.valide:=FAlse;
                End;
        end;
   //Partie finale : voit si on peut chercher à valider
  // IF (Trim(BIB.IdentObj)<>'')
   IF (Trim(bib.Annee)<>'')
  // and (trim(Bib.codeImplantation)<>'')
      And (trim(Bib.rubrique)<>'') then
      Begin
        Btn_Neste.enabled:=TRUE;
        IF Bib.IdentObj<>'' then begin end
          // Btn_OK.enabled:=True
         else
           Btn_OK.Enabled:=false;
      end
    else
      begin
        Btn_Neste.enabled:=True;
        Btn_Ok.enabled:=false;
      end;
end;

procedure TExpertBIB_2.MaskEdit1Change(Sender: TObject);
Var
  St:string;
  AuxStr:string;
begin
  inherited;
  IF ((Entree.ItemIndex<>1) AND (LENGTH(Maskedit1.Text)=3)) then
     Begin  //BTOC n'est pas affichable
       With MADTemp.BTOC DO //TempoDon=DataModule temporaire
       Begin
         Open; //On voit si ceci corresp. à un Proto existant
         IF (locate('CodeProtocole',MaskEdit1.text,[])=TRUE) Then
         //Oui, le code est celui d'un protocole
            Begin
              st:=FieldByname('Annee').AsString;        //Codage à la ligne \F?
              If Confirme(LoadresString(@SMustUseProtocole)+MaskEdit1.Text +' '+st+LoadresString(@SFollowAction))=TRUE Then
                 Begin
                   TOC.IdRecord:=FieldByname('IdRecord').AsInteger;
                   TOC.LOAD;
                   BIB.CodeProtocole:=TOC.CodeProtocole;  //Alligne sur le protocole
                   CopieCodeTOC:=TOC.IdentObj;
                   BIB.Rubrique:=TOC.Rubrique;
                   Bib.TypeExperimentation:=Toc.TypeExperimentation;
                   Bib.typeEssai:=TOC.TypeEssai;
                   Bib.Modified := true;
                   setBIB.Refresh;
                   RealiserPermutation.Checked:= TOC.permutation;
                   Entree.itemIndex:=1;  //Redirige sur la création depuis un protocole
                 end
               ELSE
                 Begin //On ne veut pas passer à une création par protocole
                   Maskedit1.text:='';
                   BIB.IdentOBj:='';
                   Btn_OK.enabled:=False;
                   Btn_Neste.enabled:=False;
                 end;
            end;
        End;
    End;  //Fin du cas où entree.ItemIndex<>1 AND Length(maskedit1.text)=3
  IF length(MaskEdit1.text)<>5 then btn_Neste.Enabled:=False
  else //ICI:cas où on a 5 caracteres
  begin
      IF MAD.param.IsDelegation THEN
      Begin  //force la lettre
        auxStr:=TRim(Maskedit1.text);
        auxStr:=Copy(AuxStr,1,4)+TRIM(Mad.param.CodeRegion);
      End Else AuxStr:=TRIM(Maskedit1.text);
      
      IF entree.ItemIndex<>1 Then
      BIB.IdentObj:=Copy(Bib.annee,3,2)+AuxStr+'#' Else
      BEGIN
         BIB.IdentObj:=Copy(BIB.Annee,3,2)+TOC.Codeprotocole+Copy(AuxStr,4,2)+'#';
         Maskedit1.text:=Copy(BIB.IdentObj,3,5);
      END;
      BIB.CodeImplantation:=Copy(BIB.IdentObj,6,1);
        IF Mad.param.Isdelegation Then // cas régionnaux
         BIB.CodeRegion:=Mad.param.CodeRegion
          else
            BIB.CodeRegion:=Copy(BIB.IdentObj,7,1); //cas administrateurs
      IF Entree.ItemIndex<>1 THEN Bib.codeProtocole:=Copy(AuxStr,1,3);
      Btn_neste.enabled:=VerifieOK;
      Btn_OK.Enabled:=false;
  end;
end;

function TExpertBIB_2.VerifieOK: BOOLEAN;
begin
    result:=false;
    IF Length(trim(BIB.IdentObj))<>8 then exit;
    If trim(BIb.annee)='' then exit;
    if trim(bib.rubrique)='' then exit;
    if trim(bib.codeRegion)='' then exit;
    if trim(bib.codeImplantation)='' then exit;
   
    result:=true;
end;

procedure TExpertBIB_2.GrillecreationManuelleCloseUp(Sender: TObject;
  FieldName: String);
begin
    if Sender is TCustomDicComboBox then
    Begin
       BIB.Rubrique:=(Sender as TCustomDicComboBox).text;
       Btn_Neste.enabled:=VerifieOK;
       Btn_OK.Enabled:=false;
    End;
end;

procedure TExpertBIB_2.RealiserPermutationClick(Sender: TObject);
begin
  If not CreerDapresProtocole.Checked Then
     RealiserPermutation.checked:=false;
end;

procedure TExpertBIB_2.Grid2CloseUp(Sender: TObject; FieldName: String);
Var
 Rec:Longint;
 PARtemp:TCustCtnHecPAR50;

begin
  IF (sender IS TDBLookupComboBoxExper) THEN
     Begin
       BIB.Parcelle:='Essai '+Bib.IdentObj;
       Bib.IdentObjParc:=Bib.IdentObj;
       EXP.Active:=True;
       EXP.ClearContent;
       EXP.IdentObj:=BIB.IdentObjex; //Direct par le ComboBox
       EXP.LOAD; //Charge PAR pour faire 1 choix de parcelles et ADR aussi
       BIB.LieuEssai:=ADR.Commune;
       grid2.invalidate;
     End
   Else
   IF (sender Is TDBCtnLookupParcelle) then
      With sender As TDBCtnLookupParcelle do
      Begin
        IF trim(BIB.IdentObjEx)='' Then
           Begin
             EXIT; //pas d'expérimentateur attribué
           end ;

        rec := ListSource.dataSet.RecNo-1; //Attention! RecNo Commence à 1
        IF rec<0 THEN EXIT;

        PARTemp:= IAR.CtnList.ObjectItems[Rec] AS TCustCtnHecPAR50;

        IF ParTemp<>NIL then
           Begin
             BIB.Parcelle:=ParTemp.Nom;
             Bib.IdentObjParc:=ParTemp.IdentObjPar;
           End
         else
           Begin //cas ou aucune parcelle n'est attribuée
             BIB.Parcelle:='Essai '+Bib.IdentObj;
             Bib.IdentObjParc:=Bib.identObj;
           end;
      End;
end;


procedure TExpertBIB_2.BoxCopyEssCloseUp(Sender: TObject);
Var
  LcESS:TctnDefessai;
begin
   LcEss:=TCtnDefessai.create(self);
   AuxCar.LOAD;
   Setcar.refresh;
   LcEss.IdentObj:=AuxCAR.identObj;
   Lcess.LOAD;
   IF Not Lcess.DispositifExiste(False)then
   Begin
      MessageDlg(LCess.identObj+Loadresstring(@SbadChoiceExpertBIB),MtInformation,[MbOk],0);
      AuxCar.ClearContent;
      Setcar.refresh;
      LcEss.free;
      LCEss:=NIL;
   end;
end;

function TExpertBIB_2.DispositifExisteDeja(CodEssai:string): BOOLEAN;
Var
 rs:Boolean;
 aux:TCtnDefEssai;
begin
  aux:=TCtnDefEssai.create(Self);
  Result:=FALSE;
  IF Trim(codEssai)='' then EXIT; //vide
  Aux.IdentObj:=CodEssai;
  Aux.load;
  rs:=Aux.DispositifExiste(False);
  If rs Then
     begin
       AuxCar.IdentObj :=CodEssai;
       AuxCar.CopyContentFrom(Mad.ess.Description);
     end;  
  result:=Rs;
  Aux.Free;
  Aux:=nil;
end;


procedure TExpertBIB_2.btn_okClick(Sender: TObject);
Var
  EssaiSource:TctnDefEssai;  //annexe pour tester présence disp. à copier après
begin
   //sur BIB
  IF Not Mad.Aux.Locate('IdentObj',Bib.identObj,[]) then
     BEGIN  //si fiche existe pas=>on la crée, sinon la laisse inchangée
       IF Mad.Param.iSDelegation Then
          begin
            BIB.CodeRegion:=Mad.Param.codeRegion; //s'assure que on a forcé la lettre dlg
            Bib.identObj:=Copy(Bib.identObj,1,6)+Bib.codeRegion+'#';
          end;
       IF Entree.ItemIndex=1 Then
          BIB.IdProtocole:=TOC.IdRecord;

       MAD.AUX.Insert;  //Met l'affichage et le TQuery "AUX" à jour
       BIB.TransferToDataset (MAD.AUX);
       try
         MAD.AUX.ApplyUpdates;
       except
       end;
       MAD.AUX.CommitUpdates;
       BIB.Modified := false;
       BIB.STORE; //sauve la fiche
     END;

  CASE entree.ItemIndex OF
    0:Begin //création manuelle : on ne recopie QUE CAR, sinon option 3!
        WITH AuxCAR DO
         IF (Lignes * Colonnes * Repetitions * FacteursControles <> 0) THEN
            BEGIN
              EnleveDispositifExistant;
              AuxCAR.IdentObj:=BIB.IdentObj;
              AuxCar.STORE; //sauve juste CAR
            END;
        //mise à jour faite plus haut
      //  MAD.Aux.locate('identObj',BIB.IdentObj,[]);  //LOAD (afterScroll)
//        MAD.aux.AfterScroll(mad.aux);
        CLOSE; //on laisse le dispositif si il existe
        EXIT;
      End;
    1:BEGIN //Entree.itemIndex=1 : Créer depuis IPR ou TOC
        If not CreerDapresProtocole.Checked then
           begin
             MAD.Aux.locate('identObj',BIB.IdentObj,[]);
             Close;
             exit;
           end;
        EssaiSource:=TCtnDefEssai.create(Self);
        IF trim(CopiecodeIPR)<>'' THEN
           Begin
             EssaiSource.IdentObj:=CopieCodeIPR;
             EssaiSource.LOAD;
           End;
           // EssaiSource.LoadAll;
        IF not EssaiSource.DispositifExiste(False) then
           Begin
             EssaiSource.clearContentAll;
             EssaiSource.Identobj:=TOC.IdentObj; //Code protocole
             EssaiSource.Load;
             IF not EssaiSource.dispositifExiste(False) then
                Begin
                  Showmessage(LoadResString(@SGenereFicheSeule));
                  Close;
                  EssaiSource.free;
                  Essaisource:=NIL;
                  MAD.Aux.locate('identObj',BIB.IdentObj,[]);
                  Exit;
                end
              ELSE
                CopieCodeIpr:=TOC.IdentObj;
           end;
        EssaiSource.free;
        EssaiSource:=NIL;
           //MAD.ESS=Dispositif que l'on attribue à l'essai que l'on est en train de créer
        MAD.Ess.IdentObj:=BIB.IdentObj; //essai-Cible (Ctnobjet BIB sur la fiche)
        MAD.ESS.RecopieDispositif (CopieCodeIpr,RealiserPermutation.checked); //direct à partir d'un code
        MAD.ESS.StoreAll;//sauve TOUT ds la base
        MAD.Aux.locate('identObj',BIB.IdentObj,[]); //ceci Reloade le mad.ESS
        Close; //fini
      End;

    2:Begin //Copie Depuis un autre essai
        IF Pc.ActivePage<>Tabsheet5 Then
           BEGIN
             Close;
             MAD.Aux.locate('identObj',BIB.IdentObj,[]);
             Exit;//fini
           End
         Else
           Begin
             IF (Trim(AuxCAR.Identobj)<>'') then
                begin
                  CopieCodeBIB:=AuxCar.identObj;
                  Mad.Ess.IdentObj:=BIB.IdentObj;
                  Mad.Ess.RecopieDispositif(CopieCodeBIB,Permute.checked); //direct à partir d'un code
                  MAD.Ess.StoreAll;//sauve TOUT ds la base
                  Close; //fini
                end
              Else
              Close;
         END;
      end;
  end;
end;


procedure TExpertBIB_2.EnleveDispositifExistant;
begin
  MAD.Ess.IdentObj:=BIB.IdentObj;
  MAD.Ess.Suppress;
  Mad.Ess.IdentObj:=BIB.IdentObj;
end;

procedure TExpertBIB_2.AnneeBoxKeyPress(Sender: TObject; var Key: Char);
begin
  Key:=upperTouch(Key);
  IF Not (Key in ['0'..'9']) then
  begin
    IF ((Key<>Chr(46)) and (key<>Chr(8)) and (key<>Chr(13))) then
    Key:=Chr(0);
    exit;
  End;
end;


procedure TExpertBIB_2.MaskEdit1KeyPress(Sender: TObject; var Key: Char);
begin
  IF entree.ItemIndex=1 then
  begin
     IF NOT (Key in ['A'..'Z']) THEN Key:=chr(0);//empêche de changer
  END;
  inherited;
end;

end.

