{ 30/12/2011 18:50:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/12/2011 23:34:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/12/2011 19:35:03 (GMT+1:00) > [escriou2] checked in   }
unit uExpertQuestorValeurdefaut;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UAEXPERT, IniManager, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ToolWin, Wizard, Vcl.ExtCtrls, Data.DB;

type
  TexpertQuestorValeurDefaut = class(TAexpert)
    PanelControl: TPanel;
    DSControl: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure GrCloseUp(Sender: TObject; FieldName: String);
  public
    { Déclarations publiques }
    procedure Prepare (AControlClassName : ansistring; ADatasource : TDatasource);
    procedure SauveGrille (aDatasource : TDatasource);
    procedure ChargeGrille (aDatasource : TDatasource);
  end;


implementation

{$R *.dfm}

uses
  IniFiles,HeCtn,ControlTools,
  DictiosCtrls,dbGridPlus, dbGridVertPlus,
  Ctnsystools,CtnDbTools,TypInfo;


(*
procedure TMAP.AjouteTraitementClick(Sender: TObject);
var
  FIniSettings : TIniFile;
  L,S,S1 : string;
  NB : integer;
  i : integer;
  Obj : TCustCtnHecPro50;
  NewItem: TMenuItem;

begin
  if not Assigned (PROTemp) then exit;
  S := '';
  if Sender is TMenuItem then
  S := TMenuItem (Sender).Name;
  FIniSettings := TIniFile.Create (IniFileName);
  try
    if AnsiCompareText (S,'Ajouter') = 0 then
       begin
         if PROTemp.CountDetail = 0 then
            begin
              MessageErreur ('Pas de produit à ajouter !');
              Exit;
            end;

         with TNomTraitementDlg.Create (self) do
         begin
           if ShowModal = mrOk then
              S := Nomtraitement.Text;
           Free;
         end;
         NB := FIniSettings.ReadInteger('TRAITEMENTS','NOMBRE',0);
         S1 := ReplaceChStr (S,' ','_')+'_'+IntToStr (NB+1);
         FIniSettings.WriteInteger(S1,'NOMBRE',PROTemp.CountDetail);
         for i := 1 to PROTemp.CountDetail do
         begin
           Obj := PROTemp.ObjectDetails [i-1] as TCustCtnHecPro50;
           L := '0;'+IntToStr (Obj.IdTypeProduit)+';'+IntToStr(Obj.IdProduit)+';'
                +FloatToStr (Obj.Dose)+';'+IntToStr (Obj.IdUnite)+';';
           FIniSettings.WriteString(S1,intToStr(i),L);
         end;
         FIniSettings.WriteString('TRAITEMENTS',IntToStr(NB+1),S);
         FIniSettings.WriteInteger('TRAITEMENTS','NOMBRE',NB+1);
         NewItem := TMenuItem.Create(Self);
         try
           NewItem.Caption := S;
           NewItem.OnClick := AjouteTraitementClick;
           NewItem.Name := S1;
           Traitements.Items.Add (NewItem);
         except
         end;
       end
     else
    if AnsiCompareText (S,'Enlever') = 0 then
       begin
         with TSupprTraitDlg.Create (self) do
         try
           TraitTmp := Traitements;
           ShowModal;
         finally
           Release;
         end;
       end
     else
       begin
         NB := FIniSettings.ReadInteger(S,'NOMBRE',0);
         for i :=1 to NB do
         begin
           L := FIniSettings.ReadString(S,intToStr(i),'');
           PROTemp.AjouteTraitementString (L);
         end;
         if Assigned (PROTemp.ctnDataset) then
            PROTemp.ctnDataset.Refresh;
       end;
  finally
    FIniSettings.Free;
  end;
end;
*)
(*
procedure TMAP.DataModuleCreate(Sender: TObject);
var
  FIniSettings : TIniFile;
  S : string;
  NB,nb1 : integer;
  i : integer;
  NewItem: TMenuItem;

begin
// Création du PopupMenu Traitement
  FIniSettings := TIniFile.Create (IniFileName);
  try
    NB := FIniSettings.ReadInteger('TRAITEMENTS','NOMBRE',0);
    for i := 1 to NB do
    begin
      S := FIniSettings.ReadString('TRAITEMENTS',IntToStr (i),'');
      if S <> '' then
         begin
           NewItem := TMenuItem.Create(Self);
           try
             NewItem.Caption := S;
             NewItem.OnClick := AjouteTraitementClick;
             S := ReplaceChStr (S,' ','_')+'_'+IntToStr (i);
             NB1 := FIniSettings.ReadInteger(S,'NOMBRE',0);
             if Nb1 <> 0 then
                begin
                  NewItem.Name := S;
                  Traitements.Items.Add (NewItem);
                end;
           except
           end;
         end;
    end;
  finally
    FIniSettings.Free;
  end;
end;
*)
{ TexpertQuestorValeurDefaut }

