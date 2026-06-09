{ 20/12/2011 00:04:56 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 17:02:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 17/01/2011 23:06:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 22/03/2007 19:00:45 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 17/05/2006 14:22:54 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 03/08/2004 16:22:06 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 30/01/2004 18:24:22 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDrl50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,informations,
  CtnHecAna50Lib,CtnHecMrl50Lib,CtnHecErl50Lib,CtnHecRel50Lib,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCtnHECDRL50 = class;
  TMasterCtnHECDRL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value:AnsiString);
  protected
    procedure SetCreateCtnNodes (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  public
    procedure DoReport(Report:TComponent); Override;
    procedure DoReportInterpretation (Report:TComponent);
    function GetMesureReliquat : TCtnHecDrl50;
    function GetInfoReliquat : TCtnHecErl50;
    function GetSyntheseReliquat : TCtnHecRel50;
  end;

  TCustCtnHECDRL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FVL0 : Double;
    FDenApp : Double;
    FPoidsEchant : Double;
    FSaisieMgParL : Boolean;
    Procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property VL0 : Double read FVL0 write FVL0;
    Property DenApp : Double read FDenApp write FDenApp;
    Property PoidsEchant : Double read FPoidsEchant write FPoidsEchant;
    Property SaisieMgParL : Boolean read FSaisieMgParL write FSaisieMgParL;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_VL0 : Double read FVL0 write FVL0;
    Property _04_DenApp : Double read FDenApp write FDenApp;
    Property _05_PoidsEchant : Double read FPoidsEchant write FPoidsEchant;
    Property _06_SaisieMgParL2 : boolean read FSaisieMgParL write FSaisieMgParL;
  Public
    procedure DoReport(Report:TComponent); Override;
    function InfoAnalyse : TCustCtnHecAna50;
  end;


  (* Classe composant *)
  TCtnHECDRL50 = class(TCustCtnHECDRL50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
    procedure SetCreateCtnNodes (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;



procedure Register;

implementation

uses
  ControlTools,CtnConsts,IniFiles,CtnDbTools,IDDictios,Dictios,Constantes,CtnSysTools,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
{$ifndef hectorlib}
  OleServer,WordImpl,Word12_tlb,
{$endif}
  CtnHecLoc50Lib,CtnHecTbr50Lib,CtnHecExp50Lib,CtnHecPar50Lib;

constructor TMasterCtnHECDRL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECDRL50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECDRL50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
   end;
end;

procedure TMasterCtnHecDrl50.SetCreateCtnNodes (value : boolean);
begin
  if Value then
     begin
       InsertNode (TCtnHecDrl50.CreateWithDataset (self)).CreateCtnLink := true;
       InsertNode (TCtnHecErl50.CreateWithDataset (self)).CreateCtnLink := true;
       InsertNode (TCtnHecRel50.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

function TMasterCtnHECDRL50.GetMesureReliquat : TCtnHecDrl50;
begin
  Result := GetNodeByClassName (TCtnHecDrl50.ClassName) as TCtnHecDrl50;
end;

class function TMasterCtnHECDRL50.GetCtnClassID: string;
begin
  Result := '{CA9E10B2-A133-4526-A20E-EEA6B17E24C3}';
end;

function TMasterCtnHECDRL50.GetInfoReliquat : TCtnHecErl50;
begin
  Result := GetNodeByClassName (TCtnHecErl50.ClassName) as TCtnHecErl50;
end;

function TMasterCtnHECDRL50.GetSyntheseReliquat : TCtnHecRel50;
begin
  Result := GetNodeByClassName (TCtnHecRel50.ClassName) as TCtnHecRel50;
end;

const
  CoefNo3EnN = 0.22573;
  CoefNEnNO3 = 4.43;
  CoefNH4EnN = 0.778;
  CoefNEnNH4 = 1.29;


(*
function NmgParLEnkgParHa (NA : real; PR : byte; DA : real; HU : real; PDS : real; VSL : real) : real;
  {-Calcul les unité / ha à partir des mg/l}
var
  Res : real;

begin
  NmgParLEnkgParHa := 0;

  if NA < 0 then NA := 0;

  if PDS = 0 then exit;
  if HU >= 100 then exit;

  Res := NA * PR * DA * 10 * (VSL + PDS * (HU/100)) / (PDS * (100 - HU));

  NmgParLEnkgParHa := Res;
end; {NmgParLEnkgParHa}
*)

function NmgParLEnkgParHa (NA : real; PR : byte; DA : real; HU : real; PDS : real; VSL : real) : real;
  {-Calcul les unité / ha à partir des mg/l}
var
  Res : real;

begin
  Result := 0;

  if NA < 0 then NA := 0;

  if PDS = 0 then exit;
  if HU >= 100 then exit;

  Res := NA * PR * DA * 10 * (VSL + PDS * (HU/100)) / (PDS * (100 - HU));

  Result := Res;
end; {NmgParLEnkgParHa}

procedure TMasterCtnHECDRL50.DoReport (Report:TComponent);
begin
  inherited DoReport (Report);
  DoReportInterpretation (Report);
end;

procedure TMasterCtnHECDRL50.DoReportInterpretation (Report:TComponent);
{$ifndef hectorlib}
var
  Word       : OleVariant;
  WordApp    : TWordObject;
  TABCalc    : TCtnHecTBR50;
  ExperRecd  : TCtnHecExp50Local;
  LocRes     : TCustCtnHecLoc50;
  IPar       : integer;
  Parc       : TCustCtnHecPar50;

  ILIG        : byte;
  R,B,P,M,A1,
  A2,E        : real;
  DoseBilan   : real;
  TypeA1      : AnsiString;
  TypeA2      : AnsiString;

  N1,N2       : real;
  SN1,SN2     : real;
  RU          : real;
  NuParam     : byte;
  NbHor       : integer;
  T1,T2,T3 : AnsiString;
  FIniSettings : TInifile;

  function IsCereale (culture : longint) : boolean;
  begin
    if (culture = 1300021) or
       (Culture = 1300025) or
       (Culture = 1300107) or
       (Culture = 1300022) or
       (Culture = 1300023) or
       (Culture = 1300024) or
       (Culture = 1300026) or
       (Culture = 1300027) then
       isCereale := true
      else isCereale := false;
  end;
{$endif}


begin
//  inherited DoReport (Report);
{$ifndef hectorlib}
{$ifdef UseWpTools}
  WordApp := nil;
  if Report is TWordObject then
//  if Report is TWordApplication then
     begin
       WordApp := Report as TWordObject;
//       WordApp := Report as TWordApplication;
       Report := nil;
     end;

  R := 0;
  B := 0;
  P := 0;
  M := 0;
  A1 := 0;
  A2 := 0;
  E := 0;
  DoseBilan := 0;

  TypeA1 := '';
  TypeA2 := '';

  RU := 0;
  NuParam := 0;

  T1 :='L''apport d''azote à effectuer pour la betterave est de : ';
  T2 := 'L''ITB préconise de ne pas dépasser : ';
  T3 :='Le calcul du bilan préconise un apport pour la betterave de : ';

  FIniSettings := TIniFile.Create(IniFileName);
  try
    T1 := FIniSettings.ReadString('AZOTE','L1',T1);
    T2 := FIniSettings.ReadString('AZOTE','L2',T2);
    T3 := FIniSettings.ReadString('AZOTE','L3',T3);
  finally
    FIniSettings.Free;
  end;

    if not GetMesureReliquat.LoadResult then
       begin
         exit;
       end;

    if not GetInforeliquat.LoadResult then
       begin
         exit;
       end;
(*
  LocRes := PDetailLocalisationMesure (ObjectBuf^.ListeDetailLocalisationMesure^.CreateObject (false));

  LocRecd^.F.IdentObj := '';
  LocRecd^.F.IdInformation := Dictionnaires^.LibelleToID (IDDicTypeInformation,Databuf.FLD102.Selection);
  LocRecd^.F.IdObjLoc := 0;
  if Application^.ExecDialog (new (PCreeLocalisationMesure,init (@Self,LocRecd,Parcelles))) = id_Ok then
     begin
       with LocRecd^,F do
       begin
         Modified := true;
         ObjectBuf^.SetModified;
         SetModified;
         DateCreation := Today;
         SetNewIdObjLoc;
       end;

       ObjectBuf^.FListeObject^.Insert (LocRecd);
*)

  with GetSyntheseReliquat do
  begin
    IdentObj := GetInfoReliquat.IdentObj;
    IdObjLoc := GetInfoReliquat.IdObjLoc;
    DateReliquat := GetMesureReliquat.InfoAnalyse.DateRealisation;
  end;

(*
  IPar := ListeParcelles^.AtCle (Loc^.F.IdentObj);
  if IPar >= 0 then
     Parc := ListeParcelles^.At (IPar)
   else
     Parc := nil;
*)

  Parc := T_CtnHecPar50.CreateWithDataset (self);
  Parc.IdentObjPar := IdentObj;
  Parc.KeyFieldCount := 1;
  Parc.CtnMasterFields := 'IdentObjPar';
  Parc.Load;

  TABCalc := TCtnHecTBR50.CreateWithDataset (self);
  with TABCalc do
  begin
    CreateCtnLink := true;
    IdentObj := 'REFERENC';
    IdObjLoc := 0;
    Load;
  end;

  with TabCalc, Dictionnaires,GetInfoReliquat do
  begin
    {Besoin de la betterave}
    B := ParametreCalculId (0,1);

    {Résidu du précédent}
    if IdPrecedent <> 0 then
       if isCereale (IdPrecedent) then
          begin
            if ResidusEnfouis then
               begin
                 if IdFumureOrganique = 200019 {vinasse} then
                    P := ParametreCalculId (IDDic[diDicCulture],-1301001)
                  else
                    P := ParametreCalculId (IDDic[diDicCulture],-1301000);
               end
             else
               P := ParametreCalculId (IDDic[diDicCulture],-1301001);
          end
        else
          P := ParametreCalculId (IDDic[diDicCulture],IdPrecedent);

    if EngraisVert then
       E := E + ParametreCalculId (0,34);

    if Prairie then
       P := P + ParametreCalculId (0,35);

    {Amendement calcique}
    if IdFumureCalcique <> 0 then
       begin
         if NFumCA <> 0 then
            A2 := QFumCA * NFumCA
          else
            begin
              if AvantHiver (DateFumCA) then
                 A2 := QFumCA * ParametreCalculId (IDDic [diDicAmendementCA],IdFumureCalcique)
               else
                 A2 := QFumCA * ParametreCalculId (idDic [diDicAmendementCA],-IdFumureCalcique);
            end;

        if A2 <> 0 then
            TypeA2 := IdToLibelle (idDic[diDicAmendementCa],IdFumureCalcique,Self.AliasDatabase);
       end;


    {Amendement organique}
    if IdFumureOrganique <> 0 then
       begin
         if NFumORG <> 0 then
            A1 := QFumORG * NFumORG
          else
            begin
              if AvantHiver (DateFumORG) then
                 A1 := QFumORG * ParametreCalculId (idDic[diDicAmendementOrg],IdFumureOrganique)
               else
                 A1 := QFumORG * ParametreCalculId (idDic[diDicAmendementOrg],-IdFumureOrganique);
            end;

         if A1 <> 0 then
            TypeA1 := IdToLibelle (idDic[diDicAmendementOrg],IdFumureOrganique,Self.AliasDatabase);
       end;

    {Minéralisation du sol}
    if Argile * MatOrg (*CaTotal*) <> 0 then
       begin
         if Argile <= 250 then
            begin
              if CaTotal >= ParametreCalculId (0,2) then
                 NuParam := 1
               else
                 begin
                 if (MatOrg < 16) then
                    NuParam := 2
                   else
                 if (MatOrg < 18) and (MatOrg >= 16) then
                    NuParam := 3
                   else
                 if (MatOrg < 21) and (MatOrg >= 18) then
                    NuParam := 4
                   else
                 if (MatOrg < 25) and (MatOrg >= 21) then
                    NuParam := 5
                   else
                 if (MatOrg >= 25) then
                    NuParam := 6
               end;
            end
          else
         if (Argile <= 300) and (Argile > 250) then
            begin
              if (MatOrg < 18) then
                 NuParam := 11
               else
              if (MatOrg < 25) and (MatOrg >= 18) then
                 NuParam := 12
               else
              if (MatOrg >= 25) then
                 NuParam := 13;
            end
          else
         if Argile > 300 then
            begin
              if (MatOrg < 18) then
                 NuParam := 8
               else
              if (MatOrg < 25) and (MatOrg >= 18) then
                 NuParam := 10
               else
              if (MatOrg >= 25) then
                 NuParam := 9;
            end;

         if Irrigation then
            M := ParametreCalculId (-idDic[diDicTypeSol],-NuParam)
          else
            M := ParametreCalculId (-idDic[diDicTypeSol],NuParam);
       end
     else
       begin
         if IdTypeSol <> 0 then
            begin
              if Irrigation then
                 M := ParametreCalculId (idDic[diDicTypeSol],-IdTypeSol)
               else
                 M := ParametreCalculId (idDic[diDicTypeSol],IdTypeSol);
            end;
       end;
  end;

  {Edition du rapport}
  ExperRecd := TCtnHecExp50Local.CreateWithDataset (self);
  ExperRecd.CreateCtnLink := true;
  with ExperRecd do
  begin
    IdentObj := Parc.IdentObjEx;
    if IdentObj <> '' then
       Load;
  end;

  if (Report = nil) then //or (report is TWordObject) then
     begin
       with WordApp do
       begin
         Application.ScreenUpdating := false;
         try
           DebutDocument;
         except
           NouveauDocument ('');
           DebutDocument;
         end;
         InsererSautPage;
         DebutDocument;
       end;
       try
         WordApp.InsererFichier (PathExe+'\AZOTEBIL.DOT');
       except
         WordApp.Application.ScreenUpdating := true;
//         WordApp.Free;
       end;
     end;

   if (Report <> nil) then //and not (Report is TWordObject) then
      with ExperRecd.GetAdresse,Report as TAfficheur do
      begin
        Ecrit ('RESULTATS DE L''ANALYSE - Bulletin No '+GetMesureReliquat.IdentObj+' - '+ExperRecd.IdentObj);
        Ecrit (Trim (Denomination)+' '+Trim (Nom)+' '+Trim (Prenom)+TAB+Trim (ExperRecd.Usine));
        EcritMemo (InfoAdresse.Lines);

        Ecrit ('Téléphone '+Telephone);
        Ecrit ('Télécopie '+Telecopie);
        Ecrit (TAB+CodePostal + ' '+ Trim (Commune));
      end
    else
      if WordApp <> nil then
      with ExperRecd.GetAdresse,WordApp do
      begin
        DebutDocument;
        InsertToSignet ('NoBulletin',GetMesureReliquat.IdentObj+' - '+ExperRecd.IdentObj);
        InsertToSignet ('Sucrerie',ExperRecd.Usine);
        InsertToSignet ('NomSociete',Trim (Denomination)+' '+Trim (Nom)+' '+Trim (Prenom));
        InsertToSignet ('Adresse',InfoAdresse.Lines.Text);
        InsertToSignet ('Codepostal',CodePostal + ' '+ Trim (Commune));
        InsertToSignet ('Telephone',Telephone);
        InsertToSignet ('Telecopie',Telecopie);
      end;
   ExperRecd.Free;

  if Report <> nil then
     with GetMesureReliquat,Report as TAfficheur do
     begin
       Ecrit ('Résultats du dosage d''azote prélevé le '+DateToDateString (FDate,InfoAnalyse.DateRealisation));
       SAUTLIGNE;

       if Parc <> nil then
          begin
            Ecrit ('Parcelle'+TAB+Parc.Nom+TAB+Parc.Annee);
            Ecrit (Parc.Description);
          end;

       SautLigne;

       Ecrit ('Echantillons'+TAB+'Humidité'+TAB+'Reliquats kg/ha'+TAB+TAB+'N Minéral');
       Ecrit ('Horizon'+TAB+'% poids sec'+TAB+'NO3'+TAB+'NH4'+TAB+'kg/ha');

    R := 0;
    SN1 := 0;
    SN2 := 0;


    NbHor := GetMesureReliquat.CountElement;
    for ILIG := 1 to GetMesureReliquat.CountElement do
    with TABCalc,GetMesureReliquat,GetMesureReliquat.ObjectItems[ILIG-1] as TCustCtnHecMrl50 do
    if Utile then
       begin
         if SaisieMgParL then
            N1 := ParametreCalculId (0,4) * NmgParLEnkgParHa (NNO3,Prof,DenApp,((Humidite*PoidsSec)/PoidsHum),PoidsEchant,VL0)
          else
            N1 := NNO3;
         if SaisieMgParL then
            N2 := ParametreCalculId (0,5) * NmgParLEnkgParHa (NNH4,Prof,DenApp,((Humidite*PoidsSec)/PoidsHum),PoidsEchant,VL0)
          else
            N2 := NNH4;

         RU := RU + N1 + N2;

         R := R + CoefUtile * N1 + CoefUtile * N2;

         SN1 := SN1 + CoefUtile * N1;
         SN2 := SN2 + CoefUtile * N2;

         Ecrit (ValeurForm (0,DebutHorizon)+'-'+ValeurForm (0,FinHorizon)+TAB+
                      ValeurForm (2,Humidite)+TAB+
                      ValeurForm (1,CoefUtile * N1)+TAB+
                      ValeurForm (1,CoefUtile * N2)+TAB+
                      ValeurForm (1,CoefUtile * N1+CoefUtile * N2));
         if ILIG <= 4 then
            GetSyntheseReliquat.ReliquatHorizon [ILIG] := Round (CoefUtile * N1+CoefUtile * N2);
       end;

    Ecrit ('Total'+TAB+TAB+Valeurform (1,SN1)
                     +TAB+Valeurform (1, SN2)
                     +TAB+VAleurform (1, (SN1+SN2)));

  {Histogramme reliquat / horizon}
(*
  Ecrit ('');
  Ecrit ('        0      10      20      30      40      50      60      70      80');
  for ILIG := 1 to NbMesureReliquat do
    with TableMesure [ILIG] do
    if Utile then
       begin
         if SaisieMgParL then
            N1 := ParametreCalcul (TABCalc,4) * NmgParLEnkgParHa (NNO3,Prof,DenApp,Humidite,PoidsEchant,VL0)
          else
            N1 := NNO3;
         if SaisieMgParL then
            N2 := ParametreCalcul (TABCalc,5) * NmgParLEnkgParHa (NNH4,Prof,DenApp,Humidite,PoidsEchant,VL0)
          else
            N2 := NNH4;


         write (TpChn,Pad (Code,8) + ' ',
                CharStr  (chr (178),trunc (65 * (CoefUtile * N1) / 80)),
                CharStr  (chr (176),trunc (65 * (CoefUtile * N2) / 80))
               );

         HectorOk := TableAff^.Ecrit (RetourneChn);

       end;
*)


    end
  else
    if WordApp <> nil then
    with GetMesureReliquat,WordApp do
    begin
      InsertToSignet ('DatePrelevement',DateToDateString (FDateLong,InfoAnalyse.DateRealisation));
      if Parc <> nil then
         begin
           InsertToSignet ('Parcelle',Parc.Nom);
           InsertToSignet ('DescriptionParcelle',Parc.Description);
         end;

      R := 0;
      SN1 := 0;
      SN2 := 0;

      EditGoto ('Tableau1');
      NbHor := CountElement;
      for ILIG := 1 to CountElement do
      with TABCalc,GetMesureReliquat,GetMesureReliquat.ObjectItems[ILIG-1] as TCustCtnHecMrl50 do
       if Utile then
          begin
            if SaisieMgParL then
               N1 := ParametreCalculId (0,4)
                    * NmgParLEnkgParHa (NNO3,Prof,DenApp,((Humidite*PoidsSec)/PoidsHum),PoidsEchant,VL0)
             else
               N1 := NNO3;

            if SaisieMgParL then
               N2 := ParametreCalculId (0,5)
                    * NmgParLEnkgParHa (NNH4,Prof,DenApp,((Humidite*PoidsSec)/PoidsHum),PoidsEchant,VL0)
             else
               N2 := NNH4;

            RU := RU + N1 + N2;

            R := R + (CoefUtile * N1) + (CoefUtile * N2);

            SN1 := SN1 + CoefUtile * N1;
            SN2 := SN2 + CoefUtile * N2;

            if ILIG <>1 then
               TableauNextCell (1);
            Insert (ValeurForm (0,DebutHorizon)+'-'+ValeurForm (0,FinHorizon));
            TableauNextCell (2);
            Insert (ValeurForm (0,Humidite));
            TableauNextCell (2);
            Insert (ValeurForm (1,CoefUtile * N1));
            TableauNextCell (2);
            Insert (ValeurForm (1,CoefUtile * N2));
            TableauNextCell (2);
            Insert (ValeurForm (1,(CoefUtile * N1)+(CoefUtile * N2)));
//            if ILIG < NbHor then
//               TableauNextCell (WordApp,1);
            if ILIG <= 4 then
               GetSyntheseReliquat.ReliquatHorizon [ILIG] := Round (CoefUtile * N1+CoefUtile * N2);
          end;

      EditGoto ('TotalTableau1');
      Insert (Valeurform (1,SN1));
      TableauNextCell (2);
      Insert (Valeurform (1,SN2));
      TableauNextCell (2);
      Insert (Valeurform (1,SN1+SN2));
    end;

  {Bilan azote}
  if Report <> nil then
     with TABCalc,Report as TAfficheur do
     begin
       SautLigne;

       Ecrit ('Besoins'+TAB+TAB+'Fournitures');
       Ecrit (TAB+TAB+'Reliquat à la sortie hiver'+TAB+Valeurform (0,R));
       Ecrit ('Azote absorbé par la betterave'+TAB+ValeurForm (0,B)
           +TAB+'Résidu du précédent cultural'+TAB+ValeurForm (0,P));

       if E <> 0 then
          begin
            Ecrit (TAB+TAB+'Effet engrais vert'+TAB+ValeurForm (0,E));
          end;

       Ecrit (TAB+TAB+'Apport par minéralisation'+TAB+Valeurform (0, M));

       if A1 <> 0 then
          Ecrit (TAB+TAB+'Apport organique '+TypeA1+TAB+ValeurForm (0,A1));

       if A2 <> 0 then
          begin
            Ecrit (TAB+TAB+'Apport organique '+TypeA2+TAB+Valeurform (0, A2));
          end;

       Ecrit ('Total des besoins'+TAb+Valeurform (0, B)
           +TAB+' Total des fournitures'+TAB+
           ValeurForm (0,(Round (R)+Round (P)+Round (E)+Round (M)+Round (A1)+Round (A2))));


       SautLigne;

       if (B-(R+P+E+M+A1+A2)) > ParametreCalculId (0,3) then
          begin
            DoseBilan := B -(Round (R)+Round (P)+Round (E)+Round (M)+Round (A1)+Round (A2));
            if (B-(R+P+E+M+A1+A2)) > ParametreCalculId (0,6) then
               Ecrit (T3+ Valeurform (0,DoseBilan)+' kg/ha')
             else
               Ecrit (T1+Valeurform (0,DoseBilan)+' kg/ha');
          end
        else
          if (B-(R+P+E+M+A1+A2)) < ParametreCalculId (0,10) then
             begin
               DoseBilan := 0;
               Ecrit (T1+'   0'+ ' kg/ha');
             end
           else
             begin
               DoseBilan := ParametreCalculId (0,3);
               Ecrit (T1+Valeurform (0,DoseBilan)+' kg/ha');
             end;

       if (B-(R+P+E+M+A1+A2)) > ParametreCalculId (0,6) then
          begin
            DoseBilan := ParametreCalculId (0,6);
            Ecrit (T2+Valeurform (0,DoseBilan)+' kg/ha');
          end;
     end
   else
     if WordApp <> nil then
     with TABCalc,WordApp do
     begin
       InsertToSignet ('Besoin',ValeurForm (0,B));
       InsertToSignet ('TotalBesoin',ValeurForm (0,B));
       InsertToSignet ('Tableau2','Reliquat à la sortie hiver');
       TableauNextCell (1);
       Insert (Valeurform (0,R));
       TableauNextCell (3);
       Insert ('Résidu du précédent cultural');
       TableauNextCell (1);
       Insert (ValeurForm (0,P));

       if E <> 0 then
          begin
            TableauNextCell (3);
            Insert ('Effet engrais vert');
            TableauNextCell (1);
            Insert (ValeurForm (0,E));
          end;

       TableauNextCell (3);
       Insert ('Apport par minéralisation');
       TableauNextCell (1);
       Insert (ValeurForm (0,M));

       if A1 <> 0 then
          begin
            TableauNextCell (3);
            Insert ('Apport organique '+TypeA1);
            TableauNextCell (1);
            Insert (ValeurForm (0,A1));
          end;

       if A2 <> 0 then
          begin
            TableauNextCell (3);
            Insert ('Apport organique '+TypeA2);
            TableauNextCell (1);
            Insert (ValeurForm (0,A2));
          end;

       InsertToSignet ('TotalFourniture',ValeurForm (0,(Round (R)+Round (P)+Round (E)+Round (M)+Round (A1)+Round (A2))));

       if (B-(R+P+E+M+A1+A2)) > ParametreCalculId (0,3) then
          begin
            DoseBilan := (B -(Round (R)+Round (P)+Round (E)+Round (M)+Round (A1)+Round (A2)));
            if (B-(R+P+E+M+A1+A2)) > ParametreCalculId (0,6) then
               InsertToSignet ('Tableau3',T3)
             else
               InsertToSignet ('Tableau3',T1);
            InsertToSignet ('DoseConseillee',Valeurform (0,DoseBilan)+' unités');
          end
        else
          if (B-(R+P+E+M+A1+A2)) < ParametreCalculId (0,10) then
             begin
               DoseBilan := 0;
               InsertToSignet ('Tableau3',T1);
               InsertToSignet ('DoseConseillee','0 unités');
             end
           else
             begin
               DoseBilan := ParametreCalculId (0,3);
               InsertToSignet ('Tableau3',T1);
               InsertToSignet ('DoseConseillee',Valeurform (0,DoseBilan)+' unités');
             end;

       if (B-(R+P+E+M+A1+A2)) > ParametreCalculId (0,6) then
          begin
            InsertToSignet ('ConseilITB',T2+
                   Valeurform (0,ParametreCalculId (0,6))+' unités');
          end;
     end;

  if WordApp <> nil then
     begin
       with WordApp do
       begin
         EditbookMarkDelete ('NoBulletin');
         EditbookMarkDelete ('NomSociete');
         EditbookMarkDelete ('Adresse');
         EditbookMarkDelete ('Codepostal');
         EditbookMarkDelete ('Telephone');
         EditbookMarkDelete ('CodeSucrerie');
         EditbookMarkDelete ('Telecopie');
         EditbookMarkDelete ('Sucrerie');
         EditbookMarkDelete ('DatePrelevement');
         EditbookMarkDelete ('Parcelle');
         EditbookMarkDelete ('DescriptionParcelle');
         EditbookMarkDelete ('Tableau1');
         EditbookMarkDelete ('TotalTableau1');
         EditbookMarkDelete ('Tableau2');
         EditbookMarkDelete ('Besoin');
         EditbookMarkDelete ('TotalBesoin');
         EditbookMarkDelete ('TotalFourniture');
         EditbookMarkDelete ('Tableau3');
         EditbookMarkDelete ('DoseConseillee');
         EditbookMarkDelete ('ConseilITB');
         Application.ScreenUpdating := true;
       end;
     end;

  with GetSyntheseReliquat do
  begin
    NombreHorizon := NbHOr;
    DoseConseillee := Round (DoseBilan);
    Besoin := Round (B);
    ContribMineralisation := Round (M);
    ContribOrganique := Round (A1);
    ContribResidus := Round (P);
    ContribCalcique := Round (A2);
    ContribEngraisVert := Round (E);
    Modified := true;
  end;
  Store;

  TABCalc.Free;
{$endif}
{$endif}
end;


constructor TCustCtnHECDRL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;

  DenApp := 1.5;
  VL0 := 50;
  PoidsEchant := 50;
end;

procedure TCustCtnHECDRL50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECDRL50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('VL0') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Volume Kcl utilisé';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DenApp') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Densité apparente';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PoidsEchant') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Poids de l''échantillon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SaisieMgParL2') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Saisie Mg Par L';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDRL50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECDRL50.InfoAnalyse : TCustCtnHecAna50;
begin
  Result := GetNodeByClassName (TCtnHecAna50.ClassName) as TCtnHecAna50;
end;

procedure TCustCtnHECDRL50.DoReport (Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
  TABCalc     : TCtnHecTBR50;
  ILIG        : byte;
  R,B,P,M,A   : real;
  N1,N2       : real;
  SN1,SN2     : real;
  Ru          : real;
{$endif}


begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    if not (SaisieMgParL=True) then
       begin
         Ecrit ('Résultats mesures reliquats ');
         EcritBordure (80);
         with Infoanalyse do
         begin
           Ecrit ('Date de prélévement'+Tab+DateToDateString (FDate,DateRealisation));
           Ecrit ('Laboratoire'+Tab+IDToLibelle (IDDic[didicLaboratoire],IdLaboratoire,Self.AliasDatabase));
         end;

         SautLigne;

         Tabulation := TTabCollection.Create;
         with Tabulation do
         begin
           InsertTab (4.25,TkLeft);
           InsertTab (8.5,TkLeft);
           InsertTab (12,TkLeft);
         end;
         EcritTabulation (Tabulation);
         Ecrit ('Echantillons'+TAB+'Humidité'+TAB+'Mesures'+TAB+'Total');
         Tabulation := TTabCollection.Create;
         with Tabulation do
         begin
           InsertTab (2.25,TkLeft);
           InsertTab (3.75,TkLeft);
           InsertTab (5.25,TkLeft);
           InsertTab (6.5,TkLeft);
           InsertTab (8.25,TkLeft);
           InsertTab (9.5,TkLeft);
           InsertTab (12,TkLeft);
         end;
         EcritTabulation (Tabulation);
         Ecrit ('Horizon'+TAB+'Coef'+TAB+'Humide'+TAB+'Sec'+TAB+'Humidité'+TAB+'NO3'+TAB+'NH4'+TAB);

         CtnList.DoReport (Report);
         ClearTabulation;
         SautLigne;
       end;

  TABCalc := TCtnHecTBR50.CreateWithDataset (self);
  try
     with TABCalc do
     begin
       CreateCtnLink := true;
       IdentObj := 'REFERENC';
       IdObjLoc := 0;
       Load;
     end;

     R := 0;
     B := 0;
     P := 0;
     M := 0;
     A := 0;
     RU := 0;
     SN1 := 0;
     SN2 := 0;


    Ecrit ('Résultats du dosage d''azote kg/ha ');
    EcritBordure (80);
    with Infoanalyse do
    begin
      Ecrit ('Date de prélévement'+Tab+DateToDateString (FDate,DateRealisation));
      Ecrit ('Laboratoire'+Tab+IDToLibelle (IDDic[diDicLaboratoire],IdLaboratoire,Self.AliasDatabase));
    end;

    SautLigne;
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (3,TkLeft);
      InsertTab (4.25,TkLeft);
      InsertTab (8,TkLeft);
      InsertTab (12,TkLeft);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Echantillons'+TAB+'Humidité'+TAB+'Reliquats kg/ha'+TAB+'N Minéral');
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (3,TkLeft);
      InsertTab (7.5,TkLeft);
      InsertTab (10,TkLeft);
      InsertTab (12.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Horizon'+TAB+'% poids humide'+TAB+'NO3'+TAB+'NH4'+TAB+'kg/ha');
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (3,TkLeft);
      InsertTab (7,TkLeft);
      InsertTab (10,TkLeft);
      InsertTab (12.25,TkLeft);
    end;
    EcritTabulation (Tabulation);

//    with TABCalc do
//    for ILIG := 1 to CountElement do
//    with ObjectItems [ILIG] as TCustCtnHecMrl50 do
    for ILIG := 1 to CountElement do
    with TABCalc,self.ObjectItems[ILIG-1] as TCustCtnHecMrl50 do
    if Utile then
       begin
         if SaisieMgParL then
            N1 := ParametreCalcul (4) * NmgParLEnkgParHa (NNO3,Prof,DenApp,Humidite,PoidsEchant,VL0)
          else
            N1 := NNO3;

         if SaisieMgParL then
            N2 := ParametreCalcul (5) * NmgParLEnkgParHa (NNH4,Prof,DenApp,Humidite,PoidsEchant,VL0)
          else
            N2 := NNH4;

         RU := RU + N1 + N2;

         R := R + CoefUtile * N1 + CoefUtile * N2;

         SN1 := SN1 + CoefUtile * N1;
         SN2 := SN2 + CoefUtile * N2;

         Ecrit (
       Pad (Horizon,8) + TAB+
{
       ValeurForm (0,DebutHorizon)+'-'+Valeurform (0,FinHorizon)+TAB+
}
               ValeurForm (2,Humidite)+TAB+
               ValeurForm (2,(CoefUtile * N1))+TAB+
               Valeurform (2,(CoefUtile * N2))+TAB+
               ValeurForm (2,(CoefUtile * N1+CoefUtile * N2)));
       end;

    Ecrit (' Total '+TAB+TAB
                     + ValeurForm (2,SN1)
                     +TAB+ ValeurForm (2,SN2)+TAB
                     + ValeurForm (2,(SN1+SN2)));

    {Histogramme reliquat / horizon}
{
    EcritSautLigne;
    Ecrit ('        0      10      20      30      40      50      60      70      80');

    with TABCalc^, GetListeDetailMesureReliquat^ do
    for ILIG := 1 to Count do
    with AtN (ILIG)^.F do
    if Utile then
       begin
         if SaisieMgParL then
            N1 := ParametreCalcul (4) * NmgParLEnkgParHa (NNO3,Prof,DenApp,Humidite,PoidsEchant,VL0)
          else
            N1 := NNO3;
         if SaisieMgParL then
            N2 := ParametreCalcul (5) * NmgParLEnkgParHa (NNH4,Prof,DenApp,Humidite,PoidsEchant,VL0)
          else
            N2 := NNH4;


         Ecrit (Pad (Horizon,8) + TAB+
                CharStr  ('=',trunc (65 * (CoefUtile * N1) / 80))+
                CharStr  ('#',trunc (65 * (CoefUtile * N2) / 80))
               );

       end;
}
 //   EcritBordure (80);
    ClearTabulation;
    SautLigne;
  finally
    TABCalc.Free;
  end;
  end;
{$endif}
end;

class function TCustCtnHECDRL50.GetCtnClassID: string;
begin
  Result := '{95365BC0-8E53-420D-B566-060649722EBC}';
end;

function TCtnHECDRL50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDRL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDRL50;
end;

function TCtnHECDRL50.GetTableName: String;
begin
  result:='HECDRL50';
end;

procedure TCtnHecDRL50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecMrl50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCtnHecDrl50.SetCreateCtnNodes (value : boolean);
begin
  if Value then
     begin
       InsertNode (TCtnHecAna50.CreateWithDataset (self));
     end;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECDRL50,TCtnHECDRL50]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHECDRL50,TCustCtnHECDRL50,TCtnHECDRL50]);
  except
  end;

  RegisterInformationForm (IdInfoMesureReliquat,nil,tfGrand,'',TCtnHecDRL50);
finalization
  UnRegisterInformationForm (IdInfoMesureReliquat);
end.


