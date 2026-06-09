{ 26/03/2018 20:32:14 (GMT+2:00) > [sysdba] checked in   }
{$INCLUDE Directives.pas}
unit CtnHecLoc50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  DbCtrls,
  StdCtrls,
  CtnDBCtrls,
  CtnListView,
  ComCtrls,
{$ifndef UseSoapOnly}
  FIBQuery,
{$endif}
  CtnSysTools,
  Messages,
{$else}
  Android.CtnSysTools,
{$endif}
  SysUtils,
  Classes,
  DB,
{$ifndef HectorLib}
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecloc50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdInformation : longint;
    FIdObjLoc : autoInc;//longint;
    FIdRecord : longint;
    FProprietaire : String;
    FDescription : String;
    FIdProprietaire : longint;
    FIdLocalisation : longint;
    FDateCreation : TDate;
    FIdAuteur : longint;
    FIdObjBloc : word;
    FIdObjLigne : word;
    FIdObjColonne : word;
    FIdObjFacteur : word;
    FIdObjNiveau : word;
    FIdObjPlacette : word;
    FIdObjIndividu : word;
    FIdObjOrgane : longint;
    FDateModification : TDate;
    FInternet : boolean;
    FIdTypeAcces : longint;
    fuuidRecord : String;
    fidWebForm : String;
    fLinkedClassname : String;
    FDateRealisation : TDate;
    FValide : Boolean;
    procedure SetIdentObj (value : String);
    procedure setIdinformation (value : longint);
    procedure setIdObjloc (value : longint);
    procedure SetDateModification (value : TDate);
    procedure setIdWebForm (value : String);
    procedure SetValide (value : boolean);
  private
    procedure setDateCreation(const Value: TDate);
    procedure setDescription(const Value: String);
    procedure setIdLocalisation(const Value: longint);
    procedure setIdProprietaire(const Value: longint);
    procedure setProprietaire(const Value: String);
  protected
   	//function GetAsEdiXML2 : AnsiString; override;
    //procedure SetAsEdiXML2 (value : AnsiString); override;
    function GetObjectName : String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdInformation : longint read FIdInformation write setIdInformation;
    Property IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Proprietaire : String read FProprietaire write setProprietaire;
    Property Description : String read FDescription write setDescription;
    Property IdProprietaire : longint read FIdProprietaire write setIdProprietaire;
    Property IdLocalisation : longint read FIdLocalisation write setIdLocalisation;
    Property DateCreation : TDate read FDateCreation write setDateCreation;
    Property DateModification : TDate read FDateModification write SetDateModification;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdObjBloc : word read FIdObjBloc write FIdObjBloc;
    Property IdObjLigne : word read FIdObjLigne write FIdObjLigne;
    Property IdObjColonne : word read FIdObjColonne write FIdObjColonne;
    Property IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property IdObjNiveau : word read FIdObjNiveau write FIdObjNiveau;
    Property IdObjPlacette : word read FIdObjPlacette write FIdObjPlacette;
    Property IdObjIndividu : word read FIdObjIndividu write FIdObjIndividu;
    Property IdObjOrgane : longint read FIdObjOrgane write FIdObjOrgane;
    property Internet : boolean read FInternet write FInternet;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    property IdWebForm : String read fIdWebForm write setIdWebForm;
    property LinkedClassname : String read fLinkedClassName write fLinkedClassName;
    Property Valide : Boolean read FValide write SetValide;
    //property AsEdiXML2 : AnsiString read GetAsEdiXMl2;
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
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdInformation : longint read FIdInformation write setIdInformation;
    Property _02_IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_DateCreation : TDate read FDateCreation write FDateCreation;
    Property _05_DateModification : TDate read FDateModification write SetDateModification;
    Property _06_IdProprietaire : longint read FIdProprietaire write FIdProprietaire;
    Property _07_Proprietaire : String read FProprietaire write FProprietaire;
    Property _08_IdLocalisation : longint read FIdLocalisation write FIdLocalisation;
    Property _09_Description : String read FDescription write FDescription;
    property _10_Internet : boolean read FInternet write FInternet;
    Property _11_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _12_IdObjLigne : word read FIdObjLigne write FIdObjLigne;
    Property _13_IdObjColonne : word read FIdObjColonne write FIdObjColonne;
    Property _14_IdObjBloc : word read FIdObjBloc write FIdObjBloc;
    Property _15_IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property _16_IdObjNiveau : word read FIdObjNiveau write FIdObjNiveau;
    Property _17_IdObjPlacette : word read FIdObjPlacette write FIdObjPlacette;
    Property _18_IdObjIndividu : word read FIdObjIndividu write FIdObjIndividu;
    Property _19_IdObjOrgane : longint read FIdObjOrgane write FIdObjOrgane;
    Property _32_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    property _35_IdWebForm : String read fIdWebForm write setIdWebForm;
    property _40_LinkedClassname : String read fLinkedClassName write fLinkedClassName;
    Property _44_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _45_Valide : Boolean read FValide write SetValide;
  private
    FSelection : TMultiSelRec;
    function CreateObjectInfo (AOwner : TComponent; AClassname : String = '') : TCustomCtnObject;
  public
    property Selection : TMultiSelRec read FSelection write FSelection;
{$ifdef AppliHector}
    procedure MultipleSelect (ListItem : TCtnListView; item : TListItem; shift : TShiftState; checkAccess : boolean);
    procedure RefreshListItems (ListItem : TListView); overload;
    procedure AsListItems (ListItem : TCtnListView);overload;
{$endif}
{$ifndef Android}
{$ifndef HectorLib}
    procedure AsListItems (ListItem :TTreeView; ANode : TTreeNode=nil);overload;
    procedure RefreshListItems (ListItem : TTreeView; ANode : TTreeNode); overload;
{$endif}
{$else}
{$endif}
    function AsListItem : String;
    procedure DoReport (Report : TComponent); override;
    function GetObjectInfo (AOwner : TComponent; AClassname : String = '') : TCustomCtnObject; overload;
    function GetObjectInfo : TCustomCtnObject; overload;
    procedure CreateColumns (AGridColumns : TCollection; ValueReadOnly : boolean);
    function isEqual (Source : TCustCtnHecLoc50) : boolean;
    function GetInfoClassName : String;
    function GetInfoClass : TCtnClass;
  end;


  (* Classe composant *)
