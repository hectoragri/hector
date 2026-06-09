{ 13/01/2015 08:49:34 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 13/01/2015 00:25:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 13/01/2015 00:07:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 19/01/2012 21:06:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 17/01/2011 20:58:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 02/04/2007 17:38:54 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2004 18:53:16 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 19/03/2004 15:06:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecAME50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
{$ifndef HectorLib}
  Forms, Dialogs,
{$endif}
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECAME50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
		FIdObjLoc : LongInt;
		FIdObj : Longint;
		FIdRecord : LongInt;
		FIdOrdre : LongInt;
		FIdTypeAmendement : LongInt;
		FIdEngrais : LongInt;
    FTypeEngrais : AnsiString;
    FQuantite : Double;
		FIdUnite : LongInt;
		FDateApport : TDate;
		FSurface : Double;
		FIdUniteSurface : LongInt;
		Procedure SetIdentObj(Value : AnsiString);
  protected
		procedure SetCreateCtnNodes (Value : boolean); override;
		class function GetCtnClassID : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
		Property IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
		Property IdObj : LongInt read FIdObj write FIdObj;
		Property IdRecord : LongInt read FIdRecord write FIdRecord;
    Property IdOrdre : LongInt read FIdOrdre write FIdOrdre;
    Property IdTypeAmendement : LongInt read FIdTypeAmendement write FIdTypeAmendement;
    Property IdEngrais : LongInt read FIdEngrais write FIdEngrais;
    Property TypeEngrais : AnsiString read FTypeEngrais write FTypeEngrais;
    Property Quantite : Double read FQuantite write FQuantite;
    Property IdUnite : LongInt read FIdUnite write FIdUnite;
		Property DateApport : TDate read FDateApport write FDateApport;
		Property Surface : Double read FSurface write FSurface;
		Property IdUniteSurface : LongInt read FIdUniteSurface write FIdUniteSurface;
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
    Property _01_IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : LongInt read FIdObj write FIdObj;
    Property _03_IdRecord : LongInt read FIdRecord write FIdRecord;
    Property _04_IdOrdre : LongInt read FIdOrdre write FIdOrdre;
    Property _05_IdTypeAmendement : LongInt read FIdTypeAmendement write FIdTypeAmendement;
    Property _06_IdEngrais : LongInt read FIdEngrais write FIdEngrais;
    Property _07_TypeEngrais : AnsiString read FTypeEngrais write FTypeEngrais;
    Property _08_Quantite : Double read FQuantite write FQuantite;
		Property _09_IdUnite : LongInt read FIdUnite write FIdUnite;
		Property _10_DateApport : TDate read FDateApport write FDateApport;
		Property _11_Surface : Double read FSurface write FSurface;
		Property _12_IduniteSurface : LongInt read FIdUniteSurface write FIdUniteSurface;
   public
    Procedure Doreport(Report:TComponent);Override;
    procedure Store; override;
    procedure Suppress; override;
  end;


  (* Classe composant *)
type
  TCtnHECAME50 = class(TCustCtnHECAME50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,Constantes,
  CtnSysTools,CtnHecLoc50Lib,CtnHecEng50Lib,CtnHecCal50Lib;

constructor TCustCtnHECAME50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  SQLOrderByStatement := 'DATEAPPORT DESC';
  KeyFieldCount:=3;
end;

procedure TCustCtnHECAME50.setIdentObj(Value: AnsiString);
begin
	If Value <> FIdentObj then Modified:=True;
	FIdentObj:=Value;
end;

procedure TCustCtnHecAME50.SetCreateCtnNodes (value : boolean);
var
  Obj : TCustomCtnObject;

begin
  if Value then
     begin
       Obj := InsertNode (TCtnHecEng50.Create (self));
       Obj.LinkFieldByName := false;
       Obj.CreateCtnLink := true;
       Obj.CreateDataset := true;
//       InsertNode (TCtnHecEng50.CreateDataset (self)).CreateCtnLink := true;
     end;
end;


class procedure TCustCtnHECAME50.SetupFieldsProperties;
begin
	 with FieldInfoByName ('IdTypeAmendement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Type Amendement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeAmendement;
     ChildLinkDictionary := 'IdEngrais';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEngrais') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Engrais';
     EditMask := '';
     Visible := true;
     Dictionary := diDicEngraisChimique;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TypeEngrais') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description Engrais';
     EditMask := '';
     Visible := false;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('Quantite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Quantité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
	 with FieldInfoByName ('IdUnite') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 10;
		 DisplayLabel := 'Unité';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicUniteMesure;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
   with FieldInfoByName ('DateApport') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 13;
     DisplayLabel := 'Date Apport';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
	 end;
	 with FieldInfoByName ('Surface') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 10;
		 DisplayLabel := 'Unité';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
	 with FieldInfoByName ('IdUniteSurface') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 10;
		 DisplayLabel := 'Unité de surface';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicUniteMesure;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
end;

procedure TCustCtnHECAME50.Store;
var
  storeCal : Boolean;

begin
  storeCal := Modified;
  inherited Store;
  if storeCal then
     AddDateCalendrier (IdentObj,IdFertilisation,idBetteraveSucriere,IDInfoAmendement,
                          idSourceLOC,self.IdRecord,
                          DateApport,DateApport,
                          AttributeByName('idtypeamendement').AsDictioItem+' '+AttributeByName('idEngrais').AsDictioItem);
end;

procedure TCustCtnHECAME50.Suppress;
begin
  SuppressDateCalendrier (IdentObj,IdFertilisation,idBetteraveSucriere,IDInfoAmendement,idSourceLOC,self.IdRecord);
  inherited suppress;
end;

procedure TCustCtnHECAME50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject (nil);
end;

procedure TCustCtnHECAME50.DoReport(Report:TComponent);
begin
  if not LoadResult then exit;
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (AttributeByName ('IdEngrais').AsDictioItem+TAB+
                 ValeurForm (2,Quantite)+TAB+
                 AttributeByName ('idunite').AsDictioItem+tab+
                 DateToDateString ('dd/mm:yyyy',DateApport));
  end;
{$endif}
end;

class function TCustCtnHECAME50.GetCtnClassID: string;
begin
  Result := '{5503B2EA-C8AD-43B2-A879-B9637AA95191}';
end;

function TCtnHECAME50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECAME50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECAME50;
end;

function TCtnHECAME50.GetTableName: String;
begin
  Result:='HECAME50';
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECAME50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECAME50,TCtnHECAME50]);
//    RegisterInformationClass ([TCtnHECame50]);
  except
  end;

//  RegisterInformationForm (IDInfoAmendement,nil,tfGrand,'',TCtnHecAME50);
finalization
  UnRegisterInformationForm (IDInfoAmendement);
end.
