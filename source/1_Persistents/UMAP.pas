{ 26/03/2018 20:07:17 (GMT+2:00) > [sysdba] checked in   }
unit UMAP;
 {Module des PopUps, ImageLists et accessoires communs}
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ImgList, Menus, ExtDlgs,HeCtn, System.ImageList;

type
  TMAP = class(TDataModule)
    DetIMG: TImageList;
    BrIMG: TImageList;
    MainIMG: TImageList;
    ImgTreeViewLOC: TImageList;
    ImageListDon: TImageList;
    ImageListDonnee: TImageList;
    Exportation: TSaveDialog;
    Importation: TOpenDialog;
    Traitements: TPopupMenu;
    mnAjouterxxxtraitement: TMenuItem;
    mnEnleverxxxtraitement: TMenuItem;
    ChargerImage: TOpenDialog;
    ExporterImage: TSaveDialog;
    GISImageList: TImageList;
    OpenPictureDialog: TOpenPictureDialog;
    GISOpenDialog: TOpenDialog;
    GISSaveDialog: TSaveDialog;
    ColorDialog: TColorDialog;
    AnalyseSol: TPopupMenu;
    mnAjouterxxxAnalyseSol: TMenuItem;
    mnEnleverxxxanalyseSol: TMenuItem;
    optionsMachine: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    procedure AjouteTraitementClick(Sender: TObject);
    procedure AjouteAnalyseSolClick(Sender: TObject);
		procedure AjouteOptionsMachineClick(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Déclarations privées}
  protected
    procedure Notification( AComponent : TComponent; Operation : TOperation ); override;
  public
    { Déclarations publiques}
    //PROTemp : TCustCtnHecPro50;
    OBJTemp : TCustomCtnObject;
  end;

const
  Cst_IMGCadenasFerme = 8;
  Cst_IMGCadenasOuvert = 23;
  CST_IMGModifier = 14;

var
  MAP: TMAP;

implementation

{$R *.DFM}

uses
{$ifdef AppliHector}
  CtnHecPro50Lib, CtnHecDna50Lib,CtnHecOUTIL50Lib,
  UNomTraitement, USupprTraitDlg,
{$endif}
  ControlTools,ObjetsStatutLib,CtnSysTools,IniFiles;


procedure TMAP.Notification( AComponent : TComponent; Operation : TOperation );
begin
  inherited Notification (AComponent,Operation);
  if (Operation = opRemove ) and ( AComponent = ObjTemp) then
     begin
       ObjTemp := nil;
     end;
end;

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

    NB := FIniSettings.ReadInteger('ANALYSESOL','NOMBRE',0);
    for i := 1 to NB do
    begin
      S := FIniSettings.ReadString('ANALYSESOL',IntToStr (i),'');
      if S <> '' then
         begin
           NewItem := TMenuItem.Create(Self);
           try
             NewItem.Caption := S;
             NewItem.OnClick := AjouteAnalyseSolClick;
             S := ReplaceChStr (S,' ','_')+'_'+IntToStr (i);
             NB1 := FIniSettings.ReadInteger(S,'NOMBRE',0);
             if Nb1 <> 0 then
                begin
                  NewItem.Name := S;
                  AnalyseSol.Items.Add (NewItem);
                end;
           except
           end;
         end;
    end;

    NB := FIniSettings.ReadInteger('OPTIONSMACHINE','NOMBRE',0);
    for i := 1 to NB do
    begin
			S := FIniSettings.ReadString('OPTIONSMACHINE',IntToStr (i),'');
      if S <> '' then
         begin
           NewItem := TMenuItem.Create(Self);
           try
             NewItem.Caption := S;
             NewItem.OnClick := AjouteAnalyseSolClick;
             S := ReplaceChStr (S,' ','_')+'_'+IntToStr (i);
             NB1 := FIniSettings.ReadInteger(S,'NOMBRE',0);
             if Nb1 <> 0 then
                begin
                  NewItem.Name := S;
                  optionsMachine.Items.Add (NewItem);
                end;
           except
           end;
         end;
    end;
    ChargerImage.InitialDir := (FIniSettings.ReadString('IMAGES','Load',ChargerImage.InitialDir));
    ExporterImage.InitialDir := ExcludeTrailingBackslash (FIniSettings.ReadString('IMAGES','Store',ExporterImage.InitialDir));
    Importation.InitialDir := ExcludeTrailingBackslash (FIniSettings.ReadString('IMPORTER','Load',Importation.InitialDir));
    Exportation.InitialDir := ExcludeTrailingBackslash (FIniSettings.ReadString('IMPORTER','store',Exportation.InitialDir));
  finally
    FIniSettings.Free;
  end;