type
  TCtnHecloc50 = class(TCustCtnHecloc50)
  private
    { Déclarations privées }
    fSQLLocFilter : String;
    function getSQLLocFilter: string;
    procedure setSQLLocFilter(const Value: string);
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); override;
    function QueryForLocate : boolean; override;
  public
    { Déclarations publiques }
    procedure Suppress; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
    property SQLLocFilter : string read getSQLLocFilter write setSQLLocFilter;
  end;

type
  TInfoCtnHecloc50 = class(TCtnHecloc50)
  private
    fDetailInfoClassName : String;
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
  public
    property DetailInfoClassname : String read fDetailInfoClassname write fDetailInfoClassname;
  end;

//permet de charger un loc et son information associé
type
  TInfoCustCtnHecloc50 = class(TCustCtnHecloc50)
  public
    procedure load; override;
    procedure CopyToTarget (aTarget : TCustCtnHecloc50);
    procedure MoveToTarget (aTarget : TCustCtnHecloc50);
  end;

type
  TInfoObjCtnHecloc50 = class(TInfoCustCtnHecloc50)
  protected
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
  end;

type
  TMasterCtnHecloc50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    procedure SetIdentObj(const Value: String);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
  published
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
  end;

procedure Register;

implementation

uses
  Informations,
  CtnConsts,
{$ifdef AppliHector}
  DbGridsVert,CtnDBTools,
{$endif}
  IDDictios,
{$ifndef android}
{$ifdef usewptools}
  WprteDefs,
{$endif}
  WPToolsInterface,
{$else}

{$endif}
  CtnHecBib50Lib,
  CtnHecpar50Lib,
  CtnHecExp50Lib,
  CtnHecToc50Lib,
  Dictios,
  Constantes;


constructor TCustCtnHecloc50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  NameIdObject := 'IdobjLoc';
  SQLOrderByStatement := ' datecreation desc'; //'DateModification DESC';
  KeyFieldCount := 3;
end;

procedure TCustCtnHECLoc50.SetIdentObj (value : String);
begin
  if not Modified then
     if FIdentObj <> Value then Modified := true;
  FIdentObj := Value;
end;

procedure TCustCtnHecloc50.setIdinformation(value: Integer);
begin
  if FIdInformation <> value then Modified := true;
  FIdInformation := value;
end;

procedure TCustCtnHecloc50.setIdLocalisation(const Value: longint);
begin
  if FIdLocalisation <> value then Modified := true;
  FIdLocalisation := Value;
end;

procedure TCustCtnHecloc50.setIdObjloc(value: Integer);
begin
  if FIdObjloc <> value then Modified := true;
  FIdObjloc := value;
end;

procedure TCustCtnHecloc50.setIdProprietaire(const Value: longint);
begin
  if FIdProprietaire <> value then Modified := true;
  FIdProprietaire := Value;
end;

procedure TCustCtnHecloc50.setIdWebForm(value: String);
begin
  if not Modified then
     if FIdWebForm <> Value then Modified := true;
  FIdWebForm := Value;
end;


procedure TCustCtnHecloc50.setProprietaire(const Value: String);
begin
  if FProprietaire <> value then Modified := true;
  FProprietaire := Value;
end;

procedure TCustCtnHecloc50.SetValide(value: boolean);
begin
  if not Modified then
     if FValide <> Value then Modified := true;
  FValide := Value;
end;

