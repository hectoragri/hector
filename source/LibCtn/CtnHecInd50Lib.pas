{ 03/01/2014 21:25:24 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/12/2011 00:18:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:08 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:22:10 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/07/2003 13:24:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
unit CtnHecInd50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecInd50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FSurfSem : Double;
    FSurfNSem : Double;
    FIndemTotal : Double;
    FIndemProp : Double;
    FIndemPaye : Double;
    FNbParc : Double;
    FNbEchant : Double;
    FIdModeRecolte : longint;
    FIdModeReception : longint;
    FIdTypeReception : longint;
    FGroupe : Boolean;
    FNumCheque : Double;
    FDateCheque : TDate;
    FIdLaboratoire : longint;
    FEuro : boolean;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetIndemTotal(Value:double);
    procedure SetEuro(Value:boolean);
  protected
    class function GetCtnClassID : string; override;
    procedure InitDefaultValues; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   Property IdentObj : AnsiString read FIdentObj write setIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property SurfSem : Double read FSurfSem write FSurfSem;
   Property SurfNSem : Double read FSurfNSem write FSurfNSem;
   Property IndemTotal : Double read FIndemTotal write SetIndemTotal;
   Property IndemProp : Double read FIndemProp write FIndemProp;
   Property IndemPaye : Double read FIndemPaye write FIndemPaye;
   Property NbParc : Double read FNbParc write FNbParc;
   Property NbEchant : Double read FNbEchant write FNbEchant;
   Property IdModeRecolte : longint read FIdModeRecolte write FIdModeRecolte;
   Property IdModeReception : longint read FIdModeReception write FIdModeReception;
   Property IdTypeReception : longint read FIdTypeReception write FIdTypeReception;
   Property IdLaboratoire : longint read FIdLaboratoire write FIdLaboratoire;
   Property Euro : boolean read FEuro write FEuro;
   Property Groupe : boolean read FGroupe write FGroupe;
   Property NumCheque : Double read FNumCheque write FNumCheque;
   Property DateCheque : TDate read FDateCheque write FDateCheque;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   property CtnMasterSource;
   Property _01_IdentObj : AnsiString read FIdentObj write setIdentObj;
   Property _02_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _03_IdRecord : longint read FIdRecord write FIdRecord;
   Property _04_SurfSem : Double read FSurfSem write FSurfSem;
   Property _05_SurfNSem : Double read FSurfNSem write FSurfNSem;
   Property _06_IndemTotal : Double read FIndemTotal write SetIndemTotal;
   Property _07_IndemProp : Double read FIndemProp write FIndemProp;
   Property _08_IndemPaye : Double read FIndemPaye write FIndemPaye;
   Property _09_NbParc : Double read FNbParc write FNbParc;
   Property _10_NbEchant : Double read FNbEchant write FNbEchant;
   Property _11_IdModeRecolte : longint read FIdModeRecolte write FIdModeRecolte;
   Property _12_IdModeReception : longint read FIdModeReception write FIdModeReception;
   Property _13_Groupe : Boolean read FGroupe write FGroupe;
   Property _14_IdTypeReception : longint read FIdTypeReception write FIdTypeReception;
   Property _18_IdLaboratoire : longint read FIdLaboratoire write FIdLaboratoire;
   Property _19_Euro : boolean read FEuro write FEuro;
//   Property _NumCheque : Double read FNumCheque write FNumCheque;
//   Property _DateCheque : TDate read FDateCheque write FDateCheque;
  public
    procedure DoReport (Report:TComponent); override;
    procedure CalculTotal;
  end;

  (* Classe composant *)
type
  TCtnHECIND50 = class(TCustCtnHECIND50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase: String; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    procedure Store; override;
  published
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
  end;

procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,
{$ifdef usewptools}
  WprteDefs,
{$endif}
  CtnSysTools,
  CtnHecLoc50lib,CtnHecOpe50Lib;

constructor TCustCtnHECIND50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

procedure TCustCtnHecInd50.InitDefaultValues;
begin
  FEuro := true;
end;


procedure TCustCtnHecInd50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHecInd50.SetIndemTotal(Value: double);
begin
  if FIndemTotal <> value then Modified := true;
  FIndemTotal := value;
end;

procedure TCustCtnHecInd50.SetEuro(Value: boolean);
begin
  if FEuro <> value then Modified := true;
  FEuro := value;
end;

procedure TCustCtnHecInd50.CalculTotal;
var
  i : integer;
  Tot : double;

begin
  Tot := 0;
  for i := 0 to CountElement -1 do
  begin
    Tot := Tot + TCustCtnHecOpe50(ObjectItems [i]).Total;
  end;
  IndemTotal := Tot;
end;

class procedure TCustCtnHecInd50.SetupFieldsProperties;
begin
   with FieldInfoByName ('SurfSem') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Surface semée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SurfNSem') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Surface non semée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IndemTotal') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Indemnité totale';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IndemProp') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Indemnité Proposée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IndemPaye') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Indemnité Payée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NbParc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre Parcelles';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NbEchant') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre échantillons';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdModeRecolte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Mode de récolte';
     EditMask := '';
     Visible := true;
     Dictionary := diDicModeRecolte;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdModeReception') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Mode de Réception';
     EditMask := '';
     Visible := true;
     Dictionary := diDicModeReception;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeReception') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de Réception';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeReceptionEssai;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdLaboratoire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Laboratoire d''analyse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLaboratoire;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Groupe') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Plate forme';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('Euro') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Euro';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('NumCheque') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Numéro Chèque';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateCheque') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date Chèque';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECIND50.DoReport (Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
  S : AnsiString;
{$endif}

begin
  if not LoaDresult then exit;
  if CtnMasterSource is TCustCtnHecLoc50 then
  CtnMasterSource.DoReport (Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit ('Indemnités ');
    EcritBordure (80);

    Tabulation :=TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (8,TkLeft);
      InsertTab (9,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Surface occupée par l''essai (m2)'+Tab+ Valeurform (0,SurfSem)+Tab+'m2');
    Ecrit ('Surface non semée (m2)'+Tab+ValeurForm (0,SurfNSem)+Tab+'m2');
    Ecrit ('Nombre de parcelles'+Tab+ValeurForm (0,NbParc));
    Ecrit ('Nombre d''échantillons'+Tab+ValeurForm (0,NbEchant));
    Ecrit ('Mode de récolte'+Tab+IdToLibelle (IDDic[DiDicModeRecolte],IdModeRecolte,Self.AliasDatabase));
    Ecrit ('Mode de réception'+Tab+IdToLibelle (IDDic[DiDicModeReception],IdModeReception,Self.AliasDatabase));
    Ecrit ('Laboratoire d''analyse'+Tab+IdToLibelle (IDDic[DiDicLaboratoire],IdLaboratoire,Self.AliasDatabase));
    Ecrit ('Euro'+Tab+StrOuiNon[Euro]);
    SAUTLIGNE;

    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (3.5,TkLeft);
      InsertTab (7.5,TkLeft);
      InsertTab (12,TkCenter);
      InsertTab (13.5,TkCenter);
      InsertTab (15,TkCenter);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Operation'+Tab+'Type dépense'+Tab+'Description'+Tab+'Quantité'+Tab+'Tarif'+Tab+'Total');
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (3.5,TkLeft);
      InsertTab (7.5,TkLeft);
      InsertTab (12,TkDecimal);
      InsertTab (13.5,TkDecimal);
      InsertTab (15,TkDecimal);
    end;
    EcritTabulation (Tabulation);
    if Assigned (CtnList) then
       CtnList.DoReport (Report);
    SAUTLIGNE;
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (15,TkDecimal);
      InsertTab (15.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    if Euro then
       s := 'Euros'
      else
       s := 'Francs';
    Ecrit ('Total des dépenses'+Tab+ValeurForm (0,IndemTotal)+Tab+S);

    SAUTLIGNE;

    Ecrit ('Indemnité proposée'+Tab+ValeurForm (0,IndemProp)+Tab+S);

    Ecrit ('Indemnité payée'+Tab+ValeurForm (0,IndemPaye)+Tab+S);

   (* if Texte <> 0 then
       begin
         Ecrit ('');
         Ecrit (' Commentaires indemnité ');
         EcritBordure (65);
         EcritTexteHandle (@Texte,@Attribut);
         Ecrit ('');
       end;  *)

   ClearTabulation;

    EcritBordure (80);
    SAUTLIGNE;
    SAUTLIGNE;
  end;
{$endif}
end;

class function TCustCtnHecInd50.GetCtnClassID: string;
begin
  Result := '{F5A4B5DD-3DE5-463D-9002-2C277538D791}';
end;

function TCtnHECIND50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIND50;
end;

procedure TCtnHecIND50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecOpe50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCtnHECIND50.Store;
begin
  CalculTotal;
  inherited Store;
end;

function TCtnHECIND50.GetTableName: String;
begin
   Result:='HECIND50';
end;

function TCtnHECIND50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure Register;
begin
  RegisterComponents(StHeObject,[TCtnHecInd50]);
end;


Initialization
  RegisterClasses([TCustCtnHecInd50,TCtnHecInd50]);

  RegisterInformationForm (IDInfoIndemnites,nil,tfGrand,'',TCtnHECInd50);
finalization
  UnRegisterInformationForm (IDInfoIndemnites);
end.