end;

procedure TMAP.AjouteAnalyseSolClick(Sender: TObject);
const
  strSection ='ANALYSESOL';
{$ifdef AppliHector}
var
  FIniSettings : TIniFile;
  L,S,S1 : string;
  NB : integer;
  i : integer;
  Obj : TCustomCtnObject;
  NewItem: TMenuItem;
{$endif}

begin
{$ifdef AppliHector}
  if not Assigned (ObjTemp) then exit;
  S := '';
  if Sender is TMenuItem then
     S := LeftPart(TMenuItem (Sender).Name,'xxx');

  FIniSettings := TIniFile.Create (IniFileName);
  try
    if AnsiCompareText (S,'mnAjouter') = 0 then
       begin
         if ObjTemp.CountDetail = 0 then
            begin
              MessageErreur ('Pas de d''analyse à ajouter !');
              Exit;
            end;

         with TNomTraitementDlg.Create (self) do
         begin
           if ShowModal = mrOk then
              S := Nomtraitement.Text;
           Free;
         end;
         NB := FIniSettings.ReadInteger(strSection,'NOMBRE',0);
         S1 := ReplaceChStr (S,' ','_')+'_'+IntToStr (NB+1);
         FIniSettings.WriteInteger(S1,'NOMBRE',ObjTemp.CountDetail);
         for i := 1 to ObjTemp.CountDetail do
         begin
           if ObjTemp is TCustCtnHecDna50 then
              begin
                 Obj := ObjTemp.ObjectDetails [i-1];
                 with Obj as TCustCtnHecDna50 do
                 L := '0;'+IntToStr (IdTypeAnalyse)+';'
                      +FloatToStr (Valeur)+';'+IntToStr (IdUnite)+';';
              end;
           FIniSettings.WriteString(S1,intToStr(i),L);
           FIniSettings.WriteString(strSection,IntToStr(NB+1),S);
           FIniSettings.WriteInteger(strSection,'NOMBRE',NB+1);
         end;
         NewItem := TMenuItem.Create(Self);
         try
           NewItem.Caption := S;
           NewItem.OnClick := AjouteAnalyseSolClick;
           NewItem.Name := S1;
           AnalyseSol.Items.Add(NewItem);
         except
         end;
       end
     else
    if AnsiCompareText (S,'mnEnlever') = 0 then
       begin
         with TSupprTraitDlg.Create (self) do
         try
           MenuTmp := AnalyseSol;
           nomSection := strSection;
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
           if OBJTemp is TCustCtnHecdna50 then
              TCustCtnHecdna50(ObjTemp).AjouteAnalyseSolString (L);
         end;
         if Assigned (objTemp.ctnDataset) then
            objTemp.ctnDataset.Refresh;
       end;
  finally
    FIniSettings.Free;
  end;
{$endif}
end;

procedure TMAP.AjouteTraitementClick(Sender: TObject);
const
  strSection ='TRAITEMENTS';
{$ifdef AppliHector}
var
  FIniSettings : TIniFile;
  L,S,S1 : string;
  NB : integer;
  i : integer;
  Obj : TCustCtnHecPro50;
  NewItem: TMenuItem;
{$endif}

begin
{$ifdef AppliHector}
  if not Assigned (ObjTemp) then exit;
  S := '';
  if Sender is TMenuItem then
     S := LeftPart(TMenuItem (Sender).Name,'xxx');
  FIniSettings := TIniFile.Create (IniFileName);
  try
    if AnsiCompareText (S,'mnAjouter') = 0 then
       begin
         if ObjTemp.CountDetail = 0 then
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
         NB := FIniSettings.ReadInteger(strSection,'NOMBRE',0);
         S1 := ReplaceChStr (S,' ','_')+'_'+IntToStr (NB+1);
         FIniSettings.WriteInteger(S1,'NOMBRE',ObjTemp.CountDetail);
         for i := 1 to ObjTemp.CountDetail do
         begin
           if ObjTemp is TCustCtnHecPro50 then
              begin
                 Obj := ObjTemp.ObjectDetails [i-1] as TCustCtnHecPro50;
                 L := '0;'+IntToStr (Obj.IdTypeProduit)+';'+IntToStr(Obj.IdProduit)+';'
                      +FloatToStr (Obj.Dose)+';'+IntToStr (Obj.IdUnite)+';';
              end;
           FIniSettings.WriteString(S1,intToStr(i),L);
           FIniSettings.WriteString(strSection,IntToStr(NB+1),S);
           FIniSettings.WriteInteger(strSection,'NOMBRE',NB+1);
         end;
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
    if AnsiCompareText (S,'mnEnlever') = 0 then
       begin
         with TSupprTraitDlg.Create (self) do
         try
           MenuTmp := Traitements;
           nomSection := strSection;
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
           if OBJTemp is TCustCtnHecPro50 then
              TCustCtnHecPro50(ObjTemp).AjouteTraitementString (L);
         end;
         if Assigned (objTemp.ctnDataset) then
            objTemp.ctnDataset.Refresh;
       end;
  finally
    FIniSettings.Free;
  end;
{$endif}
end;