(*
function TCustCtnHecloc50.GetAsEdiXML2: AnsiString;
var
	I:integer;
  anAttr: TAttribute;
begin
	result := '<CtnObject type="'+self.ClassName+'" nbFields="'+IntToStr(Attributes.Count)+'">';
  for I := 0 to Attributes.Count - 1 do
	begin
  	anAttr :=  TAttribute(Attributes.Items[I]);
  	result := result + '<field name="'+anAttr.Name+ '" value="'+anAttr.AsString+'"/>'
  end;
  result := result + '</CtnObject>'
end;


procedure TCustCtnHecloc50.SetAsEdiXML2(value: AnsiString);
begin
  inherited;

end;
*)
procedure TCustCtnHECLoc50.SetDateModification (value : TDate);
begin
  if not Modified then
     if FDateModification <> Value then Modified := true;
  FDateModification := Value;
end;
procedure TCustCtnHecloc50.setDateCreation(const Value: TDate);
begin
  if not Modified then
     if FDateCreation <> Value then Modified := true;
  FDateCreation := Value;
end;


procedure TCustCtnHecloc50.setDescription(const Value: String);
begin
  if FDescription <> Value then Modified := true;
  FDescription := Value;
end;

function TCustCtnHecLoc50.isEqual (Source : TCustCtnHecLoc50) : boolean;
begin
  Result := false;
  if IdentObj <> Source.IdentObj then exit;
  if IdInformation <> Source.IdInformation then exit;
  if IdObjLoc <> Source.IdObjLoc then exit;
  Result := true;
end;

{$ifdef AppliHector}
procedure TCustCtnHecloc50.MultipleSelect(ListItem: TCtnListView; item: TListItem; shift: TShiftState; checkAccess: boolean);
var
  i,j : integer;
  debut : boolean;

begin
  if ListItem.Items.count=0 then exit;

if item = nil then
   item := ListItem.Items[0]
 else
   begin
     if item.Index < ListItem.Items.count-1 then
        item := listItem.Items[item.Index+1];
   end;
  if (ssctrl in Shift) and (ssshift in Shift)then
     begin
       listItem.beginUpdate;
       try
         for i := item.Index to listItem.Items.Count-1 do
         begin
           listitem.Items[i].Checked := not listItem.Items[i].Checked;
         end;
       finally
         listItem.EndUpdate;
       end;
     end
   else
  //shift+click selectionne entre la premiere selection et la derniere
  if (ssshift in Shift) and not (ssctrl in Shift) then
     begin
       debut := false;
       listItem.beginUpdate;
       try
         for i := 0 to Item.Index-1 do
         begin
           if debut then
              begin
                listItem.Items[i].Checked := true;
              end;
           if listItem.Items[i].Checked then
              debut := true;
         end;
       finally
         listItem.EndUpdate;
       end;
     end;
end;

procedure TCustCtnHecloc50.RefreshListItems(ListItem: TListView);
begin

end;
{$endif}


function TCustCtnHecLoc50.CreateObjectInfo (AOwner : TComponent; AClassname:String = '') : TCustomCtnObject;
var
  Reference : TCtnClass;

begin
  Result := nil;
{$ifndef android}
  if AClassName = '' then
     Reference := GetInformationCtnClass (IdInformation)
   else
     Reference := TCtnClass(GetClass (AClassname));

  if Assigned (Reference) then
     Result := Reference.CreateWithDataset(AOwner);
  if result <> nil then
     begin
       result.CreateCtnLink := true;
  	   result.CtnMasterFields := result.CreateCtnMasterFields;
  	   result.LinkFieldbyName := true;
     end;
{$else}
{$endif}
end;

function TCustCtnHecLoc50.GetObjectInfo (AOwner : TComponent; AClassname:String = '') : TCustomCtnObject;
var
  o : TCustomCtnObject;
  Reference : TCtnClass;

begin
  Result := nil;
{$ifndef android}
  if AClassName = '' then
     Reference := GetInformationCtnClass (IdInformation)
   else
     Reference := TCtnClass(GetClass (AClassname));

  if Assigned (Reference) then
     begin
       o := self.CtnObjectByClassName(Reference.ClassName);
       if o = nil then
          begin
            o := CreateObjectInfo(AOwner,Reference.Classname);
            o.CreateNodes(LinkedClassname,true);
          end;
       Result := o;
     end;
{$else}
{$endif}
end;

function TCustCtnHecLoc50.GetObjectInfo : TCustomCtnObject;
begin
  result := getobjectinfo (self);
  insertnode(result);
end;

procedure TCustCtnHecloc50.CreateColumns (AGridColumns : TCollection; ValueReadOnly : boolean);
{$ifdef AppliHector}
var
  ACol : TColumn;
  i : integer;
  S : AnsiString;
{$endif}

begin
{$ifdef AppliHector}
  with AGridColumns as DbGridsVert.TDBGridColumns do
  begin

    BeginUpdate;
    try
      for i := Count-1  downto 0 do
      begin
        ACol := Items [i];
        ACol.Visible := false;
      end;
