{ 01/03/2017 21:53:30 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.107)  }
{ 03/02/2017 21:01:25 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 23/09/2016 23:00:55 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/05/2014 17:28:04 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 31/08/2006 19:44:08 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2005 17:14:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/02/2005 15:06:16 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/02/2005 11:09:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/05/2004 11:50:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UExpertCAR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Grids, Ctngrids,
  DBCtrls, StdCtrls, Mask, Spin, DBGrids, dbGridPlus, DictiosCtrls,
  dbgridsVert, dbGridVertPlus, CtnHecIpr50Lib, CtnHecIoc50Lib, HeCtn, Db,
  CtnHecToc50Lib, Constantes,UMessagesDialogs,
  ObjetsBlocDefEssai, CtnHecCar50Lib,UMadTemp,CtnDBTools, DragDropListBox,
  IniManager;

type
  TExpertCAR = class(TAexpert)
    grCAR: TDBControlGridVert;
    SetCAR: TCtnDataSet;
    SetCARNbLigsEssai: TWordField;
    SetCARNbColsEssai: TWordField;
    SetCARNbRepEssai: TWordField;
    SetCARNbFactsControle: TWordField;
    SetCARNbFactsReel: TWordField;
    SetCARIdDispositif: TIntegerField;
    SCAR: TDataSource;
    CAR: TCtnHECCAR50;
    SetCARIdTypeAnalyse: TIntegerField;
    SetCARLgParc: TFloatField;
    SetCARNbRg: TWordField;
    SetCAREcartRg: TFloatField;
    ipr: TCtnHECIPR50;
    toc: TCtnHECTOC50;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grCARCloseUp(Sender: TObject; FieldName: String);
    procedure DBControlGridVert1CloseUp(Sender: TObject; FieldName: String);
  private
    { Déclarations privées}
    function verifieChamps:boolean;
  public
    { Déclarations publiques}
end;


implementation

{$R *.DFM}

uses
  IdDictios,Dictios,UMad,UMADLOGIN,UMADLoginHector;

function TExpertCAR.VerifieChamps:boolean;
Begin //vérif des champs obligatoires
  with car do
    Result := not (Lignes*colonnes*repetitions*facteursControles=0);
End;

procedure TExpertCAR.btn_okClick(Sender: TObject);

  Procedure SauveCar;
  Begin
    With CAR Do
    Begin
      IF (Lignes*colonnes*repetitions*facteursControles=0) Then EXIT;
      IF IdDispositif=0 THEN
         Begin
           idDispositif:=IDDispRepetitionSansBloc; // Dispositif non renseigné => Mettre par défaut
         end;

      if ipr.IdProtocole <> 0 then
         begin
           MAD.Ess.RecopieDispositif (ipr.IdentObj,ipr.Permutation,TMadloginHector(MadLogin).sauveDetailDispositif);
              begin
                Screen.Cursor := crHourglass;
                MAD.Ess.StoreAll (TMadloginHector(MadLogin).sauveDetailDispositif,false);
                Screen.Cursor:=crDefault;
              end;
         end
       else
         begin
           if toc.IdRecord <> 0 then
              begin
                MAD.Ess.RecopieDispositif (toc.IdentObj,toc.Permutation,TMadloginHector(MadLogin).sauveDetailDispositif);
                Screen.Cursor := crHourglass;
                MAD.Ess.StoreAll (TMadloginHector(MadLogin).sauveDetailDispositif,false);
                Screen.Cursor:=crDefault;
              end
            else
              begin
                Mad.ESS.Description.CopyContentFrom(car);
                Mad.Ess.Description.Modified := true;
//                Mad.Ess.Alloue;
              end;
         end;
    End;
  End;

begin
//  if Pc.ActivePage.PageIndex > 0 then
     begin
       SauveCAR;
     end;
  inherited;
end;

procedure TExpertCAR.FormShow(Sender: TObject);
begin
  inherited;
  CAR.Active := true;
//  CAR.ClearContent;
  CAR.CopyContentFrom(Mad.ESS.Description);

  // Recherche de l'implantation si existe propose de l'utiliser
  ipr.IdentObjToc := Mad.BIB.IdentObjToc;
  ipr.IdentObj := Copy (Mad.BIB.IdentObj,1,7)+'$';
  ipr.Locate('identobjtoc;identobj');
  if ipr.IdProtocole <> 0 then
     begin
       CAR.IdentObj := ipr.IdentObj;
       CAR.Load;
     end
   else
     begin
       toc.IdentObj := MAD.BIB.IdentObjToc;
       toc.Load;
       if toc.Idrecord <> 0 then
          begin
            CAR.IdentObj := toc.IdentObj;
            CAR.Load;
          end;
     end;

   IF (VerifieChamps) THEN
      BEGIN
        Btn_Neste.Enabled:=true;
        Btn_OK.Enabled:=true;
        exit;
      END;

  Btn_OK.Enabled:=False;
end;

procedure TExpertCAR.grCARCloseUp(Sender: TObject; FieldName: String);
var
  aDS : TDataSet;

begin
  if AnsiSameText (FieldName,'nbFactsControle') then
     begin
       aDS := grCar.DataSource.DataSet;
       if aDS.State in [dsInsert,dsEdit] then
          ads.Post;

       Car.ValideIdDispositif;
     end;

   IF (VerifieChamps) THEN
      BEGIN
        Btn_Neste.Enabled:=true;
        Btn_OK.Enabled:=true;
        exit;
      END;
   Btn_Neste.Enabled:=false;
   Btn_Ok.Enabled:=False;
end;

procedure TExpertCAR.DBControlGridVert1CloseUp(Sender: TObject;  FieldName: String);
Var
 st:string;
begin
  inherited;
  IF fieldName='IdDispositif' then
  begin
   st:=(sender as TdbDicComboBox).text;
   CAR.IdDispositif:=DiCtionnaires.LibelleToId(IdDic[DiDicDispositif],st,'');
  end;
end;

end.
