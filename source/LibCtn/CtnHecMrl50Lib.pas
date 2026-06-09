{ 17/01/2011 23:07:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:54:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecMrl50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMRL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FHorizon : AnsiString;
    FProf : word;
    FDenApp : Double;
    FPoidsHum : Double;
    FPoidsSec : Double;
    FHumidite : Double;
    FNNO3 : Double;
    FNNH4 : Double;
    FUtile : Boolean;
    FCoefUtile : Double;
    FDebutHorizon : word;
    FFinHorizon : word;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property Horizon : AnsiString read FHorizon write FHorizon;
    Property Prof : word read FProf write FProf;
    Property DenApp : Double read FDenApp write FDenApp;
    Property PoidsHum : Double read FPoidsHum write FPoidsHum;
    Property PoidsSec : Double read FPoidsSec write FPoidsSec;
    Property Humidite : Double read FHumidite write FHumidite;
    Property NNO3 : Double read FNNO3 write FNNO3;
    Property NNH4 : Double read FNNH4 write FNNH4;
    Property Utile : Boolean read FUtile write FUtile;
    Property CoefUtile : Double read FCoefUtile write FCoefUtile;
    Property DebutHorizon : word read FDebutHorizon write FDebutHorizon;
    Property FinHorizon : word read FFinHorizon write FFinHorizon;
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
    Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : word read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _05_Horizon : AnsiString read FHorizon write FHorizon;
    Property _06_Prof : word read FProf write FProf;
    Property _07_DenApp : Double read FDenApp write FDenApp;
    Property _08_PoidsHum : Double read FPoidsHum write FPoidsHum;
    Property _09_PoidsSec : Double read FPoidsSec write FPoidsSec;
    Property _10_Humidite : Double read FHumidite write FHumidite;
    Property _11_NNO3 : Double read FNNO3 write FNNO3;
    Property _12_NNH4 : Double read FNNH4 write FNNH4;
    Property _13_Utile : Boolean read FUtile write FUtile;
    Property _14_CoefUtile : Double read FCoefUtile write FCoefUtile;
    Property _15_DebutHorizon : word read FDebutHorizon write FDebutHorizon;
    Property _16_FinHorizon : word read FFinHorizon write FFinHorizon;
   Public
    PRocedure DoReport(Report:TComponent);Override;
  end;


  (* Classe composant *)
type
  TCtnHECMRL50 = class(TCustCtnHECMRL50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

  TCtnHECHYD50 = class(TCtnHECMRL50)
  Public
    Procedure DoReport(Report:TComponent);Override;
    class procedure SetupFieldsProperties; override;
  end;

procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools;


constructor TCustCtnHECMRL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  KeyFieldCount:=3;
end;

class procedure TCustCtnHECMRL50.SetupFieldsProperties;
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdOrdre) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Horizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Prof') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Profondeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DenApp') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Den App';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PoidsHum') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Poids Hum';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PoidsSec') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Poids sec';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Humidite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NNO3') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'NNO3';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NNH4') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'NNH4';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Utile') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('CoefUtile') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Coeff. Utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DebutHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Debut Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('FinHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Fin Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECMRL50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  Ctn : TCustCtnHecMRL50;

begin
  Idobj := Owner.CreateNewIdObject(nil);
  if Owner.Count > 0 then
     begin
       Ctn := Owner.ObjectItems [Owner.Count-1] as TCustCtnHecMRL50;
       DenApp := Ctn.DenApp;
       Coefutile := 1;
       Utile := true;
       DebutHorizon := Ctn.FinHorizon;
       FinHorizon := DebutHorizon + Ctn.Prof;
       Horizon := IntToStr (DebutHorizon)+'-'+IntToStr (FinHorizon);
       Prof :=Ctn.Prof;
       PoidsHum := Ctn.PoidsHum;
     end
   else
     begin
       DenApp := 1.5;
       Coefutile := 1;
       Utile := true;
       DebutHorizon := 0;
       FinHorizon := 30;
       Horizon := '0 - 30';
       Prof :=30;
       PoidsHum := 50;
     end;
end;

procedure TCustCtnHECMRL50.DoReport(Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    if Utile then
       Ecrit (
       Pad (Horizon,8) + TAB+
(*
       ValeurForm (0,DebutHorizon)+'-'+Valeurform (0,FinHorizon)+TAB+
*)
                 ValeurForm (2,CoefUtile)+TAB+
                 ValeurForm (2,PoidsHum)+TAB+
                 ValeurForm (2,PoidsSec)+TAB+
                 ValeurForm (2,Humidite)+TAB+
                 Valeurform (2,NNO3)+TAB+
                 Valeurform (2,NNH4)+TAB+
                 Valeurform (2,(NNO3+NNH4)));
  end;
{$endif}
end;

function TCtnHECMRL50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECMRL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECMRL50;
end;

class procedure TCtnHECHYD50.SetupFieldsProperties;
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Horizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Prof') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Profondeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DenApp') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Den App';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PoidsHum') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Poids Hum';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PoidsSec') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Poids sec';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Humidite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NNO3') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'NNO3';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NNH4') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'NNH4';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Utile') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('CoefUtile') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Coeff. Utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DebutHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Debut Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('FinHorizon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Fin Horizon';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCtnHECHYD50.DoReport(Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif UseWpTools}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (
       ValeurForm (0,DebutHorizon)+'-'+Valeurform (0,FinHorizon)+TAB+
                  ValeurForm (2,CoefUtile)+TAB+
(*
                  ValeurForm (2,PoidsHum)+TAB+
                  ValeurForm (2,PoidsSec)+TAB+
*)
                  ValeurForm (2,Humidite)
(*
                  Valeurform (2,NNO3)+TAB+
                  Valeurform (2,NNH4)+TAB+
                  Valeurform (2,(NNO3+NNH4))
*)
                  );
  end;
{$endif}
end;


function TCtnHECMRL50.GetTablename: String;
begin
   Result:='HECMRL50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECMRL50,TCtnHECHYD50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECMRL50,TCtnHECMRL50,TCtnHECHYD50]);
  except
  end;

//  RegisterInformationForm (IdInfoMesureReliquat,nil,tfGrand,'',TCtnHecMRL50);
finalization
//  UnRegisterInformationForm (IdInfoMesureReliquat);
end.