(*
    with ColByName ('IdentObj') do
    begin
      ReadOnly := true;
      Visible := true;
      Field.ReadOnly := ReadOnly;
    end;
    with ColByName ('IdInformation') do
    begin
      ReadOnly := ValueReadOnly;
      Visible := true;
      Field.ReadOnly := ReadOnly;
    end;
    with ColByName ('IdProprietaire') do
    begin
      ReadOnly := ValueReadOnly;
      Visible := true;
      Field.ReadOnly := ReadOnly;
    end;
    with ColByName ('Proprietaire') do
    begin
      ReadOnly := true;
      Visible := true;
      Field.ReadOnly := ReadOnly;
    end;
    with ColByName ('Description') do
      Visible := true;
    with ColByName ('IdLocalisation') do
      Visible := true;

        case IdLocalisation of
          IdParcelle,
          IdEssai :
            begin
            end;
          IdBloc:
            begin
              with ColByName ('IdObjBloc') do
              begin
                Visible := true;
              end;
            end;
          IdMicroparcelle:
            begin
              with ColByName ('IdObjLigne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjColonne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
            end;
          Idplacette :
            begin
              with ColByName ('IdObjLigne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjColonne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjPlacette') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
            end;
          IDGroupeIndividus,
          IdIndividu:
            begin
              with ColByName ('IdObjLigne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjColonne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjPlacette') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjIndividu') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
            end;
          IdGroupeOrganes,
          IdOrgane:
            begin
              with ColByName ('IdObjLigne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjColonne') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjPlacette') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjIndividu') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjOrgane') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
            end;
          IdFacteur:
            begin
              with ColByName ('IdObjFacteur') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
            end;
          IdNiveau:
            begin
              with ColByName ('IdObjFacteur') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
              with ColByName ('IdObjNiveau') do
              begin
                Visible := true;
                ReadOnly := false;
                Field.ReadOnly := ReadOnly;
              end;
            end;
        end;
*)


    for i := Count-1 downto 0 do
    begin
      ACol := Items [i];
      with ACol do
      begin
        if AnsiCompareText (FieldName,stIdentObj) = 0 then
           begin
             ReadOnly := true;
             Visible := true;
             Field.ReadOnly := ReadOnly;
           end
         else
        if AnsiCompareText (FieldName,stIdInformation) = 0 then
           begin
             ReadOnly := ValueReadOnly;
             Visible := true;
             Field.ReadOnly := ReadOnly;
           end
         else
        if AnsiCompareText (FieldName,'IdProprietaire') = 0 then
           begin
              if (CtnMasterSource is TCustCtnHecPAR50) or
                 (CtnMasterSource is TCustCtnHecEXP50) or
                 (CtnMasterSource is TCustCtnHecTOC50) then
                 begin
                   ReadOnly := true;
                   Visible := true;
                   Field.ReadOnly := ReadOnly;
                 end
               else
                 begin
                   ReadOnly := ValueReadOnly;
                   Visible := true;
                   Field.ReadOnly := ReadOnly;
                 end;
           end
         else
        if AnsiCompareText (FieldName,'datecreation') = 0 then
           begin
             ReadOnly := ValueReadOnly;
             Visible := true;
             Field.ReadOnly := ReadOnly;
           end
         else
        if AnsiCompareText (FieldName,'datemodification') = 0 then
           begin
             ReadOnly := ValueReadOnly;
             Visible := true;
             Field.ReadOnly := ReadOnly;
           end
         else
        if AnsiCompareText (FieldName,'IdAuteur') = 0 then
           begin
             ReadOnly := ValueReadOnly;
             Visible := true;
             Field.ReadOnly := ReadOnly;
           end
         else
        if AnsiCompareText (FieldName,'IdTypeAcces') = 0 then
           begin
             Visible := true;
           end
         else
        if AnsiCompareText (FieldName,'IdAuteur') = 0 then
           begin
             Visible := true;
           end
         else
        if AnsiCompareText (FieldName,'Proprietaire') = 0 then
           begin
             ReadOnly := true;
//             ReadOnly := ValueReadOnly;
             Visible := true;
             Field.ReadOnly := ReadOnly;
           end
         else
        if AnsiCompareText (FieldName,'Description') = 0 then
           begin
             Visible := true;
           end
         else
        if AnsiCompareText (FieldName,'Internet') = 0 then
           begin
             Visible := true;
           end
         else
        if AnsiCompareText (FieldName,'IdLocalisation') = 0 then
           begin
             Visible := true;
