{ 24/07/2015 20:11:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.50)  }
{ 17/01/2011 23:06:11 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 19/03/2004 15:10:32 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/01/2004 15:15:38 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/01/2004 15:12:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/03/2002 15:32:05 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecBetDes50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  DB,CtnHecPro50Lib, HeCtn;

  //debut hecbetdes
   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECBETDES50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDTRAITEMENT : longint;
    FIdTypDes :longint;
    FIDRECORD : longint;
    FIDQUESTIONNAIRE : longint;
    FDATECREATION : TDate;
    FIDAUTEUR : longint;
    FIDTRIBU : longint;
    FSELECTIVITE : Double;
    FEFFICACITE : Double;
    FCODEREGION : AnsiString;
    FPROFILCOMPO : longint;
    FCommentaire : TCtnMemoField;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure SetProfilCompo (Value : longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property IDTRAITEMENT : longint read FIDTRAITEMENT write FIDTRAITEMENT;
    property IdTypDes : longint read FIdTypDes write FIdTypDes;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDQUESTIONNAIRE : longint read FIDQUESTIONNAIRE write FIDQUESTIONNAIRE;
    Property DATECREATION : TDate read FDATECREATION write FDATECREATION;
    Property IDAUTEUR : longint read FIDAUTEUR write FIDAUTEUR;
    Property IDTRIBU : longint read FIDTRIBU write FIDTRIBU;
    Property SELECTIVITE : Double read FSELECTIVITE write FSELECTIVITE;
    Property EFFICACITE : Double read FEFFICACITE write FEFFICACITE;
    Property CODEREGION : AnsiString read FCODEREGION write FCODEREGION;
    Property PROFILCOMPO : longint read FPROFILCOMPO write SetPROFILCOMPO;
    property Commentaire : TCtnMemoField read FCommentaire write FCommentaire;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property _02_IDTRAITEMENT : longint read FIDTRAITEMENT write FIDTRAITEMENT;
    property _03_IdTypDes : longint read FIdTypDes write FIdTypDes;
    Property _04_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _05_IDQUESTIONNAIRE : longint read FIDQUESTIONNAIRE write FIDQUESTIONNAIRE;
    Property _06_DATECREATION : TDate read FDATECREATION write FDATECREATION;
    Property _07_IDAUTEUR : longint read FIDAUTEUR write FIDAUTEUR;
    Property _08_IDTRIBU : longint read FIDTRIBU write FIDTRIBU;
    Property _09_SELECTIVITE : Double read FSELECTIVITE write FSELECTIVITE;
    Property _10_EFFICACITE : Double read FEFFICACITE write FEFFICACITE;
    Property _11_CODEREGION : AnsiString read FCODEREGION write FCODEREGION;
    Property _12_PROFILCOMPO : longint read FPROFILCOMPO write SetPROFILCOMPO;
    property _13_Commentaire : TCtnMemoField read FCommentaire write FCommentaire;
  public
    procedure DoReport (Report:TComponent); override;
  end;

  (* Classe composant *)
type
  TCtnHECBETDES50 = class(TCustCtnHECBETDES50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; Override;
    function GetAliasDatabase : String; Override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    procedure Store; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;
  //Fin hecbetdes

  //debut TypeSelectMelange
type
  TMasterCtnSelectMelange = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FCodeRegionPropose : AnsiString;
    FCodeRegionSelect : AnsiString;
    FIDTRIBU : longint;
    procedure SetIdTribu(Value:longint);
    procedure SetCodeRegionPropose (Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdTribu : longint read FIdTribu write FIdTribu; //retiré set...
    Property CodeRegionPropose : AnsiString read FCodeRegionPropose write SetCodeRegionPropose;
    Property CodeRegionSelect : AnsiString read FCodeRegionSelect write FCodeRegionSelect;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property LoadResult;
    property ReadWrite;
    Property _01_CodeRegionPropose : AnsiString read FCodeRegionPropose write SetCodeRegionPropose;
    Property _02_CodeRegionSelect : AnsiString read FCodeRegionSelect write FCodeRegionSelect;
    Property _03_IdTribu : longint read FIdTribu write SetIdTribu;
  Public
    Procedure Doreport(Report:TComponent); Override;
  end;

type
  TCustCtnSelectMelange = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FCodeRegionPropose : AnsiString;
    FCodeRegionSelect : AnsiString;
    FIDTRIBU : longint;
    FIDRecord : longint;
    FIDENTOBJ : AnsiString;
    FIDTYPDES : longint;
    FIDTRAITEMENT : longint;
    FIDSTADEMIN : longint;
    FIDSTADEMAX : longint;
    FMELRED : AnsiString;
    FEFFICACITE : Double;
    FSELECTIVITE : Double;
    FSELECTED : boolean;
    FPROFILCOMPO : longint;
    FIDOBJLOC : longint; //ajout pour lien entre 2 panels
    Procedure SetSelected(Value:boolean);

  protected
    //procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property CodeRegionPropose : AnsiString read FCodeRegionPropose write FCodeRegionPropose;
    Property CodeRegionSelect : AnsiString read FCodeRegionSelect write FCodeRegionSelect;
    Property IDTRIBU : longint      read  FIDTRIBU      write FIDTRIBU; //set retiré
    Property IDRECORD : longint     read FIDRECORD      write FIDRECORD;
    Property IDENTOBJ : AnsiString      read  FIDENTOBJ     write FIDENTOBJ;
    Property IDTYPDES : longint     read FIDTYPDES      write FIDTYPDES;
    Property IDTRAITEMENT : longint read  FIDTRAITEMENT write FIDTRAITEMENT;
    Property IDSTADEMIN : longint   read FIDSTADEMIN    write FIDSTADEMIN;
    Property IDSTADEMAX : longint   read FIDSTADEMAX    write FIDSTADEMAX;
    Property MELRED : AnsiString        read FMELRED        write FMELRED;
    Property EFFICACITE : Double    read FEFFICACITE    write FEFFICACITE;
    Property SELECTIVITE : Double   read FSELECTIVITE   write FSELECTIVITE;
    Property SELECTED : boolean     read FSELECTED      write SetSELECTED;
    Property PROFILCOMPO : longint  read FPROFILCOMPO   write FPROFILCOMPO;
    Property IDOBJLOC : longint     read FIDOBJLOC      write FIDOBJLOC;

    // function set à ajouter
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _01_CodeRegionPropose : AnsiString read FCodeRegionPropose write FCodeRegionPropose;
    Property _02_CodeRegionSelect  : AnsiString read FCodeRegionSelect  write FCodeRegionSelect;
    Property _03_IdTribu : longint      read FIdTribu       write FIdTribu; //set retiré
    Property _04_IDRECORD : longint     read FIDRECORD      write FIDRECORD;
    Property _05_IDENTOBJ : AnsiString      read FIDENTOBJ      write FIDENTOBJ;
    Property _06_IDTYPDES : longint     read FIDTYPDES      write FIDTYPDES;
    Property _07_IDTRAITEMENT : longint read FIDTRAITEMENT  write FIDTRAITEMENT;
    Property _08_IDSTADEMIN : longint   read FIDSTADEMIN    write FIDSTADEMIN;
    Property _09_IDSTADEMAX : longint   read FIDSTADEMAX    write FIDSTADEMAX;
    Property _10_MELRED : AnsiString        read FMELRED        write FMELRED;
    Property _11_EFFICACITE : Double    read FEFFICACITE    write FEFFICACITE;
    Property _12_SELECTIVITE : Double   read FSELECTIVITE   write FSELECTIVITE;
    Property _13_SELECTED : boolean     read FSELECTED      write SetSELECTED; //set ajouté
    Property _14_PROFILCOMPO : longint  read FPROFILCOMPO   write FPROFILCOMPO;
    Property _15_IDOBJLOC : longint     read FIDOBJLOC      write FIDOBJLOC;

  public
    //procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnSelectMelange = class(TCustCtnSelectMelange)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; Override;
    function GetAliasDatabase : String; Override;
    function CreateLocateSQLSelect : String; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
    function CreateSQLUpdate : String; override;
    function CreateSQLDelete : String; override;
    function CreateSQLInsert : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    procedure Store; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;
  //fin TypeSelectMelange

procedure Register;

implementation

uses
  Variants,CtnConsts,CtnDbTools,IDDictios,Dictios,
  CtnSysTools,CtnHecMac50Lib,CtnHecMat50Lib;

constructor TCustCtnHECBETDES50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 4;
end;

procedure TCustCtnHECBETDES50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHECBETDES50.SetProfilCompo (Value : longint);
begin
  if not Modified then
     if Value <> FProfilCompo then Modified := true;
  FProfilCompo := Value;
end;

class procedure TCustCtnHECBETDES50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDENTOBJ) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName (stIDOBJLOC) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDQUESTIONNAIRE') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Questionnaire';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DATECREATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date création';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IDAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDTYPDES') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type désherbage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeDesherbage;
     ChildLinkDictionary := 'IDTRIBU';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDTRIBU') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Tribu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTribu;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SELECTIVITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Note séléctivité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('EFFICACITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Note efficacité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDTRAITEMENT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Niveau traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicNiveauDesherbage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CODEREGION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code région';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=1;
   end;
   with FieldInfoByName ('PROFILCOMPO') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stCOMMENTAIRE) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Commentaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECBETDES50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECPRO50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnHECBETDES50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

procedure TCtnHECBETDES50.Store;
var
  ObjMac : TMasterCtnHECMAC50;
  Obj : TCustCtnHecPro50;
  Objmat : TcustCtnHecMat50;
  i,j : integer;
  Bit : TLongBitList;

begin
  Post;
  ObjMac := TMasterCtnHECMAC50.Create (self);
  ObjMac.CreateCtnLink := false;
  ObjMat := TCtnHecMat50.CreateWithDataset(self);

  ObjMac.CtnList := TCtnObjectlist.Create (objMac);
  ObjMac.CtnMaster := objMac;
  ObjMac.CtnDetail := TCtnHECMAC50.CreateWithDataset (objMac);

  ObjMac.CtnList.CtnDetail.InsertNode (ObjMat);
  ObjMat.CtnMasterFields := 'idmatiereactive';

  ClearAllBits(bit);
  ProfilCompo := 0;
  for i := 0 to CountElement-1 do
  begin
    Obj := ObjectItems[i] as TCustCtnHecPro50;
    ObjMac.IDENTOBJ := PadCh(inttostr(Obj.IdProduit),'0',8);
    ObjMac.Load;
    for j := 0 to ObjMac.CountElement-1 do
    begin
      ObjMat := ObjMac.ObjectItems [j].CtnObjectNodes [0] as TCustCtnHecMat50;
      SetBit(Bit,ObjMat.RangProfil-1);
    end;
  end;
  ProfilCompo := Bit;
  inherited Store;
end;


function TCtnHECBETDES50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECBETDES50;
end;


function TCtnHECBETDES50.GetTableName : String;
begin
  Result := 'HECBETDES50';

end;

function TCtnHECBETDES50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

// debut Procedures Select Melange

constructor TMasterCtnSelectMelange.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3;
end;

procedure TMasterCtnSelectMelange.SetIdTribu(Value: longint);
begin
  if FIdTribu <> value then Modified := true;
  FIdTribu := value;
end;

procedure TMasterCtnSelectMelange.SetCodeRegionPropose (Value:AnsiString);
begin
  if FCodeRegionPropose <> value then
     Modified := true;
  FCodeRegionPropose := value;
end;

class procedure TMasterCtnSelectMelange.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdTribu') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('CodeRegionPropose') do
   begin
     Visible := true;
     Size :=1;
   end;
   with FieldInfoByName ('CodeRegionSelect') do
   begin
     Visible := true;
     Size :=1;
   end;
end;

procedure TMasterCtnSelectMelange.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnSelectMelange.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnSelectMelange.Doreport(report:TComponent);
begin
  inherited Doreport (Report);
end;

constructor TCustCtnSelectMelange.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 5;   //5 champs composent la clé primaire
//  SetDBFieldInfo (['CODEREGIONPROPOSE','CODEREGIONSELECT','IDTRIBU'],dbftInPut);
  SetDBFieldInfo (['CODEREGIONPROPOSE','CODEREGIONSELECT','IDTRIBU'],dbftnone);
end;

procedure TCustCtnSelectMelange.SetSelected(Value: boolean);
//seule valeur de selectmelange à être modifiée
begin
  if FSelected <> value then Modified := true;
  FSelected := value;
end;

class procedure TCustCtnSelectMelange.SetupFieldsProperties;
begin
   with FieldInfoByName ('CODEREGIONPROPOSE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('CODEREGIONSELECT') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDTRIBU') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIDENTOBJ) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size := 8;
   end;
   with FieldInfoByName ('IDTYPDES') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicTypeDesherbage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDTRAITEMENT') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Niveau traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicNiveauDesherbage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDSTADEMIN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Stade adventice min';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
   end;
   with FieldInfoByName ('IDSTADEMAX') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Stade adventice max';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('MELRED') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 40;
   end;
   with FieldInfoByName ('EFFICACITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Efficacité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SELECTIVITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Selectivité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SELECTED') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Sélectionné';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PROFILCOMPO') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDOBJLOC') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;