procedure TMAP.AjouteOptionsMachineClick(Sender: TObject);
const
  strSection ='OPTIONSMACHINE';
{$ifdef AppliHector}

var
  FIniSettings : TIniFile;
  L,S,S1 : string;
  NB : integer;
  i : integer;
  Obj : TCustCtnHECDUT50;
  NewItem: TMenuItem;
{$endif}

begin
{$ifdef AppliHector}
  if not Assigned (ObjTemp) then exit;
  S := '';
  if Sender is TMenuItem then
     S := LeftPart(TMenuItem (Sender).Name,'xxx');
  FIniSettings := TIniFile.Create (IniFileName);
  try
    if AnsiCompareText (S,'mnAjouter') = 0 then
       begin
         if ObjTemp.CountDetail = 0 then
            begin
              MessageErreur ('Pas d''options à ajouter !');
              Exit;
            end;

         with TNomTraitementDlg.Create (self) do
         begin
           if ShowModal = mrOk then
              S := Nomtraitement.Text;
           Free;
         end;
         NB := FIniSettings.ReadInteger(strSection,'NOMBRE',0);
         S1 := ReplaceChStr (S,' ','_')+'_'+IntToStr (NB+1);
         FIniSettings.WriteInteger(S1,'NOMBRE',ObjTemp.CountDetail);
         for i := 1 to ObjTemp.CountDetail do
         begin
           if ObjTemp is TCustCtnHECDUT50 then
              begin
                 Obj := ObjTemp.ObjectDetails [i-1] as TCustCtnHECDUT50;
                 L := '0;'+IntToStr (Obj.IDOPTIONMACHINE)+';'+IntToStr(Obj.IDOPTION)+';'
                      +FloatToStr (Obj.Valeur)+';'+IntToStr (Integer(Obj.valide))+';';
              end;
           FIniSettings.WriteString(S1,intToStr(i),L);
           FIniSettings.WriteString(strSection,IntToStr(NB+1),S);
           FIniSettings.WriteInteger(strSection,'NOMBRE',NB+1);
         end;
         NewItem := TMenuItem.Create(Self);
         try
           NewItem.Caption := S;
           NewItem.OnClick := AjouteOptionsMachineClick;
           NewItem.Name := S1;
           Traitements.Items.Add (NewItem);
         except
         end;
       end
     else
    if AnsiCompareText (S,'mnEnlever') = 0 then
       begin
         with TSupprTraitDlg.Create (self) do
         try
           MenuTmp := optionsMachine;
           nomSection := strSection;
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
           if OBJTemp is TCustCtnHECDUT50 then
              TCustCtnHecDUT50(ObjTemp).AjouteOptionsMachineString (L);
         end;
         if Assigned (objTemp.ctnDataset) then
            objTemp.ctnDataset.Refresh;
       end;
  finally
    FIniSettings.Free;
  end;
{$endif}
end;

procedure TMAP.DataModuleDestroy(Sender: TObject);
var
  FIniSettings : TIniFile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    if ChargerImage.Filename <> '' then
       FIniSettings.WriteString('IMAGES','Load',ExtractFilePath(ChargerImage.Filename));
    if ExporterImage.Filename <> '' then
       FIniSettings.WriteString('IMAGES','Store',ExtractFilePath(ExporterImage.Filename));
    if Importation.Filename <> '' then
       FIniSettings.WriteString('IMPORTER','Load',ExtractFilePath(Importation.FileName));
    if Exportation.Filename <> '' then
       FIniSettings.WriteString('IMPORTER','store',ExtractFilePath(Exportation.FileName));
  finally
    FIniSettings.Free;
  end;
end;

end.