//             ReadOnly := true;
//             Visible := true;
//             Field.ReadOnly := ReadOnly;
           end
         else

        case IdLocalisation of
          IdParcelle,
          IdEssai :
            begin
            end;
          IdBloc:
            begin
              if AnsiCompareText (FieldName,'IdObjBloc') = 0 then
                 Visible := true;
            end;
          IdMicroparcelle:
            begin
              if AnsiCompareText (FieldName,'IdObjLigne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjColonne')= 0 then
                 Visible := true;
            end;
          Idplacette :
            begin
              if AnsiCompareText (FieldName,'IdObjLigne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjColonne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjPlacette') = 0 then
                 Visible := true;
            end;
          IDGroupeIndividus,
          IdIndividu:
            begin
              if AnsiCompareText (FieldName,'IdObjLigne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjColonne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjPlacette') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjIndividu') = 0 then
                 Visible := true;
            end;
          IdGroupeOrganes,
          IdOrgane:
            begin
              if AnsiCompareText (FieldName,'IdObjLigne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjColonne') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjPlacette') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjIndividu') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjOrgane') = 0 then
                 Visible := true;
            end;
          IdFacteur:
            begin
              if AnsiCompareText (FieldName,'IdObjFacteur') = 0 then
                 Visible := true;
            end;
          IdNiveau:
            begin
              if AnsiCompareText (FieldName,'IdObjFacteur') = 0 then
                 Visible := true
               else
              if AnsiCompareText (FieldName,'IdObjNiveau') = 0 then
                 Visible := true;
            end;
        end;

      end;
    end;
    for i := Count-1  downto 0 do
    begin
      ACol := Items [i];
      S := ACol.FieldName;
      ACol.FieldName := '';
      ACol.FieldName := S;
    end;

    finally
      EndUpdate;
    end;
  end;
{$endif}
end;

procedure TCtnHecloc50.Suppress;
var
  Ctn : TCustomCtnObject;

begin
  Ctn := CreateObjectInfo (self);
  if Assigned (Ctn) then
     try
       Ctn.CreateDataset := true;
       Ctn.CreateCtnLink := true;
       Ctn.CtnMasterFields := 'IdentObj;IdObjLoc';
       Ctn.FillCtnMasterFields(self,nil);
       Ctn.Load;
       Ctn.Suppress;
     finally
       Ctn.Free;
     end;
  inherited Suppress;
end;

class procedure TCustCtnHecloc50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     DisplayLabel := 'Code interne';
     ReadOnly := true;
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjloc') do
   begin
//     Autoinc := true;
   end;
   with FieldInfoByName ('DateCreation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date création';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DateModification') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date modification';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdProprietaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := False;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Propriétaire mesure';
     EditMask := '';
     Visible := true;
     Dictionary := diDicProprietaireMesure;
     ChildLinkDictionary := stIdInformation;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdInformation) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeInformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
     AutoInc := true;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
     AutoInc := true;
   end;
   with FieldInfoByName ('Proprietaire') do
   begin
     DisplayLabel := 'Nom Propriétaire';
     ReadOnly := true;
     Visible := true;
     Size :=100;
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('Internet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Publié sur internet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('IdLocalisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Localisation mesure';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLocalisationMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdAuteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Auteur';
     EditMask := '';
     Visible := false;
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjBloc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Bloc';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjLigne') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Ligne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjColonne') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Colonne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjFacteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Facteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Niveau';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjPlacette') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Placette';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjIndividu') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Individu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjOrgane') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Organe';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrganesVegetaux;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeAcces') do
   begin
     DisplayLabel := 'Autorisation accès';
     Visible := true;
     Dictionary := diDicTypeAcces;
   end;
   with FieldInfoByName ('Valide') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Information Validée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
end;


procedure TCustCtnHecloc50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  FIdObjLoc := CreateIdCtnObject (self);
end;

function TCustCtnHecLoc50.GetObjectName : String;
begin
  Result := AsListItem;
end;

function TCustCtnHecLoc50.AsListItem : String;
begin
  Result := '';
  if self<>nil then
   begin
     if DateModification >100 then
       Result := Result + DateTimeToStr(DateModification)
     else
       Result := Result + TAB+DateTimeToStr(DateCreation);
     Result:=Result+' - '+Proprietaire;
     Result := Result + ' - '+AttributeByName('idproprietaire').AsDictioItem;
     if Description <> '' then
       Result:=Result+' - '+Description;
   end;

end;


{$ifndef android}
{$ifndef HectorLib}
procedure TCustCtnHecLoc50.RefreshListItems (ListItem : TTreeView; ANode : TTreeNode);

  procedure SetNodetext (ANode : TTreeNode);
  var
    f : TCustomCtnObject;
    i : integer;

  begin
    if ANode.Data <> nil then
       begin
         f := TCustomCtnObject(ANode.Data);
         if not (f is TCtnHecLoc50) then
//         if ANode.text <> TvStrEssaiListeNiveaux then
            ANode.Text := f.ObjectName;
       end;
    for i := 0 to ANode.Count -1 do
      SetNodeText(ANode.Item[i]);
  end;

begin
  ListItem.Items.BeginUpdate;
  try
    SetNodeText (ANode);
  finally
    ListItem.Items.EndUpdate;
  end;
