{ 20/04/2018 15:36:12 (GMT+2:00) > [herve.escriou] checked in   }
{ 14/04/2018 09:59:37 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/03/2018 16:00:13 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 23:32:57 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 20:19:54 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 20:18:34 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 01:08:24 (GMT+2:00) > [sysdba] checked in   }
unit uExpertDictionnaire;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  Grids,
  dbgridsVert, dbGridVertPlus,
  DB, HeCtn, Dictios,
  CtnHecDid50Lib, CtnHecDic50Lib,
  Vcl.StdCtrls,  DictiosCtrls;

type
  TExpertDictionnaire = class(TAexpert)
    grDic: TDBControlGridVert;
    DID: TCtnHECDID501;
    setDID: TCtnDataSet;
    sDID: TDataSource;
    cbLangSource2: TComboBox;
    chkTranslationDic: TCheckBox;
    DIDLang: TCtnHECDID501;
    LDic: TCtnObjectList;
    DIC: TCtnHECDIC501;
    cbLangSource: TDicComboBox;
    rgOptions: TRadioGroup;
    Synonymes: TCtnHecdicmemodetail;
    cbCultureSource: TDicComboBox;
    procedure FormCreate(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure grDicCloseUp(Sender: TObject; FieldName: string);
    procedure chkTranslationDicClick(Sender: TObject);
    procedure cbLangSource2Change(Sender: TObject);
    procedure rgOptionsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbCultureSourceCloseUp(Sender: TObject);
  private
    { Déclarations privées }
    fLang_fr : integer;
    procedure CloneChoixVisible;
    function CheckValid : boolean;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
  CtnDBTools,ControlTools,
  uMadDic,IdDictios,ctnsystools,
  dkLang ;

procedure TExpertDictionnaire.CloneChoixVisible;
var
  obj : TMasterCtnHecDic_visible;
  o : TCustCtnHecDic_visible;
  i , j, c : integer;

begin
  didLang.IdObj := Maddic.DID.IdObjSource;
  didLang.LCID := DID.LCID;
  didLang.Load;
  if not didLang.LoadResult then
     begin
       didLang.LCID := Maddic.DID.LCID;
       didLang.Load;
       didLang.SetAllFieldValue ('lcid',did.lcid);
       didLang.Store;
     end;

  obj := TMasterCtnHecDic_visible.Create(self);
  try
    obj.CreateCtnLink := true;
    obj.IdDictionnaire := MadDic.DID.IdObj;
    obj.LCID := DID.lcid;
    obj.load;
    obj.Suppress;

    obj.IdDictionnaire := MadDic.DID.IdObj;
    obj.LCID := MadDic.DID.lcid;
    obj.load;
    obj.SetAllFieldValue ('lcid',did.lcid);
    obj.Store;
  finally
    obj.free;
  end;

(*
  // suppression
  j := 0;
  c := obj.countElement;
  for i := c-1 downto 0 do
  begin
    o := obj.ObjectItems[i]as TCustCtnHecDic_visible;
    if o<>nil then
       j := ChoixElements.ItemsRight.IndexOf(Dictios.Dictionnaires.IdToLibelle(MadDic.DID.IdObjSource, o.IdElement,''));
    if j= -1  then
       obj.CtnList.Suppress(o);
  end;
  // Ajoute
  for i := 0 to ChoixElements.ItemsRight.Count - 1 do
  begin
    j := Dictios.Dictionnaires.LibelleToID(MadDic.DID.IdObjSource, ChoixElements.ItemsRight[i],'');
    if obj.CtnList.Locate('idelement',j) = nil then
       begin
         o := obj.CtnList.CreateAndAddCtnObject as TCustCtnHecDic_visible;
         o.IdElement := j;
         o.Visible := true;
         o.Actif := true;
         o.idrecord := o.GetNewId;
         o.IdOrdre := o.idrecord;
       end;
  end;
  obj.store;
*)
end;

function TExpertDictionnaire.CheckValid : boolean;
begin
  result := (DID.Famille <> '') and
            (DID.SousFamille <> '') and
            ((MadDic.DID.LcId <> did.LcId) or
            (MadDic.DID.IdCulture <> did.IdCulture) or
            (MadDic.DID.IdObj <> did.idObj) or
            (MadDic.DID.IdObjsource <> did.idObjSource));
end;

procedure TExpertDictionnaire.btn_okClick(Sender: TObject);
var
 idDico : longint;
 rn:integer;

begin
  inherited;
  if (MadDic.DID.IdObj = did.idobj) then

  DID.post;
//  IdDico := Dictionnaires.IDToIdSousDictio (idDic[didicTypeAmendement],ENR.IdTypeAmendement,stAliasHector_base);
  idDico := idDic[diDicDictionnaireApplication]; //TOUJOURS 919
  DID.Idobj := Dictios.CreateNewItem (IdDico,Dictionnaires.LCID,DID.idobj,DID.Famille+'-'+DID.SousFamille,'');
  (*09.03.2012 code désactivé.
  TransactionActive (MADDic.BDID.Transaction);
  MADDic.BDID.Insert;
  setDID.TransferToDataset (MADDic.BDID);
  *)

  case rgOptions.itemindex of
    0 : // nouveau
      begin
        did.DateModification := now;
        did.DateExport := 0;
        did.store;
      end;
    1 : // virtuel
      begin
        // si un dictionnaire virtuel existe déjà sur le même dictionnaire dans une autre langue utiliser le même idobj
        DidLang.ClearAllContent;
        didLang.IdObjSource := did.IdObjSource;
        didLang.IdCulture := did.IdCulture;
        if didLang.Locate('idobjsource;idculture') then
           did.IdObj := didlang.IdObj;
        did.DateModification := now;
        did.DateExport := 0;
        did.Store;
      end;
    2 :  // Traduction
      begin
        didLang.CopyContentFrom (did);
        didLang.Load;
        if Confirme ('Copier le contenu du dictionnaire source ?') then
           begin
             didlang.CopyAllContentFrom(madDic.DID);
             didLang.SetAllFieldValue ('lcid',did.lcid);
             didLang.DateModification := now;
             didLang.DateExport := 0;
             didLang.Store;
             if MadDic.DID.IdObjSource <> 0 then
                begin
                  CloneChoixVisible;
                end;
             DidLang.ClearAllContent;
             didLang.CopyContentFrom (did);
             didLang.IdObj := MadDic.DID.IdObjSource;
             didLang.Lcid := did.lcid;
             didLang.Load;
             if not didLang.loadResult then
                begin
                  didLang.IdObj := MadDic.DID.IdObjSource;
                  didLang.Lcid := MadDic.DID.Lcid;
                  didLang.IdCulture := MadDic.DID.IdCulture;
                  didLang.Load;
                  didLang.SetAllFieldValue ('lcid',did.lcid);
                  didLang.DateModification := now;
                  didLang.DateExport := 0;
                  didLang.Store;
                end;
           end;
      end;
    3 :  // culture
      begin
        didLang.CopyContentFrom (did);
        didLang.Load;
        if Confirme ('Copier le contenu du dictionnaire source ?') then
           begin
             didlang.CopyAllContentFrom(madDic.DID);
             didLang.SetAllFieldValue ('idculture',did.idculture);
             didLang.DateModification := now;
             didLang.DateExport := 0;
             didLang.Store;
             if MadDic.DID.IdObjSource <> 0 then
                begin
                  CloneChoixVisible;
                end;
             DidLang.ClearAllContent;
             didLang.CopyContentFrom (did);
             didLang.IdObj := MadDic.DID.IdObjSource;
             didLang.Lcid := did.lcid;
             didLang.idculture := did.idculture;
             didLang.Load;
             if not didLang.loadResult then
                begin
                  didLang.IdObj := MadDic.DID.IdObjSource;
                  didLang.Lcid := MadDic.DID.Lcid;
                  didLang.IdCulture := MadDic.DID.IdCulture;
                  didLang.Load;
                  didLang.SetAllFieldValue ('lcid',did.lcid);
                  didLang.SetAllFieldValue ('idculture',did.idculture);
                  didLang.DateModification := now;
                  didLang.DateExport := 0;
                  didLang.Store;
                end;
           end
         else
           begin
             didLang.DateModification := now;
             didLang.DateExport := 0;
             didLang.Store;
           end;
      end;
  end;

  try
    MADDic.BDID.close;
    madDic.BDID.Open;
    MADDic.BDID.locate('IDOBJ;LCID;IDCULTURE',varArrayOf([did.Idobj,did.lcid,did.idculture]),[]);
    MADDic.DID.Idobj := did.Idobj;
    MADDIc.DID.Load;
  except
  end;

end;

procedure TExpertDictionnaire.cbCultureSourceCloseUp(Sender: TObject);
begin
  inherited;
  if cbCultureSource.ItemIndex= -1 then exit;
  DID.IdCulture := cbCultureSource.ItemID;

  grDic.Refresh;
  Btn_OK.Enabled := CheckValid;

end;

procedure TExpertDictionnaire.cbLangSource2Change(Sender: TObject);
var
  langRec: TLangRec;
  s : string;

begin
  inherited;
//  PostGrid (self);
//  Perform (WM_NEXTDLGCTL,0,0);

  if cbLangSource.ItemIndex= -1 then exit;
  langRec := LangRecs [cbLangsource.ItemIndex];
  DID.LcId := LangRec.lcid;
  s := lowerCase (langRec.cultureCode);
  DID.LcId := cbLangSource.ItemID;

  grDic.Refresh;
  Btn_OK.Enabled := CheckValid;
end;

procedure TExpertDictionnaire.chkTranslationDicClick(Sender: TObject);
begin
  inherited;
  Enablecontrols ([cbLangsource,cbLangsource2],chkTranslationdic.Checked);
  if chkTranslationDic.Checked then
     begin
       did.CopyContentFrom(madDic.DID);
       cbLangsource2.ItemIndex := fLang_fr;
       cbLangsource.ItemID := 1036;
       did.SetFieldReadOnly('lcid',true);
       did.SetFieldReadOnly('idobjsource',true);
     end
   else
     begin
       did.ClearContent;
       did.LcId := 1036;
       did.SetFieldReadOnly('lcid',false);
       did.SetFieldReadOnly('idobjsource',false);
     end;
  grDIc.Refresh;
end;

procedure TExpertDictionnaire.FormCreate(Sender: TObject);
var
  langRec: TLangRec;
  s : string;
  i : integer;

begin
  inherited;
  did.SetFieldReadOnly('idobjsource',false);
  did.SetFieldReadOnly('lcid',false);
  did.lcid := 1036;

  i := 0;
  for langRec in LangRecs do
  begin
    s := langRec.cultureCode+' - '+langRec.cultureName+' - '+langRec.langName+' - '+langRec.nativeLangName;
    if StringIsIn (langRec.CultureCode,['fr-FR','ar','cs','da','nl','en','de','it','pl','ro','ru','es','sv','tr','uk']) then
       begin
         cbLangsource2.Items.Add(s);
         if langRec.CultureCode= 'fr-FR' then
            flang_Fr := i;
         inc(i);
       end;
//    cbLangTarget.Items.Add(s);
  end;

  cbLangsource.ItemID := 1036;
  cbLangsource2.ItemIndex := fLang_fr;

  cbCultureSource.ItemID := did.IdCulture;

  ConfirmCancel := false;
end;

procedure TExpertDictionnaire.FormShow(Sender: TObject);
begin
  inherited;
  rgOptionsClick(Sender);
end;

procedure TExpertDictionnaire.grDicCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  Btn_OK.Enabled:= CheckValid;
end;

procedure TExpertDictionnaire.rgOptionsClick(Sender: TObject);
begin
  inherited;
  Enablecontrols ([cbLangSource,cbLangsource2],rgOptions.itemindex=2);
  Enablecontrols ([cbCultureSource],rgOptions.itemindex=3);
  case rgOptions.itemindex of
    0 : // nouveau
      begin
        did.ClearContent;
        did.LcId := 1036;
        did.SetFieldReadOnly('lcid',false);
        did.SetFieldReadOnly('idobjsource',false);
      end;
    1 : // virtuel
      begin
        if madDic.DID.idobjsource <> 0 then
           begin
             rgOptions.itemindex := 2;
             rgOptionsClick(Sender);
           end;

        did.ClearContent;
        did.CopyContentFrom(madDic.DID);
        did.IdObj := 0;
        did.IdRecord := 0;
        did.IdObjSource := madDic.DID.idobj;
        did.Description := 'Sélection';
        did.SetFieldReadOnly('lcid',true);
        did.SetFieldReadOnly('idobjsource',false);
      end;
    2 :  // Traduction
      begin
        did.CopyContentFrom(madDic.DID);
        cbLangsource2.ItemIndex := fLang_fr;
        cbLangsource.ItemID := MadDic.DID.lcid;
        did.SetFieldReadOnly('lcid',true);
        did.SetFieldReadOnly('idobjsource',true);
      end;

    3 :  // Autre culture
      begin
        did.CopyContentFrom(madDic.DID);
        cbCulturesource.ItemID := MadDic.DID.IdCulture;
        did.SetFieldReadOnly('idculture',true);
        did.SetFieldReadOnly('lcid',true);
        did.SetFieldReadOnly('idobjsource',true);
      end;
  end;
  grDIc.Refresh;
  Btn_OK.Enabled:= CheckValid;
end;

end.