end;

{procedure TCustCtnSelectMelange.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECPRO50.CreateWithDataset (self);
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end; }
{
procedure TCustCtnSelectMelange.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;
}

function TCtnSelectMelange.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnSelectMelange;
end;

procedure TCtnSelectMelange.Store;
begin
  Store (stidrecord,VarArrayOf([idrecord]));  //***???
end;

function TCtnSelectMelange.CreateLocateSQLSelect : String;
begin
  Result := SqlSelectStr('hecbetpar50',[stidentobj,stidrecord,'selected'],[stidrecord]);
end;

function TCtnSelectMelange.CreateSQLUpdate : String;
begin
  Result := SqlUpdateStr ('hecbetpar50',['selected'],[stidrecord]);
end;

function TCtnSelectMelange.CreateSQLDelete : String;
begin
  Result := SqlDeleteStr ('hecbetpar50',[stidrecord]);
end;

function TCtnSelectMelange.CreateSQLInsert : String;
begin
end;

function TCtnSelectMelange.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
begin
  Result := '';
// Pas de where
end;

function TCtnSelectMelange.GetTableName : String;
begin
  Result := 'betsy_SelectMelange (:CodeRegionPropose,:CodeRegionSelect,:IDTRIBU,0.0) '; //0.0 on affiche tous les traitements
end;

function TCtnSelectMelange.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;
// Fin Procedures Select Melange

//Calcul profil à partir identobj
Procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECBETDES50,TCtnSelectMelange,TMasterCtnSelectMelange]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnSelectMelange,TCustCtnHECBETDES50,TCtnHECBETDES50,TCustCtnSelectMelange,TCtnSelectMelange]);
  except
  end;
end.