end;

{$ifdef AppliHector}
procedure TCustCtnHecloc50.AsListItems(ListItem: TCtnListView);
var
  i : integer;

  Procedure Ajoute (item : TCustCtnHecLoc50);
  var
    IT,itTemp : TListItem;
    O : word;
    C : AnsiString;
    j : integer;

  begin
    with Dictionnaires,item do
    begin
      O := 0;
      C := '';


      IT := ListItem.Items.Add;
      IT.Caption := C;

(*
      if (c.AttributeByName(stIdInformation).AsDictioItem = Ndi.Text) then
      if IdTypeDonnee = ord(DonCalculee) then
         IT.ImageIndex := 1
       else
      if IdTypeMesure <> 0 then
         IT.ImageIndex := 2
       else
         IT.ImageIndex := 0;

      if O <> 0 then
         IT.Checked := true;
*)

      IT.SubItems.Add (DateToDateString (FDATE,DateModification));
      IT.SubItems.Add (AttributeByName(stIdInformation).AsDictioItem);
      IT.SubItems.Add (Proprietaire);
      IT.SubItems.Add (item.Description);
      IT.SubItems.Add (AttributeByName('IdProprietaire').AsDictioItem);
    end;
  end;


begin
  IF not Assigned(CtnparentList) then EXIT;
  if ListItem = nil then exit;

  ListItem.BeginUpdate;
  try
    ListItem.Items.Clear;

    for i := 0 to CtnparentList.Count -1 do
      Ajoute (CtnparentList.ObjectItems[i] as TCustCtnHecLoc50);
  finally
    ListItem.EndUpdate;
  end;
end;
{$endif}
procedure TCustCtnHecLoc50.AsListItems (ListItem : TTreeView; ANode : TTreeNode=nil);
var
  i ,j: integer;
  IT : TTreeNode;
  Strl:TStringList;
  C : TCustCtnHecLoc50;

  Procedure AjouteNeudsII(NdI:TTreeNode);
  Var
   Strl:TstringList;
   i,k,l:integer;
   TII,TIII:TTreeNode;

  Begin
    Strl:=TStringList.create;
    try
      Strl.sorted:=TRUE;
      Strl.Duplicates:=DupIgnore;

(*
      For i := 0 to CtnParentList.Count-1 do  //CtnParentList.Count : nombre de CtnObjects Contenus
      with Dictionnaires,CtnParentList.ObjectItems[i] as TCustCtnHecLoc50 do
      begin //Ajoute à la suite la Liste des Noeuds Secondaires(Idpropriétaire...)
        if IdToLibelle (IDToIdSousDictio (IDDic[DiDicProprietaireMesure],IDProprietaire,Self.AliasDatabase),IdInformation,Self.AliasDatabase) = Ndi.Text then
           strl.add(IdToLibelle (idDic[diDicProprietaireMesure],IdProprietaire,Self.AliasDatabase));
      end;
*)

//      For k:=0 TO strl.Count-1 do //pour chaque propriétaire donné
//      Begin
//        TII:=ListItem.Items.AddChild(IT,Strl.Strings[k]);//Un propriétaire donné=>1 noeud secondaire
        TII := IT;
        FOR l:=0 TO CtnParentList.Count-1 DO
        begin
          C := CtnParentList.ObjectItems[l] as TCustCtnHecLoc50;
          with Dictionnaires,C do
            if (c.AttributeByName(stIdInformation).AsDictioItem = Ndi.Text) then
               Begin
                 TIII:=ListItem.Items.AddChild(TII,C.AsListItem);
//                 TIII.data:=Pointer(l+1);//ceci servira a récupérer "RecNo"
                 TIII.data:=c;//ceci servira a récupérer l'objet
                 //Si data=0 pointer vide et item de présentation
               end;
        end;

//      end;
    finally
      strl.clear;
      Strl.Free;
    end;
  end;//Fin sousProcedure


begin //Corps procedure "AsListItems(ListItem : TTreeView)"
  IF not Assigned(CtnparentList) then EXIT;
  if ListItem = nil then exit;

  ListItem.Items.BeginUpdate;
  Strl:=TStringList.Create;
  try
    if ANode <> nil then
       ANode.deleteChildren;

    Strl.sorted:=True;//ne pas enlever : Très important    tri sur le type d'information
    Strl.duplicates:=DupIgnore;

    For i := 0 to CtnParentList.Count-1 do
    with Dictionnaires,CtnParentList.ObjectItems[i] as TCustCtnHecLoc50 do
    begin
//      strl.add(IdToLibelle (IDToIdSousDictio (IDDic[DiDicProprietaireMesure],IDProprietaire,Self.AliasDatabase),IdInformation,Self.AliasDatabase));
      strl.add(AttributeByName(stidinformation).AsDictioItem );
    end;
    For i:=0 To Strl.count-1 DO
    Begin
      IT := ListItem.Items.AddChild(ANode,Strl.Strings[i]);
      IT.Data := self;
      AjouteNeudsII(IT);
    End;
    Strl.Clear;

