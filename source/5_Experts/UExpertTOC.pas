{ 03/02/2017 21:01:28 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 02/02/2017 21:45:42 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 23/09/2016 23:01:00 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/02/2016 15:55:14 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 29/02/2016 15:30:58 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 27/02/2016 14:03:25 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/01/2015 13:05:34 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 29/01/2015 12:40:55 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 29/01/2015 12:28:43 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 29/01/2015 12:23:46 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 18/01/2015 18:35:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.26)  }
{ 15/01/2015 23:07:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 14/01/2015 23:51:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 03/03/2014 20:40:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/08/2006 19:44:08 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2005 17:14:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/02/2005 15:06:16 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/02/2005 11:09:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/05/2004 11:50:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UExpertTOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Grids, Ctngrids,
  DBCtrls, StdCtrls, Mask, Spin, DBGrids, dbGridPlus, DictiosCtrls,
  dbgridsVert, dbGridVertPlus, CtnHecIpr50Lib, CtnHecIoc50Lib, HeCtn, Db,
  CtnHecToc50Lib, Constantes,UMessagesDialogs,
  ObjetsBlocDefEssai, CtnHecCar50Lib,CtnDBTools, DragDropListBox,
  IniManager;

type
  TExpertTOC = class(TAexpert)
    TSChoixInformations: TTabSheet;
    TSParametresEssai: TTabSheet;
    Panel2: TPanel;
    STOC: TDataSource;
    SetTOC: TCtnDataSet;
    TOC: TCtnHECTOC50;
    IOC: TCtnHECIOC50;
    List: TCtnObjectList;
    GrTOC: TDBControlGridVert;
    Label2: TLabel;
    Label3: TLabel;
    Panel9: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Localisationsouhaitee: TDicComboBox;
    ListeInfosSouhaitees: TListBox;
    Panel10: TPanel;
    ListeInfosDisponibles: TDicListBox;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Panel4: TPanel;
    Label10: TLabel;
    SetTOCIdRecord: TIntegerField;
    SetTOCAnnee: TStringField;
    SetTOCRubrique: TStringField;
    SetTOCTypeExperimentation: TStringField;
    SetTOCTypeEssai: TStringField;
    SetTOCPermutation: TBooleanField;
    SetCAR: TCtnDataSet;
    SetCARNbLigsEssai: TWordField;
    SetCARNbColsEssai: TWordField;
    SetCARNbRepEssai: TWordField;
    SetCARNbFactsControle: TWordField;
    SetCARNbFactsReel: TWordField;
    SetCARIdDispositif: TIntegerField;
    SCAR: TDataSource;
    grCAR: TDBControlGridVert;
    CAR: TCtnHECCAR50;
    SetCARIdTypeAnalyse: TIntegerField;
    SetCARLgParc: TFloatField;
    SetCARNbRg: TWordField;
    SetCAREcartRg: TFloatField;
    SetTOCIdTypeAcces: TIntegerField;
    SetTOCIdTypeEssai: TIntegerField;
    tsChoixProtocole: TTabSheet;
    Panel6: TPanel;
    Label9: TLabel;
    rbCreerNouveau: TRadioButton;
    rbCreerAPartir: TRadioButton;
    Label1: TLabel;
    Label11: TLabel;
    edtCodeProtocole: TMaskEdit;
    Label8: TLabel;
    DBLookupTOC: TDBLookupComboBox;
    SetTOCIdentObj: TStringField;
    SetTOCCodeProtocole: TStringField;
    SetTOCIdAuteur: TIntegerField;
    TOCSource: TCtnHECTOC50;
    setTOCSource: TCtnDataSet;
    DTOC: TDataSource;
    Label4: TLabel;
    DicAnnee: TDicComboBox;
    STOCLkp: TDataSource;
    ESS: TCtnDefEssai;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure edtCodeProtocoleChange(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure GrTOCCloseUp(Sender: TObject; FieldName: String);
    procedure GrTOCRowExit(Sender: TObject);
    procedure grCARCloseUp(Sender: TObject; FieldName: String);
    procedure GrTOCKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TSParametresShow(Sender: TObject);
    procedure DBLookupTOCCloseUp(Sender: TObject);
    procedure rbCreerAPartirClick(Sender: TObject);
    procedure DicAnneeCloseUp(Sender: TObject);
    procedure DBLookupTOCKeyPress(Sender: TObject; var Key: Char);
  private
    { Déclarations privées}
    function verifieChamps:boolean;
  public
    { Déclarations publiques}
end;


implementation

{$R *.DFM}

uses
  IdDictios,Dictios,UMad,UMadLogin,uMadLoginHector,
  Controltools,UMadLookup;

function TExpertTOC.VerifieChamps:boolean;
Var
  Code : STRING;
  Save : Integer;
  srt : string;
  s : string;

Begin //vérif des champs obligatoires
  Result := True;
  With TOC DO
  BEGIN
    if rbCreerNouveau.Checked then
       begin
         IF Length(Trim(edtCodeProtocole.text))<>3 Then
            Result:=False
          else
            CodeProtocole := edtCodeProtocole.Text;
       end
     else
       begin
       end;

    IF Trim(Annee) = '' Then
       result:=False
     ELSE
    IF Codeprotocole = '' THEN
       result:=False
     ELSE
    if PC.ActivePage = TSParametres then
       begin
         IF Rubrique = '' then
            result:=false
          ELSE
         IF typeEssai = '' Then
            Result:=FALSE;
       end;

    IF (trim(CodeProtocole)<>'') AND (Trim(Annee)<>'') Then
       BEGIN
         Code := Copy(Annee,3,2)+CodeProtocole+'$$#';
         IF Mad.BTOC.Locate('IdentObj',Code,[]) then
            BEGIN
              Srt := Format(STocExisteDeja,[Code]);
              MessageDlg(Srt,MtWarning,[MbOK],0);
              edtCodeProtocole.text := '';
              TOC.IdentObj := Code;
              Save := TOC.IdRecord;
              s := toc.IdentObj;
              TOC.ClearContent;
              TOC.IdRecord := Save;
              TOC.IdentObj := s;
              TOC.Annee := FormatDateTime('yyyy',NOW);
              Toc.CleAnnee := - StrToInt(TOC.annee);
              TOC.IdAuteur := MadLogin.Param.IdUtilisateur;
              CAR.ClearContent;
              Btn_Neste.Enabled := FALSE;
              Btn_OK.enabled := False;
              EXIT;
            end;
         TOC.IdentObj:=Code;
     END;
      (*protocole le plus proche
     IF Code<>'' then
     begin
        With MADTemp.BTOC Do
        begin
           IF LOCATE('CodeProtocole',TOC.CodeProtocole,[]) then
           If trim(TOC.rubrique)='' then
           TOC.Rubrique:=FieldByName('Rubrique').AsString;
           IF trim(TOC.TypeExperimentation)='' then
           TOC.TypeExperimentation:=FieldByName('TypeExperimentation').AsString;
           IF trim(TOC.TypeEssai)='' then
           TOC.typeEssai:=FieldByName('TypeEssai').AsString;
           TOC.refresh;
       end;
     end;
     *)
  END;
//  Btn_Neste.Enabled:=Result;
  Btn_OK.enabled:=False;
End;

procedure TExpertTOC.btn_okClick(Sender: TObject);

  Procedure ListBoxToCtnListIOC; //remplit l'objet IOC et la liste "LIST"
  Var
    NIOC:TCustCtnHecIOC50;
    i:Integer;
    S1,S2,S3:String;

  Begin
    IF ListeInfosSouhaitees.Items.count=0 then EXIT;//vide
    FOR i:=0 To ListeInfosSouhaitees.Items.count-1 DO
    Begin
      S1 := ListeInfosSouhaitees.Items[i];
      S2 := Copy(S1,1,Pos('=',S1)-1);
      S3 := Copy(S1,Pos('>',S1)+1,30);
      NIOC := List.CreateAndAddCtnObject As TCustCtnHecIOC50; //crée un Ctn vide
      Nioc.Identobj := TOC.Identobj;
      NIOC.IdInformation := Dictionnaires.LibelleToId(Iddic[diDicTypeInformation],S3,'');
      NIOC.IdLocalisation := DiCtionnaires.LibelleToId(IdDic[DiDicLocalisationMesure],S2,'');
    End;
  end;

  Procedure SauveCar;
  Begin
    With CAR Do
    Begin
      IF (Lignes*colonnes*repetitions*facteursControles = 0) Then EXIT;//Pas valable
      IF IdDispositif=0 THEN
         Begin
           idDispositif := IDDispRepetitionSansBloc; // Dispositif non renseigné => Mettre par défaut
         end;

      Car.ValideIdDispositif;

      Car.IdentObj := TOC.IdentObj;
      CAR.RepUtile := LONGINIT;
      CAR.RepUtile2 := LONGINIT;
      CAR.Store;

      if rbCreerAPartir.Checked then
         begin
           Ess.IdentObj := TOC.IdentObj;
			     Ess.RecopieDispositif (TOCSource.IdentObj,TOC.Permutation,TMadloginHector(MadLogin).sauveDetailDispositif);
           if (ESS.Description.lignes = CAR.Lignes) and
              (ESS.Description.Colonnes = CAR.Colonnes) and
              (ESS.Description.Repetitions = CAR.Repetitions) and
              (ESS.Description.FacteursControles = CAR.FacteursControles) then
              begin
                Screen.Cursor := crHourglass;
                try
                  Ess.StoreAll (TMadloginHector(MadLogin).sauveDetailDispositif,false);
                finally
                  Screen.Cursor:=crDefault;
                end;
              end;
         end;
    End;
  End;

begin
  if Pc.ActivePage.PageIndex > 0 then
     begin
       ListBoxToCtnListIOC;
       SauveCAR;
     end;

  TOC.CleAnnee := -StrToInt (TOC.Annee);
  TOC.IdRecord := CreateIdCtnObject(TOC);
  TOC.IdAuteur := MadLogin.Param.IdUtilisateur;
{$ifndef UseBDE}
   if not MAD.BTOC.Transaction.inTransaction then
      MAD.BTOC.Transaction.Active := true;
{$endif}
  IF MAD.BTOC.Locate('IdentObj',TOC.IdentObj,[]) then
     MAD.BTOC.Edit
    else
     MAD.BTOC.Insert;  //Met l'affichage et le TQuery "AUX" à jour

  TOC.TransferToDataset (MAD.BTOC);
  try
//    MAD.BTOC.ApplyUpdates;
  except
  end;
//  MAD.BTOC.Transaction.CommitRetaining;

  TOC.Valide := False;
  TOC.Modified := true;
  TOC.Store; //sauve les desc. obj liés
  MAD.BTOC.Locate('IdentObj',TOC.IdentObj,[]);// Index
  MadLookup.Refresh ('toc');
  inherited;
end;

procedure TExpertTOC.DBLookupTOCCloseUp(Sender: TObject);
begin
  inherited;
  // Chargement du protocole source avec une nouvelle année
  TOC.CodeProtocole := TOCSource.CodeProtocole;
  TOCSource.IdentObj := STOCLkp.DataSet.FieldByName('identobj').AsString;
  TOCSource.Load;
  TOC.CopyContentFrom(TOCSource);
  TOC.Annee := DicAnnee.Text;
  TOC.IdRecord := 0;
  TOC.IdAuteur := MadLogin.Param.IdUtilisateur;

  if verifieChamps then
     begin
       CAR.IdentObj := TOCSource.IdentObj;
       CAR.Load;
       CAR.IdentObj := TOC.IdentObj;
       CAR.IdRecord := 0;
       Btn_Neste.Enabled:= true;
     end
   else
     Btn_Neste.Enabled:= false;
end;

procedure TExpertTOC.DBLookupTOCKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  btn_Neste.enabled := VerifieChamps;
end;

procedure TExpertTOC.DicAnneeCloseUp(Sender: TObject);
begin
  inherited;
  TOC.annee := DicAnnee.text;
(*
  with MADLookup.TOCLkpRegroupement do
  begin
    Close;
    Params.ByName['annee'].AsString := dicAnnee.Text;
    Open;
  end;
*)
  btn_Neste.enabled := VerifieChamps;
end;

procedure TExpertTOC.FormShow(Sender: TObject);
begin
  inherited;
  TOC.Active := true;
  TOC.ClearContent;
  Toc.Annee := FormatDatetime ('yyyy',Now);
  TOC.CleAnnee := -StrToInt (TOC.Annee);
  TOC.Permutation := false;
  TOC.Idtypeacces := idTypeAccesGroupe;
  DicAnnee.text := TOC.Annee;
  DicAnneeCloseUp(Sender);
end;

procedure TExpertTOC.SpeedButton1Click(Sender: TObject);
var
 i:Integer;

begin
  if ListeInfosSouhaitees.Items.Count=0 then exit;
  for i := ListeInfosSouhaitees.Items.count-1 downto 0 do
   if ListeInfosSouhaitees.selected[i] then
      ListeInfosSouhaitees.Items.delete(i);
end;


procedure TExpertTOC.SpeedButton2Click(Sender: TObject);
var
  i:Integer;
  Element: string;

begin
  if LocalisationSouhaitee.text = '' then
     begin
       ShowMessage('Champ "Localisation souhaitée" non renseigné.');
       exit;
     end;
   if ListeInfosDisponibles.Items.Count = 0 then exit;
   for i := 0 to ListeInfosDisponibles.Items.count-1 do
     if ListeInfosDisponibles.selected[i] then
        begin
          Element := Concat(LocalisationSouhaitee.text,'===>',ListeInfosDisponibles.Items[i]);
          if ListeInfosSouhaitees.Items.IndexOf(element) = -1 then
             ListeInfosSouhaitees.Items.ADD(element);
        end;
end;

procedure TExpertTOC.TSParametresShow(Sender: TObject);
begin
  inherited;
  Btn_Neste.Enabled := VerifieChamps;

end;

procedure TExpertTOC.edtCodeProtocoleChange(Sender: TObject);
var
  annee : string;

begin
  if (length(TRIM(edtCodeProtocole.text)) <> 3) or (copy (edtCodeProtocole.text,1,1)='0') then
     begin
       btn_Neste.Enabled := False;
       Btn_OK.enabled := False;
     end
   else
     begin
       TOC.Annee := DicAnnee.text;
       TOC.IdentObj := Copy(TOC.annee,3,2)+edtCodeProtocole.text+'$$#';
       TOC.codeProtocole := Copy(edtCodeProtocole.text,1,3);
       Btn_Neste.Enabled := VerifieChamps;
       Btn_OK.Enabled := False; //Interdit de valider avant la fin (Convention)
     end;
end;

procedure TExpertTOC.btn_forrigeClick(Sender: TObject);
var
 save : Longint;
 s : string;

begin
  case PC.ActivePage.PageIndex of
    1 : begin // TSParametre
(*
          Save:=TOC.IdRecord;
          S := TOC.IdentObj;
          TOC.ClearContent;
          TOC.IdRecord := SAVE;
          TOC.IdentObj := s;
*)
          PC.ActivePage := tsChoixProtocole;
          Btn_Forrige.Enabled := False;
          btn_neste.Enabled := VerifieChamps;
        end;
    2 : begin   // TSChoixInformations
(*
          Save:=TOC.IdRecord;
          S := TOC.IdentObj;
          TOC.ClearContent;
          TOC.IdRecord := SAVE;
          TOC.IdentObj := s;
*)
          ListeInfosSouhaitees.Clear;
          PC.ActivePage := TSParametres;
          Btn_Forrige.Enabled:=True;
          Btn_Neste.Enabled := verifieChamps;
          Btn_OK.enabled := False;
        end;
    3 : begin  // TSParamteresEssai
          PC.ActivePage := TSChoixInformations;
//          CAR.ClearContent;
          Btn_Forrige.Enabled := True;
          btn_OK.Enabled := False;
        end;
  end;
end;

procedure TExpertTOC.btn_nesteClick(Sender: TObject);
begin
  inherited;  //change de page
  Case Pc.ActivePAge.PageIndex of
    0 : begin // Choix type création   TSChoixProtocole
          btn_neste.Enabled := VerifieChamps;

        end;
    1:Begin  // TSParametre
//       IOC.IdProtocole:=TOC.IdRecord;
        IOC.Identobj := TOC.IdentObj;
        btn_neste.Enabled := VerifieChamps;
      end;
    2:Begin //TSChoixInformations
        CAR.IdentObj := TOC.IdentObj;
        btn_neste.Enabled := VerifieChamps;
      End;
    3 : begin  // TSParametreEssai
          btn_neste.Enabled := false;
          btn_ok.Enabled := VerifieChamps;
       end;
  end;
end;

procedure TExpertTOC.GrTOCCloseUp(Sender: TObject; FieldName: String);
begin
   IF VerifieChamps THEN
      BEGIN
        Toc.CleAnnee := -(StrTOInt(TOC.Annee));
        TOC.IdentOBj := Copy(TOC.annee,3,2)+Toc.Codeprotocole+'$$#';
      END;
end;

procedure TExpertTOC.GrTOCRowExit(Sender: TObject);
begin
  inherited;
  edtCodeProtocoleChange(sender);
end;

procedure TExpertTOC.grCARCloseUp(Sender: TObject; FieldName: String);
Var
 st:string;

begin
  inherited;
  IF fieldName = 'IdDispositif' then
     begin
       st := (sender as TdbDicComboBox).text;
       CAR.IdDispositif := DiCtionnaires.LibelleToId(IdDic[DiDicDispositif],st,'');
     end;
end;

procedure TExpertTOC.rbCreerAPartirClick(Sender: TObject);
begin
  inherited;
  EnableControls ([edtCodeProtocole,Label1,label11],not rbCreerAPartir.Checked);
  EnableControls ([DBLookupTOC,label8],not rbCreerNouveau.Checked);
end;

procedure TExpertTOC.GrTOCKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  GrTOCCloseUp(sender,'');
end;

procedure TExpertTOC.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  STOCLkp.DataSet.Active := false;
  inherited;
end;

procedure TExpertTOC.FormCreate(Sender: TObject);
begin
  inherited;
//  MadLookup.TOCLkpRegroupement.Transaction.Active := true;
  try
    STOCLkp.DataSet.Active := true;
  except
  end;
  PC.ActivePage := PC.Pages[0];
end;

end.