procedure TexpertQuestorValeurDefaut.btn_okClick(Sender: TObject);
begin
  inherited;
  if DSControl.Dataset.State in  [dsInsert,dsEdit] then
     DSControl.Dataset.post;
  SauveGrille (dsControl);
end;

procedure TexpertQuestorValeurDefaut.GrCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
//  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,dscontrol.dataset as TCtnDataset);
end;

procedure TexpertQuestorValeurDefaut.ChargeGrille (aDatasource : TDatasource);
var
  NB : integer;
  i : integer;
  Obj,objM : TCustomCtnObject;

begin
  if aDatasource.Dataset is TCtnDataset then
     objM := TCtnDataset(aDatasource.Dataset).CtnObject
   else
     exit;

    NB := IniManager.ReadValueAsInteger('NOMBRE_'+IntToStr(objM.IdRecordValue)+'_'+objM.Name,0);
    for i := 1 to NB do
    begin
      Obj := objM.ObjectDetails [i-1];
      if obj = nil then
         obj := ObjM.CtnParentList.CreateAndAddCtnObject;
      //obj.Ascsv2 := IniManager.ReadValue('VALEURS_'+IntToStr(objM.IdRecordValue)+'_'+Objm.Name+'_'+IntToStr(i));
    end;
end;

procedure TexpertQuestorValeurDefaut.SauveGrille (aDatasource : TDatasource);
var
  i : integer;
  Obj,ObjM : TCustomCtnObject;
  Nb : integer;

begin
  if aDatasource.Dataset is TCtnDataset then
     objM := TCtnDataset(aDatasource.Dataset).CtnObject
   else
     exit;

   NB := IniManager.ReadValueAsInteger('NOMBRE_'+IntToStr(objM.IdRecordValue)+'_'+objM.Name,0);
   for i := 1 to NB do
   begin
     IniManager.DeleteKey ('VALEURS_'+IntToStr(objM.IdRecordValue)+'_'+objM.Name+'_'+intToStr(i));
   end;

  for i := 1 to objM.CountDetail do
  begin
    Obj := objM.ObjectDetails [i-1];
    IniManager.WriteValue('VALEURS_'+IntToStr(objM.IdRecordValue)+'_'+objM.Name+'_'+intToStr(i),obj.AsCSV2);
  end;
  IniManager.WriteValueAsinteger('NOMBRE_'+IntToStr(objM.IdRecordValue)+'_'+ObjM.Name,objM.CountDetail);
end;


procedure TexpertQuestorValeurDefaut.FormShow(Sender: TObject);
begin
  inherited;

  Btn_OK.enabled := true;
end;

procedure TexpertQuestorValeurDefaut.Prepare(AControlClassName: ansistring; ADatasource: TDatasource);
var
  Reference : TPersistentClass;
  c : TWinControl;

begin
  Reference := GetClass (aControlClassname);

  if Assigned (Reference) then
     begin
       c := TWinControlClass (Reference).Create (Owner) as TWinControl;
       c.parent := panelControl;
       c.Align := alclient;
       if c is TDBControlGrid then
          with TDBControlGrid (c) do
          begin
           InitialiseDone := true;
           datasource := dsControl;
           color := inimanager.color;
           onCloseUp := GrCloseUp;
          end
        else
       if c is TDBControlGridVert then
          with TDBControlGridVert (c) do
          begin
           InitialiseDone := true;
           datasource := dsControl;
           color := inimanager.color;
           onCloseUp := GrCloseUp;
          end;

       dsControl.Dataset := aDatasource.Dataset;
//       controlTools.SetColorProperty(c,);
       controlTools.SetReadOnlyProperty(c,false);
       ChargeGrille (dsControl);
     end;
end;

end.