(*
    For j:=0 To ListItem.Items.count-1 do
    Begin
      For i := 0 to CtnParentList.Count -1 do  //Noeuds secondaires
      with Dictionnaires,CtnParentList.ObjectItems[i] as TCustCtnHecLoc50 do
      begin //Ajoute à la suite la Liste des Noeuds Secondaires(Idpropriétaire...)
        if IdToLibelle (IDToIdSousDictio (IDDic[DiDicProprietaireMesure],IDProprietaire,Self.AliasDatabase),IdInformation,Self.AliasDatabase)=ListItem.Items[j].Text then
           strl.add(IdToLibelle (idDic[diDicProprietaireMesure],IdProprietaire,Self.AliasDatabase));
      end;
    end;
*)
  finally
    if ANode <> nil then
       ANode.Collapse(true);
    ListItem.Items.EndUpdate;
    strl.Free;
  end;
end;
{$endif}
{$endif}

function TCustCtnHecloc50.GetInfoClassName : String;
var
  c : TCtnClass;

begin
  Result := '';
{$ifndef android}
  c := GetInformationCtnClass (self.FIdInformation);
  if c <> nil then
     Result := c.ClassName
   else
     Result := '';
{$else}
{$endif}
end;

class function TCustCtnHecloc50.GetCtnClassID: string;
begin
  Result := '{3798ADA7-92EF-4E85-8EF4-A0945BA6C355}';
end;

function TCustCtnHecloc50.GetInfoClass : TCtnClass;
begin
{$ifndef android}
  Result := GetInformationCtnClass (self.FIdInformation);
{$else}
  Result := nil;
{$endif}
end;

