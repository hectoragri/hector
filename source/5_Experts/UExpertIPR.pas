{ 14/02/2017 19:07:23 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.118)  }
{ 23/09/2016 23:00:57 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/02/2016 00:40:10 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 02/03/2015 23:04:56 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.50)  }
{ 21/02/2015 22:34:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.54)  }
{ 06/02/2013 22:17:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/02/2012 19:55:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 23/02/2012 23:54:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/02/2012 21:27:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/02/2007 18:10:30 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 17/05/2004 11:50:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UExpertIPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, DBCtrls,
  StdCtrls, Grids, dbgridsVert, dbGridVertPlus, Db, HeCtn, CtnHecIpr50Lib,
  CtnHecToc50Lib, DictiosCtrls, DBGrids, ObjetsBlocDefEssai,CtnDBTools,dictios,Iddictios,
  CtnHecCar50Lib,UMessagesDialogs, IniManager, JvExDBGrids, JvDBGrid, dbGridPlus;

type
  TExpertIPR = class(TAexpert)
    GRIPR: TDBControlGridVert;
    Label1: TLabel;
    DBCodeProtocole: TDBText;
    TOC: TCtnHECTOC50;
    SetTOC: TCtnDataSet;
    STOC: TDataSource;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Panel2: TPanel;
    RealiserPermutation: TCheckBox;
    CreerDapresProtocole: TCheckBox;
    PermutationNonSouhaitee: TDBCheckBox;
    DicComboBox1: TDicComboBox;
    TabSheet2: TTabSheet;
    CAR: TCtnHECCAR50;
    setCAR: TCtnDataSet;
    SourceCAR: TDataSource;
    Panel4: TPanel;
    Label5: TLabel;
    DBText3: TDBText;
    GrCAR: TDBControlGridVert;
    LIPR: TCtnObjectList;
    IPR: TCtnHECIPR50;
    Label6: TLabel;
    SetTOCIdRecord: TIntegerField;
    SetTOCAnnee: TStringField;
    SetTOCCleAnnee: TIntegerField;
    SetTOCCodeProtocole: TStringField;
    SetTOCRubrique: TStringField;
    SetTOCTypeExperimentation: TStringField;
    SetTOCTypeEssai: TStringField;
    SetTOCPermutation: TBooleanField;
    SetIPR: TCtnDataSet;
    SetIPRIdProtocole: TIntegerField;
    SetIPRIdentObj: TStringField;
    SetIPRIdRecord: TIntegerField;
    SetIPRAnnee: TStringField;
    SetIPRCleAnnee: TWordField;
    SetIPRCodeProtocole: TStringField;
    SetIPRCodeImplantation: TStringField;
    SetIPRCodeRegion: TStringField;
    SetIPRRubrique: TStringField;
    SetIPRTypeExperimentation: TStringField;
    SetIPRTypeEssai: TStringField;
    SetIPRPermutation: TBooleanField;
    SIPR: TDataSource;
    chkCreerDispositif: TCheckBox;
    chkCreerFromImplantation: TCheckBox;
    cbImplantation: TDBComboBox;
    SetIPRIdTypeEssai: TIntegerField;
    SetTOCIdTypeEssai: TIntegerField;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DicComboBox1Change(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure chkCreerDispositifClick(Sender: TObject);
    procedure chkCreerFromImplantationClick(Sender: TObject);
    procedure CreerDapresProtocoleClick(Sender: TObject);
  private
    { Déclarations privées}
    NewIPR:TcustCtnHecIPR50;
    procedure ChargeDescriptionEssai;
  public
    { Déclarations publiques}
  end;

implementation

{$R *.DFM}
USES
  UMadLogin,UMAD,controlTools;

procedure TExpertIPR.btn_okClick(Sender: TObject);
var
  IprObj : TCustCtnHecIPR50;
  ess : TCtnDefEssai;
  identObjSource : ansistring;

begin
    //1er temps Sauve l'implantation
  IprObj := Mad.LIPR.CreateAndAddCtnObject As TcustCtnHecIPR50;
  IprObj.copyContentFrom (NewIpr);
  IprObj.IdProtocole := MAD.TOC.IdRecord;
  Mad.Toc.Store; //fiche
  if chkCreerDispositif.Checked then
    begin
       //2e temps:Concerne Dispositif

     //if not CreerDapresProtocole.Checked then
     if not chkCreerDispositif.Checked then
         begin //On peut définir un CAR
           with Car do //vérifie la validité des réponses
             if (Lignes * Colonnes * Repetitions * FacteursControles <> 0) then
                begin
                  Car.IdentObj := IprObj.IdentObj;
                  Car.Idrecord := 0;
                  Car.Store; //sauve juste CAR
                end;
           close;
           exit; //terminé
         end;

       //cas où on a choisi de copier le dispositif du Protocole ou d'une autre implantation prévue
       ESS := TCtnDefEssai.Create(self);
       Ess.IdentObj := IprObj.IdentObj;
       if (chkCreerFromImplantation.checked) and (cbImplantation.Text<> '') then
          IdentobjSource := cbImplantation.Text
        else
          IdentobjSource := Toc.Identobj;

       Ess.RecopieDispositif (IdentObjSource,RealiserPermutation.Checked,MadLogin.Param.IsITB);

       ChargeDescriptionEssai;

       if not Ess.DispositifExiste(False) then
          begin
            Car.Identobj := IprObj.IdentObj;
            Ess.Description.CopyContentFrom (CAR);
          end;
       Ess.Description.Modified := Car.Modified;
       Ess.StoreAll (MadLogin.Param.IsITB,false);
       Ess.Free;
     end;

  MAD.setIPR.refresh;
//  Close;
  inherited;
end;

procedure TExpertIPR.chkCreerDispositifClick(Sender: TObject);
begin
  inherited;
  //Vérifier si on a pas déjà choisi une région
  if DicComboBox1.Text<>'' then
     DicComboBox1Change(Sender);

//  Checkedcontrols ([],chkCreerDispositif.Checked);
  EnableControls ([RealiserPermutation, CreerDapresProtocole,
                   PermutationNonSouhaitee,chkCreerFromImplantation,
                   cbImplantation],chkCreerDispositif.Checked);

  enableControls ([cbImplantation],chkCreerFromImplantation.checked);
end;

procedure TExpertIPR.chkCreerFromImplantationClick(Sender: TObject);
var
  I: Integer;

begin
  inherited;
  enableControls ([cbImplantation],chkCreerFromImplantation.checked);
  if chkCreerFromImplantation.checked then
     begin
       CheckedControls([CreerDapresProtocole],false);
       SetIPR.First;
       cbImplantation.Items.Clear;
       while not SetIPR.Eof do
       begin
         cbImplantation.Items.Add(SetIPR.FieldByName('IdentObj').AsString);
         SetIPR.Next;
       end;
     end;
end;

procedure TExpertIPR.CreerDapresProtocoleClick(Sender: TObject);
begin
  inherited;
  if CreerDapresProtocole.checked then
    CheckedControls([chkCreerFromImplantation],false);
  enableControls ([cbImplantation],chkCreerFromImplantation.checked);
end;

procedure TExpertIPR.FormShow(Sender: TObject);
begin
  inherited;
  TOC.IdentObj := MAD.TOC.IdentObj;
  Toc.IdRecord := Mad.Toc.IdRecord;
  TOC.Load;
  Caption := 'Ajouter une IMPLANTATION '+TOC.IdentObj+' - '+TOC.TypeExperimentation;
  RealiserPermutation.Checked := not TOC.Permutation;
  EnableControls ([RealiserPermutation, CreerDapresProtocole,
                   PermutationNonSouhaitee,chkCreerFromImplantation,
                   cbImplantation],chkCreerDispositif.Checked);

  NewIPR := LIPR.CreateAndAddctnObject as TCustctnHecIPR50; //Ajoute une implantation vide
  with NewIPR do
  begin
    CodeRegion := 'A';
    CodeImplantation := 'A';
    IdentObj := Copy(TOC.IdentObj,1,5)+'AA$';
    IdProtocole := TOC.IdRecord;
    CodeProtocole := TOC.CodeProtocole;
    Annee := TOC.Annee;
    CleAnnee := -StrToInt (TOC.Annee);
    Rubrique := TOC.rubrique;
    TypeExperimentation := Toc.typeExperimentation;
    Permutation := TOC.Permutation;
    TypeEssai := TOC.TypeEssai;
    CleAnnee := TOC.cleAnnee;
    IdTypeEssai := toc.IdTypeEssai;
   End;
end;


procedure TExpertIPR.DicComboBox1Change(Sender: TObject);
var
  a,b:char;
  aux:string;
  id:Integer;

    Procedure DonneCode;
    var
      st:string;

    function CodeExiste (S:ansistring):BOOLEAN;
    var
     i : integer;
     aux : string;

    Begin
       Result := FALSE;
       For i:=0 TO MAD.LIPR.Count-1 DO
       Begin
          Aux := (MAD.LIPR.ObjectItems[i] AS TcustCtnHecIPR50).IdentObj;
          IF (Aux = S) then
             result := TRUE;
       End;
    End;

  begin
    St := TOC.IdentObj;  {Type 98123$$#}
    St[8] := '$';
    St[7] := NewIPR.CodeRegion[1];
    NewIPR.codeRegion := Copy(NewIpr.CodeRegion,1,1);
    St[6] := 'A';

    while CodeExiste(st) do
    begin
     a := st[6];
     a := Char(Chr(Ord(a)+1));
     St[6] := a;
    end;

    NewIpr.Identobj := St;
    NewIPR.CodeRegion := St[7];
    NewIPR.CodeImplantation := St[6];
    NewIPR.IdentObj := st;
  end;


begin
  Aux:= DicComboBox1.text;
  if trim (aux)='' then exit;
  id := Dictionnaires.LibelleToId(Iddic[diDicDelegation],aux,'');
  aux := Dictionnaires.LibelleToLibelleReduit(IdDic[DiDicDelegation],aux,'');
  if aux = '' then exit;
  NewIpr.codeRegion := aux;
  DonneCode;
  Label6.Caption := NewIPR.codeimplantation;
  if chkCreerDispositif.Checked then
     begin
       Btn_Neste.enabled := true;
       btn_OK.Enabled := false;
     end
   else
     begin
       Btn_Neste.enabled := false;
       btn_OK.Enabled := true;
     end;
end;

procedure TExpertIPR.btn_nesteClick(Sender: TObject);
begin
  ChargeDescriptionEssai;
  inherited;
  Btn_OK.enabled := true;
end;

procedure TExpertIPR.ChargeDescriptionEssai;
var
  Aux:Tctndefessai;

begin
  if chkCreerDispositif.Checked then
     begin
       Aux := TCtndefessai.create(self);
       if CreerDapresProtocole.checked or chkCreerFromImplantation.checked then
        begin //créer à partir du protocole
          if (chkCreerFromImplantation.checked) and (cbImplantation.Text<> '') then
            Aux.Identobj := cbImplantation.Text
          else
            Aux.Identobj := Toc.identobj;

          Aux.load;
          CAR.CopyContentFrom(Aux.Description);

          if not Aux.DispositifExiste(false) then //Infaisable
           begin
             Showmessage(SCopieTOCImpossible);
             CreerDapresprotocole.checked:=false;
             Car.ClearContent;
             setCAR.refresh;
             GrCAR.readOnly := False;
             GrCAR.Color:=Clwhite;
           end
           else
            begin
              Car.CopyContentFrom(Aux.Description);
              Car.idrecord := 0;
              SetCar.refresh;
              GrCAR.readOnly := true;
              GrCAR.Color := ClSilver;  //interdit la modif
            end;
        end
        else
         begin
           Car.ClearContent;
           setCAR.refresh;
           GrCAR.readOnly := False;
           GrCAR.Color := Clwhite; //on peut faire un protocole
         end;

        Aux.Free;
        Aux := nil;

     end;

  inherited;
  Btn_OK.enabled := true;
end;

procedure TExpertIPR.btn_forrigeClick(Sender: TObject);
begin
  inherited;
  Btn_OK.Enabled := False;
end;

end.