procedure TCustCtnHecloc50.DoReport(Report:Tcomponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit ('Information '+IDToLibelle (IDDic[DidicTypeInformation],IdInformation,Self.AliasDatabase)+
           ' créée le '+DateToDateString (FDate,Date));
    EcritBordure (80);
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Proprietaire'+Tab+Proprietaire);
    Ecrit ('Localisation'+Tab+IDToLibelle (IDDic[DidicLocalisationMesure],IdLocalisation,Self.AliasDatabase));
    if Description <> '' then
       Ecrit ('Description'+Tab+Description);
    case IdLocalisation of
      idParcelle :;
      IdEssai :;
      IdBloc : {Bloc};
      idMicroParcelle : {Micro parcelle}
        begin
          if IdObjLigne <> 0 then
             Ecrit ('Ligne '+Tab+Valeurform (0,IdObjLigne));
          if IdObjColonne <> 0 then
             Ecrit ('Colonne '+Tab+ValeurForm (0,IdObjColonne));
        end;
      IdPlacette : {Placette};
      IdIndividu : {Individu}
        begin
          if (IdObjLigne*IdObjColonne) <> 0 then
         //?    Ecrit ('Parcelle '+Tab+NumeroParcelle (IdObjLigne,IdObjColonne));
          Ecrit ('Individu '+Tab+ValeurForm (0,IdObjIndividu));
        end;
      IdGroupeIndividus : {Groupe Individu};
      idOrgane : {Organes}
        begin
        end;
      idGroupeOrganes : {Groupe Organes};
      idFacteur : {Facteur}
        begin
          if IdObjFacteur <> 0 then
             Ecrit ('Facteur '+Tab+ValeurForm (0,IdObjFacteur));
        end;
      IdNiveau : {Niveau}
        begin
          if IdObjFacteur <> 0 then
             Ecrit ('Facteur '+Tab+ValeurForm (0,IdObjFacteur));
          if IdObjNiveau <> 0 then
             Ecrit ('Niveau'+Tab+Valeurform (0,IdObjNiveau));
        end;

    end;
    EcritBordure (80);
    ClearTabulation;
  end;
{$endif}
end;

function TCtnHecLoc50.GetTableName : string;
begin
  Result := 'HECLOC50';
end;

function TCtnHecLOC50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecLoc50.QueryForLocate : boolean;
begin
  Result := true;
end;

procedure TCtnHecloc50.setSQLLocFilter(const Value: string);
begin
	self.QueryUnPrepare;
  fSQLLocFilter := value;
  self.QueryPrepare(CtnMasterSource);
end;

function TCtnHecloc50.getSQLLocFilter: string;
begin
  Result := fSQLLocFilter;
end;

function TCtnHecloc50.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
var
  sfilter :string;

begin
  sFilter := '';
(*
  if fSQLLocFilter = '' then
     begin
       Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
       exit;
     end;
*)

  if fSQLLocFilter <> '' then
     begin
       sFilter := ' and '+fSQLLocFilter;
     end;

  if ACtnMasterSource is TCustCtnHecBib50 then
     begin
       Result := ' where '+
//       '(idobjloc not in (select ques.idobjloc from ques_parobs ques where ques.idobjloc is not null and (ques.identobjex=:identobjex or ques.IdentObjpar=:IdentObjPar))) and '+
       ' ((idinformation in (select dic.idelement from hecdic50 dic where dic.iddictionnaire=32)) and '+
       ' (IdentObj=:IdentObj or (IdentObj=:IdentObjParc and IdProprietaire='+IntToStr(IdPropParcelle)+') or '+
       ' (IdentObj=:IdentObjToc and IdProprietaire='+IntToStr(IdPropProtocole)+') or '+  // information protocoles
       ' (IdentObj=:IdentObjEx and IdProprietaire='+IntToStr(IdPropExploitation)+')) and '+
       ' not exists (select * from ques_parobs ques where (ques.identobjex=:identobjex or ques.IdentObjpar=:IdentObjPar) and ques.idobjloc=hecloc50.idobjloc and ques.idinformation=hecloc50.idinformation)) '+
       sFilter;
     end
   else
  if ACtnMasterSource is TCustCtnHecPAR50 then
     begin
       Result := ' where (idinformation in (select dic.idelement from hecdic50 dic where dic.iddictionnaire=32) and (IdentObj=:IdentObjPar and IdProprietaire='+IntToStr(IdPropParcelle)+')) '+sFilter;
     end
   else
  if ACtnMasterSource is TCustCtnHecEXP50 then
     begin
       Result := ' where (idinformation in (select dic.idelement from hecdic50 dic where dic.iddictionnaire=32) and (IdentObj=:IdentObj and IdProprietaire='+IntToStr(IdPropExploitation)+')) '+sFilter;
     end
   else
  if ACtnMasterSource is TCustCtnHecTOC50 then
     begin
       Result := ' where (idinformation in (select dic.idelement from hecdic50 dic where dic.iddictionnaire=32) and (IdentObj=:IdentObj and IdProprietaire='+IntToStr(idPropProtocole)+')) '+sFilter;
     end
   else
     Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
end;

procedure TCtnHecLoc50.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
begin
  if ACtnMasterSource is TCustCtnHecBib50 then
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
     begin
       AddSQLParam('IdentObjParc');
       AddSQLParam('IdentObjEx');
       AddSQLParam('IdentObj');
       AddSQLParam('IdentObjParc');
       AddSQLParam('IdentObjEx');

     end
{$endif}
   else
  if ACtnMasterSource is TCustCtnHecPAR50 then
{$ifdef UseFIB}
     begin
       AddSQLParam('IdentObjPar');
     end
{$endif}
   else
  if ACtnMasterSource is TCustCtnHecEXP50 then
{$ifdef UseFIB}
     begin
       AddSQLParam('IdentObj');
     end
{$endif}
   else
  if ACtnMasterSource is TCustCtnHecTOC50 then
{$ifdef UseFIB}
     begin
       AddSQLParam('IdentObj');
     end
{$endif}
{$endif}
   else
     inherited CreateSQLParams (ACtnMasterSource);
end;


function TCtnHecloc50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecloc50;
end;

function TInfoCtnHecloc50.GetChildCtnClass : TCtnClass;
begin
  Result := TInfoCustCtnHecloc50;
end;

procedure TInfoCustCtnHecloc50.CopyToTarget(aTarget: TCustCtnHecloc50);
begin

end;

procedure TInfoCustCtnHecloc50.load;
var
 o : TCustomCtnObject;
 
begin
  inherited Load;
  o := self.GetObjectInfo(self,'');
  if o <> nil then
     begin
       self.InsertNode(o);
       try
         self.FillCtnMasterFields(self,o);
       except
       end;
       o.load;
     end;
end;

function TInfoObjCtnHecLoc50.GetTableName : String;
begin
  Result := 'HECLOC50';
end;

function TInfoObjCtnHecLOC50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;



procedure TInfoCustCtnHecloc50.MoveToTarget(aTarget: TCustCtnHecloc50);
begin

end;

{ TMasterCtnHecloc50 }

constructor TMasterCtnHecloc50.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 1;
end;

class function TMasterCtnHecloc50.GetCtnClassID: string;
begin
  Result := '{B11694BE-10B2-4743-BAD9-93E4BECC98CA}';
end;

procedure TMasterCtnHecloc50.SetIdentObj(const Value: String);
begin
  if FIdentObj <> Value then
     Modified := True;
  FIdentObj := Value;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHecloc50,TCtnHecloc50,TInfoCtnHecLoc50,TInfoObjCtnHecLoc50]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHecloc50,TCustCtnHecloc50,TCtnHecloc50,TInfoCtnHecLoc50,TInfoCustCtnHecLoc50,TInfoObjCtnHecLoc50]);
{$ifndef android}
    RegisterInformationClass ([TCtnHECloc50]);
{$else}
{$endif}
  except
  end;

end.
